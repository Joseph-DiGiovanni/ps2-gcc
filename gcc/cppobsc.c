/* Obscured header files for the C preprocessor (-fgenobscured and
   -fuseobscured).
   Copyright (C) 2026 Free Software Foundation, Inc.
   Contributed by Joseph DiGiovanni.

This program is free software; you can redistribute it and/or modify it
under the terms of the GNU General Public License as published by the
Free Software Foundation; either version 2, or (at your option) any
later version.

This program is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with this program; if not, write to the Free Software
Foundation, 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.  */

/* An obscured header holds the text of a header in a form that is not
   readable at sight.  That of DIR/NAME.h is DIR/OBSCURED/NAME.h, where
   OBSCURED is a directory given with the option, "obscured" by default.
   It belongs to the header only while both have the same modification
   time, which it is given when it is written.

   The file is made of

     MAGIC, 8 bytes;
     the version of the format, "0200", and a null;
     a null, the key and a null, then the text of the header backwards,
     all with a hash of the key added to each byte.

   Version 0100 has the key, a null and the text as they are, and 0101 the
   text backwards.

   As the first of these bytes is a null, it shows the hash: the key keeps
   nobody from reading the header.

   The key only decides whether the preprocessor writes the text of the
   header to its output.  */

#include "config.h"
#include "system.h"
#include "cpplib.h"
#include "textio.h"
#include <utime.h>

#if defined (_WIN32) || defined (WIN32_COMPAT)
#undef DIR_SEPARATOR
#define DIR_SEPARATOR '\\'
#endif
#ifndef DIR_SEPARATOR
#define DIR_SEPARATOR '/'
#endif

#define DEFAULT_DIRECTORY "obscured"
#define DEFAULT_KEY "generated key"

static const unsigned char magic[8] = { 0, 11, 5, 12, 0, 7, 14, 0 };
#define VERSION "0200"
#define VERSION_LEN 5		/* With the null.  */
#define PREFIX_LEN (sizeof (magic) + VERSION_LEN)

/* The argument of -fgenobscured or -fuseobscured.  */
struct obscured_option
{
  char *directory;		/* Where the obscured headers are, or null.  */
  int n_keys;
  char **keys;
};

static char *copy_part		PROTO ((const char *, size_t));
static void add_key		PROTO ((struct obscured_option *, char *));
static char *obscured_directory	PROTO ((struct obscured_option *,
					struct obscured_option *));
static char *name_in_directory	PROTO ((const char *, const char *,
					const char *));
static int same_time		PROTO ((const char *, const char *,
					struct stat *));
static FILE *create_header	PROTO ((cpp_reader *, const char *,
					const char *, const char *,
					const char *, char **,
					struct stat *));
static void finish_header	PROTO ((FILE *, char *, struct stat *));
static unsigned int hash_key	PROTO ((const char *));

/* Return the first LEN characters of STR in newly allocated memory.  */

static char *
copy_part (str, len)
     const char *str;
     size_t len;
{
  char *copy = (char *) xmalloc (len + 1);

  bcopy (str, copy, len);
  copy[len] = '\0';
  return copy;
}

/* Add KEY to the keys of OPT.  */

static void
add_key (opt, key)
     struct obscured_option *opt;
     char *key;
{
  opt->keys = (char **) xrealloc ((char *) opt->keys,
				  (opt->n_keys + 1) * sizeof (char *));
  opt->keys[opt->n_keys++] = key;
}

/* Parse ARG, what follows the name of an option: nothing or
   =[DIRECTORY][:key=KEY]...  Anything else after a colon stands for the
   default key and ends the keys.  */

struct obscured_option *
parse_obscured_option (arg)
     const char *arg;
{
  struct obscured_option *opt
    = (struct obscured_option *) xmalloc (sizeof (struct obscured_option));
  size_t len;

  if (*arg == '=')
    arg++;

  opt->directory = 0;
  opt->n_keys = 0;
  opt->keys = 0;

  while (*arg == DIR_SEPARATOR)
    arg++;
  len = strcspn (arg, ":");
  if (len > 0)
    opt->directory
      = copy_part (arg, len > 1 && arg[len - 1] == DIR_SEPARATOR
			? len - 1 : len);

  for (arg += len; *arg; arg += len)
    {
      if (strncmp (arg, ":key=", 5) || arg[5] == '\0')
	{
	  add_key (opt, DEFAULT_KEY);
	  break;
	}
      arg += 5;
      len = strcspn (arg, ":");
      add_key (opt, copy_part (arg, len));
    }

  if (opt->n_keys == 0)
    add_key (opt, DEFAULT_KEY);

  return opt;
}

/* Return the directory that OPT gives, or OTHER, the other option, if OPT
   gives none.  Either may be null.  */

static char *
obscured_directory (opt, other)
     struct obscured_option *opt, *other;
{
  if (opt && opt->directory)
    return opt->directory;
  if (other && other->directory)
    return other->directory;
  return DEFAULT_DIRECTORY;
}

/* Return the name of the file that corresponds to the header FILENAME in
   the directory named DIRECTORY and SUFFIX, which is beside it, in newly
   allocated memory.  */

static char *
name_in_directory (filename, directory, suffix)
     const char *filename, *directory, *suffix;
{
  const char *base = rindex (filename, '/');
  size_t len;
  char *name;

  base = base ? base + 1 : filename;
  len = base - filename;
  name = (char *) xmalloc (strlen (filename) + strlen (directory)
			   + strlen (suffix) + 2);
  bcopy (filename, name, len);
  strcpy (name + len, directory);
  strcat (name, suffix);
  strcat (name, "/");
  strcat (name, base);
  return name;
}

/* Return nonzero if the file NAME exists and has the modification time of
   the header FILENAME, whose status is stored in *HEADER.  */

static int
same_time (name, filename, header)
     const char *name, *filename;
     struct stat *header;
{
  struct stat st;

  return (stat (filename, header) == 0
	  && stat (name, &st) == 0
	  && st.st_mtime == header->st_mtime);
}

/* Return the name of the obscured header to read instead of the header
   FILENAME, in newly allocated memory, or null if there is none.  */

char *
find_obscured (pfile, filename)
     cpp_reader *pfile;
     const char *filename;
{
  struct obscured_option *opt = CPP_OPTIONS (pfile)->use_obscured;
  struct stat header;
  char *name;

  if (opt == 0)
    return 0;

  name = name_in_directory (filename,
			    obscured_directory (opt, CPP_OPTIONS (pfile)
							->gen_obscured),
			    "");
  if (same_time (name, filename, &header))
    return name;

  free (name);
  return 0;
}

/* Create the file that corresponds to the header FILENAME in the directory
   named DIRECTORY and SUFFIX, unless it is up to date or there is no such
   directory.  Store its name in *NAME and the status of the header in
   *HEADER.  KIND names it in the warning if it cannot be created.  */

static FILE *
create_header (pfile, filename, directory, suffix, kind, name, header)
     cpp_reader *pfile;
     const char *filename, *directory, *suffix, *kind;
     char **name;
     struct stat *header;
{
  FILE *f = 0;

  *name = name_in_directory (filename, directory, suffix);
  if (! same_time (*name, filename, header))
    {
      f = text_fopen (*name, "wb");
      if (f == 0 && errno != ENOENT)
	{
	  int e = errno;

#if defined (_WIN32) || defined (WIN32_COMPAT)
	  /* The message has the separator of Win32 before the last
	     component.  */
	  *rindex (*name, '/') = DIR_SEPARATOR;
#endif
	  /* -w does not suppress this.  */
	  cpp_print_containing_files (pfile);
	  cpp_file_line_for_message (pfile, CPP_BUFFER (pfile)->nominal_fname,
				     1, -1);
	  cpp_message (pfile, 0, "Could not create %s header %s: %s",
		       kind, *name, strerror (e));
	}
    }

  if (f == 0)
    free (*name);
  return f;
}

/* Close F, which create_header opened, and give it the modification time
   of its header.  */

static void
finish_header (f, name, header)
     FILE *f;
     char *name;
     struct stat *header;
{
  struct utimbuf times;

  fclose (f);
  times.actime = header->st_atime;
  times.modtime = header->st_mtime;
  utime (name, &times);
  free (name);
}

/* Return what is added to each byte with KEY.  It is never zero, which
   would leave the text readable.  */

static unsigned int
hash_key (key)
     const char *key;
{
  unsigned int hash = 0;

  while (*key)
    hash = (hash << 2) + (unsigned char) *key++;

  hash = (hash & 0x7fffffff) % 255;
  return hash ? hash : 123;
}

/* With -fgenobscured, write the obscured header of the header FILENAME,
   the LENGTH bytes at TEXT.  */

void
write_obscured (pfile, filename, text, length)
     cpp_reader *pfile;
     const char *filename;
     const unsigned char *text;
     size_t length;
{
  struct obscured_option *opt = CPP_OPTIONS (pfile)->gen_obscured;
  const char *key;
  unsigned int hash;
  struct stat header;
  char *name;
  FILE *f;

  if (opt == 0)
    return;

  f = create_header (pfile, filename,
		     obscured_directory (opt,
					 CPP_OPTIONS (pfile)->use_obscured),
		     "", "obscured", &name, &header);
  if (f == 0)
    return;

  key = opt->keys[0];
  hash = hash_key (key);

  fwrite (magic, 1, sizeof (magic), f);
  fwrite (VERSION, 1, VERSION_LEN, f);

  putc (hash, f);
  /* The key goes with its null.  */
  do
    putc ((*key + hash) & 0xff, f);
  while (*key++);
  while (length > 0)
    putc ((text[--length] + hash) & 0xff, f);

  finish_header (f, name, &header);
}

/* *TEXT is what was read from the header FILENAME, *LENGTH bytes in newly
   allocated memory.  If it is an obscured header, replace it by the text
   of the header, with room for two more bytes, adjust *LENGTH and return
   1, or -1 if its key is not known.  Return 0 for any other file.  */

int
read_obscured (pfile, filename, text, length)
     cpp_reader *pfile;
     const char *filename;
     unsigned char **text;
     long *length;
{
  struct obscured_option *opt = CPP_OPTIONS (pfile)->use_obscured;
  unsigned char *p = *text;
  unsigned char *limit = p + *length;
  unsigned char *key, *header;
  char *name;
  unsigned int hash;
  int i, known = -1, forwards = 0;

  if (*length < (long) PREFIX_LEN || bcmp (p, magic, sizeof (magic)))
    return 0;

  key = p + PREFIX_LEN + 1;
  hash = 0;
  if (! bcmp (p + sizeof (magic), "0100", VERSION_LEN))
    key--, forwards = 1;
  else if (! bcmp (p + sizeof (magic), "0101", VERSION_LEN))
    key--;
  else if (! bcmp (p + sizeof (magic), VERSION, VERSION_LEN))
    {
      if (key < limit)
	hash = key[-1];
    }
  else
    {
      cpp_message (pfile, 1, "Unknown obscured header version");
      return 0;
    }

  /* Without its first byte and the null after the key, the file is not
     complete.  */
  if (key < limit)
    {
      for (p = key; p < limit; p++)
	*p = (*p - hash) & 0xff;
      for (p = key; p < limit && *p; p++)
	;
    }
  if (key >= limit || p == limit)
    {
      cpp_message (pfile, 1, "Obscured header is not complete");
      *length = 0;
      return 1;
    }

  if (opt)
    for (i = 0; i < opt->n_keys; i++)
      if (! strcmp (opt->keys[i], (char *) key))
	known = 1;

  p++;
  *length = limit - p;
  header = (unsigned char *) xmalloc (*length + 2);
  if (forwards)
    bcopy (p, header, *length);
  else
    for (i = 0; p < limit; i++)
      header[i] = *--limit;
  free (*text);
  *text = header;

  /* If the header itself is obscured, write a readable copy.  */
  if (known > 0 && ! pfile->reading_obscured)
    {
      struct stat st;
      FILE *f
	= create_header (pfile, filename,
			 obscured_directory (CPP_OPTIONS (pfile)->gen_obscured,
					     opt),
			 "~", "unobscured", &name, &st);
      if (f)
	{
	  fwrite (header, 1, *length, f);
	  finish_header (f, name, &st);
	}
    }

  return known;
}
