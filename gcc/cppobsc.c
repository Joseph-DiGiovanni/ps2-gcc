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

   The file is made of

     MAGIC, 8 bytes;
     the version of the format, "0300", and a null;
     a null, the key and a null, then the text of the header, scrambled.

   Scrambling adds a counter to each byte.  The counter starts at a hash
   of the key and increases by COUNTER_STEP with each byte.  As the first
   byte is a null, it shows where the counter starts: the key keeps
   nobody from reading the header.  It only decides whether the
   preprocessor writes the text of the header to its output.

   A header of version 0100 has the key, a null and the text as they are,
   and its text is never written.  Other versions before 0300 are not
   read.  */

#include "config.h"
#include "system.h"
#include "cpplib.h"
#include "cpphash.h"

#define DEFAULT_DIRECTORY "obscured"
#define DEFAULT_KEY "generated key"
#define MAX_KEY_LEN 63
#define COUNTER_STEP 37

static const unsigned char magic[8] = { 0, 11, 5, 12, 0, 7, 14, 0 };
#define VERSION_LEN 5		/* With the null.  */
#define PREFIX_LEN (sizeof (magic) + VERSION_LEN)

/* The argument of -fgenobscured or -fuseobscured.  */
struct obscured_option
{
  const char *directory;	/* Where the obscured headers are, or null.  */
  unsigned int n_keys;
  const char **keys;
};

static const char *copy_part		PARAMS ((const char *, size_t));
static void add_key			PARAMS ((struct obscured_option *,
						 const char *));
static const char *obscured_directory	PARAMS ((struct obscured_option *,
						 struct obscured_option *));
static char *name_in_directory		PARAMS ((const char *, const char *,
						 const char *));
static int up_to_date			PARAMS ((const char *, const char *));
static FILE *create_header		PARAMS ((cpp_reader *, const char *,
						 const char *, const char *,
						 const char *));
static unsigned int first_count		PARAMS ((const char *));
static int known_key			PARAMS ((cpp_reader *, const char *));

/* Return the first LEN characters of STR in newly allocated memory.  */

static const char *
copy_part (str, len)
     const char *str;
     size_t len;
{
  char *copy = (char *) xmalloc (len + 1);

  memcpy (copy, str, len);
  copy[len] = '\0';
  return copy;
}

/* Add KEY to the keys of OPT.  */

static void
add_key (opt, key)
     struct obscured_option *opt;
     const char *key;
{
  opt->keys = (const char **) xrealloc ((PTR) opt->keys,
					((opt->n_keys + 1)
					 * sizeof (char *)));
  opt->keys[opt->n_keys++] = key;
}

/* Parse ARG, the argument of an option: =[DIRECTORY][:key=KEY]...  It is
   null if there is none.  Anything else after a colon stands for the
   default key and ends the keys.  */

struct obscured_option *
_cpp_parse_obscured_option (arg)
     const char *arg;
{
  struct obscured_option *opt = xnew (struct obscured_option);
  size_t len;

  opt->directory = 0;
  opt->n_keys = 0;
  opt->keys = 0;

  if (arg == 0)
    {
      add_key (opt, DEFAULT_KEY);
      return opt;
    }

  arg++;
  while (*arg == '/')
    arg++;
  len = strcspn (arg, ":");
  if (len > 0)
    {
      size_t dir_len = len;

      while (dir_len > 1 && arg[dir_len - 1] == '/')
	dir_len--;
      opt->directory = copy_part (arg, dir_len);
    }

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

  return opt;
}

/* Return the directory that OPT gives, or OTHER, the other option, if OPT
   gives none.  Either may be null.  */

static const char *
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
  const char *base = strrchr (filename, '/');
  size_t len;
  char *name;

  base = base ? base + 1 : filename;
  len = base - filename;
  name = (char *) xmalloc (strlen (filename) + strlen (directory)
			   + strlen (suffix) + 2);
  memcpy (name, filename, len);
  strcpy (name + len, directory);
  strcat (name, suffix);
  strcat (name, "/");
  strcat (name, base);
  _cpp_simplify_pathname (name);
  return name;
}

/* Return nonzero if the file NAME exists and is not older than the header
   FILENAME.  */

static int
up_to_date (name, filename)
     const char *name, *filename;
{
  struct stat header, st;

  return (stat (filename, &header) == 0
	  && stat (name, &st) == 0
	  && st.st_mtime >= header.st_mtime);
}

/* Return the name of the obscured header to read instead of the header
   FILENAME, in newly allocated memory, or null if there is none.  */

char *
_cpp_find_obscured (pfile, filename)
     cpp_reader *pfile;
     const char *filename;
{
  struct obscured_option *opt = CPP_OPTION (pfile, use_obscured);
  char *name;

  if (opt == 0 || filename[0] == '\0')
    return 0;

  name = name_in_directory (filename,
			    obscured_directory (opt,
						CPP_OPTION (pfile,
							    gen_obscured)),
			    "");
  if (up_to_date (name, filename))
    return name;

  free (name);
  return 0;
}

/* Create the file that corresponds to the header FILENAME in the directory
   named DIRECTORY and SUFFIX, unless it is up to date or there is no such
   directory.  KIND names it in the warning if it cannot be created.  */

static FILE *
create_header (pfile, filename, directory, suffix, kind)
     cpp_reader *pfile;
     const char *filename, *directory, *suffix, *kind;
{
  char *name = name_in_directory (filename, directory, suffix);
  FILE *f = 0;

  if (! up_to_date (name, filename))
    {
      errno = 0;
      f = fopen (name, "wb");
      if (f == 0 && errno != ENOENT)
	cpp_warning (pfile, "could not create %s header %s: %s",
		     kind, name, xstrerror (errno));
    }

  free (name);
  return f;
}

/* Return the count at which the scrambling with KEY starts.  */

static unsigned int
first_count (key)
     const char *key;
{
  const unsigned char *p;
  unsigned int hash = 0;

  for (p = (const unsigned char *) key; *p; p++)
    hash = (hash * 67 + (*p - 113)) & 0xffffffff;

  return ((hash + (p - (const unsigned char *) key)) & 0xffffffff) % 255;
}

/* With -fgenobscured, write the obscured header of the header FILENAME,
   the LENGTH bytes at TEXT.  */

void
_cpp_write_obscured (pfile, filename, text, length)
     cpp_reader *pfile;
     const char *filename;
     const unsigned char *text;
     size_t length;
{
  struct obscured_option *opt = CPP_OPTION (pfile, gen_obscured);
  const char *key;
  unsigned int count;
  size_t i;
  FILE *f;

  if (opt == 0)
    return;

  f = create_header (pfile, filename,
		     obscured_directory (opt,
					 CPP_OPTION (pfile, use_obscured)),
		     "", "obscured");
  if (f == 0)
    return;

  key = opt->n_keys ? opt->keys[0] : DEFAULT_KEY;
  count = first_count (key);

  fwrite (magic, 1, sizeof (magic), f);
  fwrite ("0300", 1, VERSION_LEN, f);

  putc (count & 0xff, f);
  /* The key goes with its null.  */
  for (i = 0; i <= strlen (key); i++)
    putc ((key[i] + (count += COUNTER_STEP)) & 0xff, f);
  for (i = 0; i < length; i++)
    putc ((text[i] + (count += COUNTER_STEP)) & 0xff, f);

  fclose (f);
}

/* Return nonzero if KEY was given with -fuseobscured.  */

static int
known_key (pfile, key)
     cpp_reader *pfile;
     const char *key;
{
  struct obscured_option *opt = CPP_OPTION (pfile, use_obscured);
  unsigned int i;

  if (opt)
    for (i = 0; i < opt->n_keys; i++)
      if (! strcmp (opt->keys[i], key))
	return 1;

  return 0;
}

/* Return nonzero if the LENGTH bytes at TEXT are an obscured header.  */

int
_cpp_obscured_p (text, length)
     const unsigned char *text;
     size_t length;
{
  return length >= sizeof (magic) && ! memcmp (text, magic, sizeof (magic));
}

/* TEXT is the obscured form of the header FILENAME, *LENGTH bytes long.
   Return the header in newly allocated memory and store its length in
   *LENGTH and whether its text may be written to the output in *KNOWN.
   Return null if it cannot be read, and set errno.  */

unsigned char *
_cpp_read_obscured (pfile, filename, text, length, known)
     cpp_reader *pfile;
     const char *filename;
     const unsigned char *text;
     size_t *length;
     int *known;
{
  const unsigned char *limit = text + *length;
  const unsigned char *version = text + sizeof (magic);
  unsigned char *header, *p;
  unsigned int count;
  size_t i;
  char key[MAX_KEY_LEN + 1];

  if (*length < PREFIX_LEN)
    return 0;

  if (! memcmp (version, "0100", VERSION_LEN))
    {
      text = (const unsigned char *) memchr (text + PREFIX_LEN, '\0',
					     *length - PREFIX_LEN);
      if (text == 0)
	return 0;
      text++;
      *length = limit - text;
      header = (unsigned char *) xmalloc (*length + 1);
      memcpy (header, text, *length);
      *known = 0;
      return header;
    }

  if (memcmp (version, "0300", VERSION_LEN))
    {
      if (! memcmp (version, "0101", VERSION_LEN)
	  || ! memcmp (version, "0200", VERSION_LEN))
	cpp_error (pfile, "Cannot decode obscured header version %s",
		   (const char *) version);
      else
	cpp_error (pfile, "Unknown obscured header version");
      return 0;
    }

  text += PREFIX_LEN;
  if (text == limit)
    return 0;
  count = *text++;
  for (i = 0; ; i++)
    {
      if (text == limit)
	return 0;
      if (i > MAX_KEY_LEN)
	{
	  cpp_error (pfile, "Obscured header key too long");
	  return 0;
	}
      key[i] = (*text++ - (count += COUNTER_STEP)) & 0xff;
      if (key[i] == '\0')
	break;
    }

  *length = limit - text;
  header = p = (unsigned char *) xmalloc (*length + 1);
  while (text < limit)
    *p++ = *text++ - (count += COUNTER_STEP);

  *known = known_key (pfile, key);
  if (*known)
    {
      FILE *f = create_header (pfile, filename,
			       obscured_directory (CPP_OPTION (pfile,
							       gen_obscured),
						   CPP_OPTION (pfile,
							       use_obscured)),
			       "~", "unobscured");
      if (f)
	{
	  fwrite (header, 1, *length, f);
	  fclose (f);
	}
    }

  return header;
}
