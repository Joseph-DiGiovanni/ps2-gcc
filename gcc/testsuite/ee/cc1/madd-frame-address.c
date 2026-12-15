/* The accumulator of a multiply-add is the address of an array in the
   stack frame, for which no register is left: reload adds the offset of the
   array to the sum.  */
struct v
{
  float x, y, z;
};

struct s
{
  char pad[40];
  int c, p[4];
  float a[4];
  short q[8];
  struct v v[5];
  int t[6];
};

extern int g ();
extern struct s gb;

int
f (int n, int k, float x, struct s *p)
{
  struct s l;
  struct s m[3];
  int b[9];
  int w[4][5];
  int i = 0, j = 1, a = 0;

  g (&l, m, b, w);
  l.a[3] = a;
  a = g (39, &m[1], a);
  for (j = 0; j < k; j++)
    {
      a = g (&l, &m[1], a, 8);
      gb.t[k] = (int) x;
    }
  l.v[k].y = (int) x;
  w[i * 2][i * 2] = a;
  p->t[j] = n;
  return a + p[i + j].c;
}
