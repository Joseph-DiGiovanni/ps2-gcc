/* Both registers that a jump compares are known to be constant, so that it
   becomes an unconditional one.  */
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned long u64;
struct p { short x, y; };
struct v { float x, y, z; };
struct f { unsigned a : 3, b : 7, c : 12; int d : 9; unsigned e : 1;
	   u64 f : 40, g : 24; };
union u { int i; float f; u8 b[4]; u16 h[2]; };
struct n { struct n *next, *prev; int k; u8 t; short s; float w; long l;
	   struct v v; union u u; struct f f; struct p p[3]; char nm[10];
	   int (*fn) (int, int); };
extern float gf, gfa[8];
extern u8 gb, eb (u8);
extern struct n gn, *gp, gna[4];
extern char gstr[];
static struct n sn;
extern void ev (const void *, ...);

u8
f1 (int i0)
{
  int i1 = 0;
  u16 i2 = 0;
  float f3 = 0;
  int i4 = 0;
  struct n *p5 = 0;
  int q1;

  p5[i2++].k = gb <= p5->fn (i2, i4);
  q1 = 0;
  do
    {
      if ((i1 ^ i1) == (i4 + i4))
	{
	  i4 = i2;
	  i2 = (i2 - i0) & (i0 | q1);
	  gn.next->k = i4;
	}
      i0 = i1;
      q1++;
    }
  while (q1 < 100);
  gfa[7] = f3;
  if ((i1 != i0 ? i4 : i0) < q1)
    {
      if (gn.fn (q1, i0))
	{
	  sn.w += (&gp->v.x)[i0];
	  i1 = --i2;
	  gfa[5] = f3;
	}
      sn.p[i0].x = i0 ^ ((i1 + q1) | (((u8 *) gp)[i1] = i1));
      ev (gstr, (double) f3, (u64) i0);
    }
  return 0;
}
