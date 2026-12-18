/* ARGS: -quiet -O1 -G0 */
/* A multiply-accumulate takes a new accumulator although its result
   register was set by another multiply-accumulate.  */
int f1 (int a, int b, int c) { return ((c * c + a) * (a + b) + a) >> 3; }
int f2 (int a, int b, int v) { return (a * b + a) + (v - a) + b; }

int
f3 (int a, int b, int v)
{
  int r = a * b + v;

  r = r * b + a;
  return r ^ v;
}

/* None is made in the place of an insn other than the sum.  */
int
f4 (int a, int b, int c)
{
  int t = a * b + c;

  return (a * b - t) * t;
}

int
f5 (int a, int b)
{
  int t = b * a + b;

  return (t - b * a) & t;
}
