/* FLAGS: -O2 -G0 */
/* The edges are made again after blocks were merged behind a split
   live range; their probabilities align the labels.  */
struct s { unsigned a; char b[2]; };
struct t { int a[8]; int b; };
extern struct s *gp;
extern struct t gt[];
int h ();

void
f (float x, char *p, struct s q)
{
  struct s v[1];
  struct s w;
  int i, j;

  for (; j; j++)
    for (; w.a;)
      for (;;)
	{
	  v[i].b[2] = h ();
	  v[i].b[i] = (w.b[i] * gt[j].a[(int) x]
		       ? (1 < gt[p[2]].a[i] ? 1
			  : (v[3].a < (unsigned) w.b ? 1 : gp->a))
		       : j);
	}
}
