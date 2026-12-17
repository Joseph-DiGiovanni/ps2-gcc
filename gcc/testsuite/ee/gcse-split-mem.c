/* FLAGS: -O2 -G0 -mlong-calls */
/* PRE moves a library call whose argument is loaded from a split
   address.  */
struct S { int a; float f; };
extern struct S *gp;
int
f1 (short p, long q)
{
  short v0 = gp->a;
  int v1 = p ^ 255;
  int v3 = p >> 1;

  if ((v1 | v3) & (v3 & v1))
    {
      int i;
      for (i = 0; i < 14; i += 2)
	;
    }
  else if (-32769 | v0)
    return 32767 - v1;
  if (255 + v3)
    gp->f = (float) v3;
}
