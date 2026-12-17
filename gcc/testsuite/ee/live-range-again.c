/* FLAGS: -O2 -G0 -flive-range */
/* After the live ranges have been undone, a pseudo prefers the register
   that its copies had.  */
struct s { float f; int bf : 2; unsigned u : 19; };
extern int gi, ga[];
extern struct s gs, *gp;

int
f1 (char a, unsigned b, struct s *p)
{
  short v = (b | a);
  int n = 0;
  int m = (b = a);

  {
    int i;

    for (; i < 3; i = 2)
      {
	{
	  int j;

	  for (j = 0; j < n; j += 2)
	    {
	    }
	}
	gp->bf = (int) ((gp->f / .5f) * (float) m);
      }
  }
  switch (v)
    {
    case 0:
      {
	int k;

	for (k = 0; k < b; k = 2)
	  ga[k] = gi;
      }
    }
}
