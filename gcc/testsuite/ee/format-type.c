/* FLAGS: -O2 -Wformat */
/* The type of the argument is named too. */
int printf (const char *, ...); void f (long l, char *p, double d) { printf ("%d %s %d %u %c", l, d, p, p, d); }
