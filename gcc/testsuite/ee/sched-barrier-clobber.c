/* FLAGS: -O2 -fprofile-arcs */
/* A barrier that clobbers a register leaves its earlier uses to the later
   sets.  The save of $31 comes before the one of $17.  */
extern float ga[], gf;
extern int gi;
extern float e (float, float);

void
f (unsigned short i, float *p, signed char j, unsigned k, signed char m)
{
  (ga[3] / gf) * e (p[1], ga[j]);
  gi = p[2] - k;
}

int
g (int *p, int n)
{
  int s = 0;

  while (n--)
    s += e (p[n], s);
  return s;
}
