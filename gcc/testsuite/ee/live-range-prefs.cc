// FLAGS: -O2 -G0 -fno-exceptions -fno-rtti -flive-range
// A register that has a copy in several ranges prefers the hard register
// of the copy that was allocated first.
struct S { int a; unsigned bg : 8; long l; };
extern "C" { int h (int, int); }
extern int ga[];
extern struct S gs, *gp;
static int si;
int
f1 (short p, unsigned q)
{
  short v = -7;
  for (int i = 0; i < 37; i += 2)
    {
      ga[i] += (q + v) | (si | 256);
      v |= gs.a ? 308 : h ((int) gs.l, h (gp->bg, -1));
    }
  if (v > gp->bg)
    return (unsigned char) si;
  for (int i = 0; i < p; i++)
    ga[i] += (unsigned char) h (gp->bg, si);
  return h (q, h (v, 4));
}
