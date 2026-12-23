/* Store motion puts a store that belongs at the start of an empty block
   after the start of the next one.  */
extern float gf, gfa[];
extern long gl;
extern int gi, ga[];
extern unsigned char gb;

void
f (short i, int n)
{
  int q;

  gf = (float) gl * gf;
  i = gi;
  if ((i / 10) & 1)
    {
      switch (i)
	{
	case 0:
	  i = i;
	case 3:
	  i = 3;
	case 6:
	  i = i | i;
	case 12:
	  i = (ga[i & 31] = ga[i & 7]);
	  break;
	case 15:
	  i = gb;
	  gf = (gf * gf) * gf;
	}
      while (n--)
	ga[n] = gl;
    }
  for (q = 0; q < 3; q++)
    gfa[i & 7] = gf - (gfa[q] - gf);
}

extern double ed (double);

double
g (double d, long m, int n)
{
  do
    {
      gl = m;
      while (n)
	do
	  {
	    d = ed (d);
	    gl = 5;
	  }
	while (gi);
    }
  while (9);
}
