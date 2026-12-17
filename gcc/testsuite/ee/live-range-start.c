/* FLAGS: -O2 -flive-range */
/* A range starts in front of an outer loop that has no label, and stops
   at the start of the function.  */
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
extern int gi;
extern unsigned gua[32];
extern struct n gn, *gp, gna[4];
static const int ctab[8] = { 1, 5, 9, 22, -3, 4, 100, 7 };
extern int e1 (int), e2 (int, int);

int
f1 (struct n *p0)
{
  float f1 = 0;
  float f2 = 0;
  int q1;
  int q2;

  gp->f.a = gi;
  for (q1 = 0; q1 < 10; q1 += 2)
    {
      gua[(q1 & q1) & 31] = ctab[0xff000000 & 7];
      gna[q1].s += (q1 >> 5);
      q2 = 8;
      while (q2--)
	{
	  q2 = 0x12345678;
	  q1 = p0->fn (q1, (q1 * q2));
	  p0 = &gna[q1 & 3];
	}
    }
  gp->u.h[1] = q2 + q2;
  return (u16) q1 * (q2 - q1);
}

int
f2 (int n, int *p, int s, int t)
{
  do
    {
      do
	s += e1 (*p++);
      while (--n > 0);
      s -= t;
    }
  while (e1 (s));
  return s + n;
}
