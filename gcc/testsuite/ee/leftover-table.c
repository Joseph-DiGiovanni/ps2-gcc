/* The jump table of an unreachable switch stays, and no block moves
   past it.  */
extern int gi, a[];

void
f (char c, int x, char *p)
{
  int n = x ^ x;
  unsigned v = gi;
  int i;

  for (i = 0; i < n; i += 2)
    switch (c)
      {
      case 0:
      case 1:
	v = n;
      case 2:
      case 4:
      case 5:
      }
  v *= ((4 - p[2]) ^ c) << 30;
  while (gi-- > v)
    ;
}
