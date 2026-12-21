/* FLAGS: -O1 -mint64 */
/* A register that is known to be zero is not loaded for a subtraction.  */
struct n { struct n *prev; int k; float w; long l; float z; };
extern struct n sn, *gp, gna[];
extern int ct[], ga[];
extern long gl;
extern unsigned long gul;
extern int ef (), e3 ();

int
f (struct n *p0)
{
  unsigned i1 = 0;
  struct n *p2 = 0;
  float f3 = 0, f5 = 0;
  char i4 = 0;
  int q1, q2, q3, q4;

  for (; q1;)
    {
      i4 = q1;
      p2->z;
      i4 = ct[7] + -i1;
    }
  for (; q2 = 0; q2--)
    ga[(q1 < 5) & 7];
  if ((q1 < q1) & (f5 > f3))
    {
    }
  sn.w = p0->prev->z;
  for (; q3 > 0; q3--)
    ef ();
  q4 = 0;
  do
    {
      gul = sn.l - gl;
      e3 (1, gna + q3, (float) (i4 ^ q1));
    }
  while (q4 < i1);
}
