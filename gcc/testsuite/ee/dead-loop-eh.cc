/* FLAGS: -O2 -G0 */
/* With -fexceptions a loop that gcse makes unreachable keeps its
   block.  */
struct s { short b; struct s *n; };
extern struct s *gp;
int
f (unsigned long p1)
{
  int v0 = (-32769 | -458);
  int v3 = (int) (float) p1;
  switch (v0)
    {
    case 0:
    case 1:
    l1:
      if (v0 > 3)
	goto l1;
    }
  return -(v3 + gp->n->b);
}
