/* FLAGS: -O2 -Wall -fprintf-formats=printf-formats.def */
extern int print (const char *, ...) __attribute__ ((format (printf, 1, 2)));

void
f (int i)
{
  print ("%W %d", i, i);
}
