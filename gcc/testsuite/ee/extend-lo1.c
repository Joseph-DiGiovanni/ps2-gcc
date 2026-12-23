/* The quotient i / 3 lives in LO1 when no general register is left, and is
   extended from there.  */
typedef long s64;

struct p { short x, y; };
struct v { float x, y, z; };
union u { int i; float f; unsigned char b[4]; };
struct n
{
  struct n *next, *prev;
  int k;
  short s;
  s64 l;
  struct v v;
  union u u;
  struct p p[3];
  char name[10];
  int (*fn) (int, int);
};

extern int gi, gua[], ctab[];
extern unsigned int gu;
extern float gf, gfa[];
extern s64 gl;
extern struct n gn, *gp, gna[], sn;
extern struct v ev (struct v, float);

struct n *
f (int a, short b, int c, unsigned int d)
{
  float e = 0;
  int i, j, k;

  switch (3)
    {
    case 1:
      gp = b > b;
    case 4:
      a = sn.k = b;
    case 5:
      gp->k = b;
    }
  if (gua[d] < b)
    {
      for (; i < gp->k; i = 2)
	{
	  (int) gu = gp->s;
	  gna[a].s = d;
	}
      if ((gl = gl))
	i = gn.u.i;
      switch (c)
	{
	case 0:
	  i = gp->u.i;
	case 1:
	  gp->v = ev (gp->v, (float) gl);
	case 2:
	  ctab[gp->next->k & 7];
	}
    }
  else
    {
      gfa[7] = gn.v.y * e;
      for (;;)
	;
    }
  for (; k < 10;)
    gp->l = (gl | (k / 3)) & ~(j * j);
  return gp->next;
}
