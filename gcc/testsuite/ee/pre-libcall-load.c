/* PRE of library calls whose arguments are loaded by other insns: constants
   that other calls use as well, copies, and the results of other calls.  */
extern double ed (double), gd, gda[];
extern float gf, gfa[];
extern int gi;
extern long gl;
extern unsigned long gul;

double
f1 (double d, int n)
{
  int i, j;

  if (n & 1)
    {
      d = 3.25 - d;
      gi = -2;
    }
  for (i = 0; i < n; i++)
    {
      for (j = 0; j < 9; j++)
	gfa[j & 7] = 3;
      d = ed (d / 3.25);
    }
  return d;
}

double
f2 (double d, double e, int n)
{
  int i, j;

  if (n & 4)
    gd = 3.25;
  for (i = 0; i < n; i++)
    {
      if (n & 1)
	gd = e * 3.25;
      for (j = 0; j < 9; j++)
	gfa[j & 7] = 3;
      d = ed (e / 3.25);
    }
  return d + e / 3.25 + e * 3.25;
}

void
f3 (double d, int n)
{
  while (n--)
    {
      gd = d - 2.0;
      if (n & 1)
	{
	  gda[1] = d - 2.0;
	  gi = 1;
	}
    }
}

long
f4 (long l, long m, int n)
{
  while (--n > 0)
    {
      if (n & 8)
	{
	  while (--n > 2)
	    gi++;
	  m = l / 7;
	  do
	    {
	      gi++;
	      l = gl * m;
	    }
	  while (gi++ < 9);
	}
      else
	gl = 5 % m;
    }
  return m;
}

double
f5 (double d, double e, int n)
{
  if (d > 2.0)
    {
      gd = e - 2.0;
      e = 0.0 - d;
    }
  while (--n > 0)
    {
      while (--n > 1)
	gd = (0.0 - d) / d;
      gda[1] = (1.5 / 0.0) - d;
    }
  return d - 2.0;
}
