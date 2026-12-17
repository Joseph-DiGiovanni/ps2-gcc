/* FLAGS: -O2 -G0 -flive-range */
/* If one copy gets no hard register, all live ranges are undone.  */
struct S { int a; short b; char c[3]; int bf : 1; long l; };
extern int gi, ga[];
extern struct S gs, *gp;
extern float gf;
extern int h (int, int), k (int, int, struct S *);
int
f1 (unsigned p, unsigned long q)
{
  int v2 = p;
  int v3 = ga[gp->c[2] & 31];
  short v4 = h (p, p);

  while (gi-- > v3)
    ;
  {
    int i;
    for (i = 0; i < 20; i += 2)
      {
	if ((v4 + gi) ? (v3 / (gp->a | 1)) : (int) gf)
	  gp->l = k ((gs.bf % 8) ^ 4, (305419896 ^ 32767) + h (v3, -206), gp);
	if (h (gs.b, v2))
	  continue;
	gp->a = (1 >> 11) - ((p - v4) < (7 - v3));
	p = ((int) gs.l << 12) ? (q | (gs.bf % 3)) : gi;
      }
  }
}
