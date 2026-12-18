/* Text-mode file I/O and messages as on a Win32 host.
   Copyright (C) 2026 Free Software Foundation, Inc.

This file is part of GNU CC.

GNU CC is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2, or (at your option)
any later version.

GNU CC is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with GNU CC; see the file COPYING.  If not, write to
the Free Software Foundation, 59 Temple Place - Suite 330,
Boston, MA 02111-1307, USA.  */

/* A Win32 C library opens files in text mode: a line feed written
   becomes a carriage return and a line feed, a carriage return and
   line feed read become a line feed (a lone carriage return stays),
   and a control-Z read ends the file.  On Win32 the C library does this
   itself.  On a POSIX host configured with --enable-win32-compat
   (WIN32_COMPAT), these routines provide such streams with the GNU C
   library's fopencookie; otherwise they open files as usual.  */

#define _GNU_SOURCE 1
#include "config.h"
#include "system.h"
#include "textio.h"
#if defined (_WIN32) || defined (WIN32_COMPAT)
#include <math.h>
#endif

#if defined (WIN32_COMPAT) && ! defined (_WIN32)
#define EMULATE_TEXT_MODE
#endif

/* Convert LEN bytes at BUF in place as a text-mode read does; return the
   new length.  */

int
text_convert_input (buf, len)
     char *buf;
     int len;
{
#ifdef EMULATE_TEXT_MODE
  char *in, *out, *end;

  for (in = out = buf, end = buf + len; in < end; in++)
    {
      if (*in == 0x1a)
	break;
      if (*in == '\r' && in + 1 < end && in[1] == '\n')
	continue;
      *out++ = *in;
    }
  return out - buf;
#else
  return len;
#endif
}

#ifdef EMULATE_TEXT_MODE

struct text_in
{
  char *buf;
  size_t len, pos;
};

static ssize_t
text_in_read (cookie, buf, size)
     void *cookie;
     char *buf;
     size_t size;
{
  struct text_in *t = (struct text_in *) cookie;

  if (size > t->len - t->pos)
    size = t->len - t->pos;
  memcpy (buf, t->buf + t->pos, size);
  t->pos += size;
  return size;
}

static int
text_in_close (cookie)
     void *cookie;
{
  struct text_in *t = (struct text_in *) cookie;

  free (t->buf);
  free (t);
  return 0;
}

/* The raw stream under a text-mode output stream.  */

struct text_out
{
  FILE *f;
};

/* That of stdout, which text_reopen_stdout redirects.  */

static struct text_out *stdout_text_out;

static ssize_t
text_out_write (cookie, buf, size)
     void *cookie;
     const char *buf;
     size_t size;
{
  FILE *f = ((struct text_out *) cookie)->f;
  size_t i, start;

  for (i = start = 0; i < size; i++)
    if (buf[i] == '\n')
      {
	if (fwrite (buf + start, 1, i - start, f) != i - start
	    || fwrite ("\r\n", 1, 2, f) != 2)
	  return -1;
	start = i + 1;
      }
  if (fwrite (buf + start, 1, size - start, f) != size - start)
    return -1;
  return size;
}

/* Seek in the raw stream: positions are those of the file, as ftell
   gives them for a text-mode stream on Win32.  */

static int
text_out_seek (cookie, offset, whence)
     void *cookie;
     off64_t *offset;
     int whence;
{
  FILE *f = ((struct text_out *) cookie)->f;

  if (fseek (f, (long) *offset, whence) != 0)
    return -1;
  *offset = ftell (f);
  return 0;
}

static int
text_out_close (cookie)
     void *cookie;
{
  struct text_out *t = (struct text_out *) cookie;
  int r = fclose (t->f);

  if (t == stdout_text_out)
    stdout_text_out = 0;
  free (t);
  return r;
}

/* Wrap the raw output stream F so that each line feed written to the
   result is written to F as a carriage return and a line feed.  */

static FILE *
text_wrap_output (f, mode, tp)
     FILE *f;
     const char *mode;
     struct text_out **tp;
{
  cookie_io_functions_t io;
  struct text_out *t = (struct text_out *) xmalloc (sizeof *t);

  t->f = f;
  if (tp)
    *tp = t;
  memset (&io, 0, sizeof io);
  io.write = text_out_write;
  io.seek = text_out_seek;
  io.close = text_out_close;
  return fopencookie (t, mode, io);
}
#endif /* EMULATE_TEXT_MODE */

#ifdef EMULATE_TEXT_MODE
/* Nonzero, with errno set as on Win32, if NAME is a directory, which
   Win32 does not open, or is in something that is not a directory.  */

static int
unopenable_p (name)
     const char *name;
{
  struct stat st;

  if (stat (name, &st) != 0)
    {
      if (errno != ENOTDIR)
	return 0;
      errno = ENOENT;
      return 1;
    }
  if (! S_ISDIR (st.st_mode))
    return 0;
  errno = EACCES;
  return 1;
}
#endif

/* Open the file NAME for text_convert_input to convert what is read
   from it.  */

int
text_open (name)
     const char *name;
{
#ifdef EMULATE_TEXT_MODE
  if (unopenable_p (name))
    return -1;
#endif
  return open (name, O_RDONLY, 0666);
}

/* Open NAME as fopen does, in text mode unless MODE has a `b'.  */

FILE *
text_fopen (name, mode)
     const char *name;
     const char *mode;
{
#ifndef EMULATE_TEXT_MODE
  return fopen (name, mode);
#else
  FILE *f;

  if (unopenable_p (name))
    return 0;
  if (strchr (mode, 'b'))
    return fopen (name, mode);

  if (mode[0] == 'r' && !strchr (mode, '+'))
    {
      cookie_io_functions_t io;
      struct text_in *t;
      size_t alloc = 8192;

      f = fopen (name, "rb");
      if (f == 0)
	return 0;
      t = (struct text_in *) xmalloc (sizeof *t);
      t->buf = xmalloc (alloc);
      t->len = t->pos = 0;
      for (;;)
	{
	  size_t n = fread (t->buf + t->len, 1, alloc - t->len, f);
	  t->len += n;
	  if (t->len < alloc)
	    break;
	  alloc *= 2;
	  t->buf = xrealloc (t->buf, alloc);
	}
      fclose (f);
      t->len = text_convert_input (t->buf, t->len);
      memset (&io, 0, sizeof io);
      io.read = text_in_read;
      io.close = text_in_close;
      return fopencookie (t, "r", io);
    }

  f = fopen (name, mode);
  if (f == 0)
    return 0;
  f = text_wrap_output (f, mode, (struct text_out **) 0);
  /* Unbuffered (the raw stream is buffered), so that ftell, which adds
     the bytes waiting in the buffer as they are, not as they will be
     written, gives the position in the file.  */
  if (f)
    setvbuf (f, (char *) 0, _IONBF, 0);
  return f;
#endif
}

/* atoi as on Win32, where a number too large for an int loses its high
   bits.  */

int
text_atoi (s)
     const char *s;
{
#ifndef EMULATE_TEXT_MODE
  return atoi (s);
#else
  unsigned int n = 0;
  int negative;

  while (ISSPACE ((unsigned char) *s))
    s++;
  negative = *s == '-';
  if (*s == '-' || *s == '+')
    s++;
  for (; ISDIGIT ((unsigned char) *s); s++)
    n = n * 10 + (*s - '0');
  return negative ? - n : n;
#endif
}

/* Make stdout and stderr text-mode streams.  */

void
text_stdio ()
{
#ifdef EMULATE_TEXT_MODE
  FILE *out = fdopen (dup (fileno (stdout)), "w");
  FILE *err = fdopen (dup (fileno (stderr)), "w");

  setvbuf (err, NULL, _IONBF, 0);
  stdout = text_wrap_output (out, "w", &stdout_text_out);
  stderr = text_wrap_output (err, "w", (struct text_out **) 0);
  setvbuf (stderr, NULL, _IONBF, 0);
#endif
}

#if defined (_WIN32) || defined (WIN32_COMPAT)

/* The Microsoft C library finds the digits of a number by multiplying
   it by powers of ten with 80-bit mantissas.  The products are not
   exact, so that a number halfway between two decimal numbers of 17
   digits may be rounded either way.  These routines do the same.  */

/* The number .MAN * 2**EXP, the first word of MAN being the most
   significant; its first bit is set.  */

struct decimal_scale
{
  unsigned short man[5];
  int exp;
};

/* 10**1 to 10**7, 10**8 to 10**56 by 8, 10**64 to 10**320 by 64.  */

static const struct decimal_scale powers_of_10[] =
{
  { { 0xa000, 0x0000, 0x0000, 0x0000, 0x0000 }, 4 },
  { { 0xc800, 0x0000, 0x0000, 0x0000, 0x0000 }, 7 },
  { { 0xfa00, 0x0000, 0x0000, 0x0000, 0x0000 }, 10 },
  { { 0x9c40, 0x0000, 0x0000, 0x0000, 0x0000 }, 14 },
  { { 0xc350, 0x0000, 0x0000, 0x0000, 0x0000 }, 17 },
  { { 0xf424, 0x0000, 0x0000, 0x0000, 0x0000 }, 20 },
  { { 0x9896, 0x8000, 0x0000, 0x0000, 0x0000 }, 24 },
  { { 0xbebc, 0x2000, 0x0000, 0x0000, 0x0000 }, 27 },
  { { 0x8e1b, 0xc9bf, 0x0400, 0x0000, 0x0000 }, 54 },
  { { 0xd3c2, 0x1bce, 0xcced, 0xa100, 0x0000 }, 80 },
  { { 0x9dc5, 0xada8, 0x2b70, 0xb59d, 0xf020 }, 107 },
  { { 0xeb19, 0x4f8e, 0x1ae5, 0x25fd, 0x5dd0 }, 133 },
  { { 0xaf29, 0x8d05, 0x0e43, 0x95d6, 0x9671 }, 160 },
  { { 0x8281, 0x8f12, 0x81ed, 0x449f, 0xbff9 }, 187 },
  { { 0xc278, 0x1f49, 0xffcf, 0xa6d5, 0x3cbf }, 213 },
  { { 0x93ba, 0x47c9, 0x80e9, 0x8cdf, 0xc66f }, 426 },
  { { 0xe070, 0xf78d, 0x3927, 0x556a, 0x85bc }, 638 },
  { { 0xaa7e, 0xebfb, 0x9df9, 0xde8d, 0xddbc }, 851 },
  { { 0x8184, 0x2f29, 0xf2cc, 0xe375, 0xe6a1 }, 1064 }
};

/* The same of 1/10.  */

static const struct decimal_scale powers_of_tenth[] =
{
  { { 0xcccc, 0xcccc, 0xcccc, 0xcccc, 0xcccd }, -3 },
  { { 0xa3d7, 0x0a3d, 0x70a3, 0xd70a, 0x3d71 }, -6 },
  { { 0x8312, 0x6e97, 0x8d4f, 0xdf3b, 0x645a }, -9 },
  { { 0xd1b7, 0x1758, 0xe219, 0x652b, 0xd3c3 }, -13 },
  { { 0xa7c5, 0xac47, 0x1b47, 0x8423, 0x0fd0 }, -16 },
  { { 0x8637, 0xbd05, 0xaf6c, 0x69b5, 0xa640 }, -19 },
  { { 0xd6bf, 0x94d5, 0xe57a, 0x42bc, 0x3d33 }, -23 },
  { { 0xabcc, 0x7711, 0x8461, 0xcefc, 0xfdc2 }, -26 },
  { { 0xe695, 0x94be, 0xc44d, 0xe15b, 0x4c2f }, -53 },
  { { 0x9abe, 0x14cd, 0x4475, 0x3b52, 0xc492 }, -79 },
  { { 0xcfb1, 0x1ead, 0x4539, 0x94ba, 0x67de }, -106 },
  { { 0x8b61, 0x313b, 0xbabc, 0xe2c6, 0x2324 }, -132 },
  { { 0xbb12, 0x7c53, 0xb17e, 0xc159, 0x5561 }, -159 },
  { { 0xfb15, 0x8592, 0xbe06, 0x8d2e, 0xeed7 }, -186 },
  { { 0xa87f, 0xea27, 0xa539, 0xe9a5, 0x3f24 }, -212 },
  { { 0xddd0, 0x467c, 0x64bc, 0xe4a0, 0xac7d }, -425 },
  { { 0x91ff, 0x8377, 0x5423, 0xcc06, 0x7b63 }, -637 },
  { { 0xc031, 0x4325, 0x637a, 0x1939, 0xfa91 }, -850 },
  { { 0xfd00, 0xb897, 0x4782, 0x38d0, 0x8921 }, -1063 }
};

/* 1/10 again, rounded down.  */

static const struct decimal_scale one_tenth =
  { { 0xcccc, 0xcccc, 0xcccc, 0xcccc, 0xcccc }, -3 };

/* Multiply *X by *Y.  The partial products that lie entirely below the
   first 96 bits are left out.  */

static void
scale_multiply (x, y)
     struct decimal_scale *x;
     const struct decimal_scale *y;
{
  unsigned short prod[6];
  unsigned int carry = 0, low;
  int col, i;

  /* Column COL has the weight 2**(-16 * (COL + 1)).  */
  for (col = 5; col >= 0; col--)
    {
      low = carry & 0xffff;
      carry >>= 16;
      /* The high halves of the products of the column.  */
      for (i = 0; i <= col && i < 5; i++)
	if (col - i < 5 && i + (col - i) <= 4)
	  {
	    unsigned int t = (unsigned int) x->man[i] * y->man[col - i];

	    low += t >> 16;
	  }
      /* The low halves of those of the column before.  */
      for (i = 0; i <= col - 1 && i < 5; i++)
	if (col - 1 - i < 5)
	  {
	    unsigned int t = (unsigned int) x->man[i] * y->man[col - 1 - i];

	    low += t & 0xffff;
	  }
      prod[col] = low & 0xffff;
      carry += low >> 16;
    }

  x->exp += y->exp;
  if (! (prod[0] & 0x8000))
    {
      for (i = 0; i < 5; i++)
	prod[i] = (prod[i] << 1 | prod[i + 1] >> 15) & 0xffff;
      prod[5] = (prod[5] << 1) & 0xffff;
      x->exp--;
    }

  /* Round to the nearest.  */
  if (prod[5] > 0x8000 || (prod[5] == 0x8000 && (prod[4] & 1)))
    {
      for (i = 4; i >= 0 && prod[i] == 0xffff; i--)
	prod[i] = 0;
      if (i >= 0)
	prod[i]++;
      else
	{
	  prod[0] = 0x8000;
	  x->exp++;
	}
    }
  for (i = 0; i < 5; i++)
    x->man[i] = prod[i];
}

/* Store the 17 significant digits of VALUE, which is positive and
   finite, in DIGITS as a string; return the exponent of the first.  */

static int
text_digits (value, digits)
     double value;
     char *digits;
{
  struct decimal_scale x;
  unsigned short frac[6];
  double f = frexp (value, &x.exp);
  double est;
  int exp, k, i, n;

  /* Estimate the exponent with the logarithm of the mantissa taken as
     linear.  The estimate is at most one too small.  */
  est = 0.30102999566398119521 * (x.exp - 1 + 2 * f - 1);
  exp = (int) est;
  if (est < exp)
    exp--;

  for (i = 0; i < 5; i++)
    {
      f *= 65536;
      x.man[i] = (unsigned short) (unsigned int) f;
      f -= x.man[i];
    }

  /* Scale to .1 <= X < 1.  */
  exp++;
  k = exp < 0 ? -exp : exp;
  for (n = 0; k; k >>= 3, n += 7)
    if (k & 7)
      scale_multiply (&x, (exp < 0 ? powers_of_10
			   : powers_of_tenth) + n + (k & 7) - 1);
  if (x.exp > 0)
    {
      scale_multiply (&x, &one_tenth);
      exp++;
    }

  /* Make it a fraction of 96 bits.  */
  n = -x.exp;
  frac[0] = x.man[0] >> n;
  for (i = 1; i < 5; i++)
    frac[i] = ((((unsigned int) x.man[i - 1] << 16) | x.man[i]) >> n) & 0xffff;
  frac[5] = (((unsigned int) x.man[4] << 16) >> n) & 0xffff;

  for (n = 0; n < 17; n++)
    {
      unsigned int carry = 0;

      for (i = 5; i >= 0; i--)
	{
	  carry += frac[i] * 10;
	  frac[i] = carry & 0xffff;
	  carry >>= 16;
	}
      digits[n] = '0' + carry;
    }
  digits[17] = 0;

  if (frac[0] & 0x8000)
    {
      for (n = 16; n >= 0 && digits[n] == '9'; n--)
	digits[n] = '0';
      if (n >= 0)
	digits[n]++;
      else
	{
	  digits[0] = '1';
	  exp++;
	}
    }
  return exp - 1;
}
#endif /* _WIN32 || WIN32_COMPAT */

/* Format VALUE into BUF as `%.PRECg' does, on Win32 and with
   WIN32_COMPAT as in the Microsoft C library: at most 17 significant
   digits, an exponent of at least three digits
   (`1.0000000000000001e-005') and no sign on a negative zero.  The
   digits are those of VALUE rounded to 17 significant digits, then
   rounded half up to PREC digits.  BUF has room for 40 characters.  */

void
text_format_g (buf, prec, value)
     char *buf;
     int prec;
     double value;
{
#if defined (_WIN32) || defined (WIN32_COMPAT)
  char digits[18];
  char *p = buf;
  int exp, exp_limit, i, n;

  if (value != value)
    {
      strcpy (buf, "1.#QNAN");
      return;
    }
  if (value - value != 0)
    {
      strcpy (buf, value < 0 ? "-1.#INF" : "1.#INF");
      return;
    }
  if (prec < 1)
    prec = 1;
  /* A larger exponent makes the %e style, whatever digits there are.  */
  exp_limit = prec;
  if (prec > 17)
    prec = 17;

  if (value < 0)
    {
      *p++ = '-';
      value = -value;
    }
  if (value == 0)
    {
      strcpy (digits, "00000000000000000");
      exp = 0;
    }
  else
    exp = text_digits (value, digits);

  if (prec < 17 && digits[prec] >= '5')
    {
      for (n = prec - 1; n >= 0 && digits[n] == '9'; n--)
	digits[n] = '0';
      if (n >= 0)
	digits[n]++;
      else
	{
	  digits[0] = '1';
	  exp++;
	}
    }
  digits[prec] = 0;
  for (n = prec; n > 1 && digits[n - 1] == '0'; n--)
    digits[n - 1] = 0;

  if (exp < -4 || exp >= exp_limit)
    {
      *p++ = digits[0];
      if (n > 1)
	{
	  *p++ = '.';
	  memcpy (p, digits + 1, n - 1);
	  p += n - 1;
	}
      sprintf (p, "e%c%03d", exp < 0 ? '-' : '+', exp < 0 ? -exp : exp);
    }
  else if (exp < 0)
    {
      *p++ = '0';
      *p++ = '.';
      for (i = exp; i < -1; i++)
	*p++ = '0';
      strcpy (p, digits);
    }
  else
    {
      for (i = 0; i <= exp; i++)
	*p++ = i < n ? digits[i] : '0';
      if (n > exp + 1)
	{
	  *p++ = '.';
	  strcpy (p, digits + exp + 1);
	}
      else
	*p = 0;
    }
#else
  sprintf (buf, "%.*g", prec, value);
#endif
}

/* The name messages give the program called NAME: on Win32 and with
   WIN32_COMPAT, NAME.exe.  */

char *
text_progname (name)
     const char *name;
{
#if defined (_WIN32) || defined (WIN32_COMPAT)
  size_t len = strlen (name);
  char *p;

  if (len >= 4 && !strcmp (name + len - 4, ".exe"))
    return (char *) name;
  p = xmalloc (len + 5);
  memcpy (p, name, len);
  strcpy (p + len, ".exe");
  return p;
#else
  return (char *) name;
#endif
}

/* Reopen stdout as the text-mode file NAME; return zero on failure.  */

int
text_reopen_stdout (name)
     const char *name;
{
#ifndef EMULATE_TEXT_MODE
  return freopen (name, "w", stdout) != 0;
#else
  /* Keep the stream, which may have been saved (as cccp's deps_stream
     for -M), and write what follows to NAME.  */
  FILE *f = unopenable_p (name) ? 0 : fopen (name, "w");

  if (f == 0)
    return 0;
  fflush (stdout);
  fclose (stdout_text_out->f);
  stdout_text_out->f = f;
  return 1;
#endif
}
