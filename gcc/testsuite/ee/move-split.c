/* A move that is left of a conditional move is like the other moves after
   reload.  */
extern unsigned char gb;
extern int ct[], si;
struct n { int k; short s; };
extern struct n gna[];

unsigned long
f (float i2, unsigned short i3, float f4, long l5, int i6, struct n *p7,
   signed char i8, unsigned i9)
{
  int i10 = 0, q1, q2;
  unsigned long l11 = 0;
  struct n *p12 = 0;

  for (; 0; (i6, i10) = i9)
    {
      for (;; q2--)
	gb = gna[i8].s | ct[ct[q1 & 7] & 7];
      if (ct[i3 & 7])
	{
	  i9 = i10 * i10 + (i6 > 1) < l5 ? i8 * i9 : si;
	  q2 = (p12->k > 31) + (i6 < 1);
	}
    }
  if (i10 == i6 || q2 == i10)
    return i10 & 0x10000 ?: l11;
  return l11 << 48;
}
