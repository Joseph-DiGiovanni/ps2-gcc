/* The depth of the loops is not computed again after live range splitting
   if no block was added: the outer loop is gone by then.  */
struct n { struct n *prev; int k; short p[3]; int (*fn) (int, int); };
extern struct n gn, sn;
extern int ga[], gua[];
extern float gfa[];

void
f (struct n *p0)
{
  int q1, q2;

  do
    {
      if (++q1 < (&gn) > gn.fn (q1, q1))
	{
	  gfa[q1 & 7] = p0->p[q1] = sn.k;
	  gua[31];
	}
      for (q2 = 0; q2 < 3; q2++)
	{
	  q1 = !(q2 <= q2 ? q2 : q1);
	  ga[*(int *) p0];
	  q2 = q1;
	}
      q1++;
    }
  while (q1 < (&gn)->k);
}
