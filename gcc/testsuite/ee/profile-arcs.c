/* FLAGS: -O1 -fprofile-arcs */
/* The counters of the edges are incremented by a function that preserves
   the registers.  */
extern int g (int);
extern int a[];

int
f1 (int x)
{
  if (x > 3)
    return g (x);
  while (x < 10)
    x += g (x);
  return x;
}

int
f2 (int x, int y)
{
  return x > 3 ? y : x;
}

int
f3 (int *p, int n)
{
  int i, s = 0;

  for (i = 0; i < n; i++)
    if (p[i] & 1)
      s += a[p[i]];
    else
      switch (p[i])
	{
	case 0: s -= 1; break;
	case 2: s = g (s) * 3; break;
	case 4: return s;
	}
  return s;
}
