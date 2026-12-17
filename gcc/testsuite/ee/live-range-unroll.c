/* FLAGS: -O2 -flive-range -funroll-loops */
/* The range of an unrolled loop, whose end is within a basic block.  */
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
extern short gs;
extern u8 gb, eb (u8);
extern long gl;
static int si;
static struct n sn;
extern int e1 (int), e2 (int, int);

int
f1 (struct n *p0, unsigned i1)
{
  double d2 = 0;
  float f3 = 0;
  int q1;

  sn.w = f3 + f3;
  p0 = sn.next;
  for (q1 = 0; q1 < 8; q1 += 2)
    i1 = e2 (i1, gs);
  return q1;
}

float
f2 (short i0, float f1, struct n *p2)
{
  int q1;

  i0 = 1;
  switch (eb (i0))
    {
    case 0:
      i0 = i0 + (p2->next->k / 1000);
    case 10:
      gfa[0x8000 & 7] = f1;
    default:
      gl = sn.l;
    }
  q1 = 3;
  while (q1--)
    {
      i0 = q1 & ! i0;
      i0 = si - i0;
    }
  return (f1 * f1) + (float) i0;
}
