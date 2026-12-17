/* FLAGS: -O1 -fgcse -G0 */
/* Jump runs after gcse whenever an edge was split, and then makes a
   conditional move of the size of the string.  */
struct string { char *b, *p; };
extern void init (struct string *);
extern int use (int);

void
f1 (int x, int y)
{
  struct string s;

  if (x || y)
    {
      init (&s);
      use (s.b == s.p ? 0 : s.p - s.b);
    }
}

void
f2 (int x)
{
  struct string s;

  init (&s);
  use (s.b == s.p ? 0 : s.p - s.b);
  while (x)
    use (2);
}

void
f3 (int x, int y)
{
  struct string s;

  if (x && y)
    {
      init (&s);
      use (s.b == s.p ? 0 : s.p - s.b);
    }
}
