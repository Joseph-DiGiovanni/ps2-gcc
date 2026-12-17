/* FLAGS: -O2 -G0 -flive-range */
/* A pseudo whose live range was split does not take the register of its
   copy when a pseudo of lower priority prefers that one.  */
struct s { short b; char c[8]; float f; struct s *n; int bf : 9; unsigned u : 10; };
extern int gi, ga[];
extern struct s *gp;
extern int xi (int), xj ();

int
f1 (char a, unsigned b, struct s *p)
{
  xj (-(a + b), xi (0));
  xj (a, gp);
  {
    int i;

    for (; i; i++)
      {
	gp->f = b = (gi < 0) % 8;
	if (xi (b & b))
	  {
	  }
	gp->bf = (int) ((float) a) + ga[31];
      }
  }
  {
    int j;

    for (; j < 6; j = 2)
      b *= (a + b) && (xj (4, b) & (gp->b < 17));
  }
}
