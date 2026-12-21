/* Two insns are issued in a cycle if they use different pipelines.  */
int g (int);
int f (int a, float *p, int *q, float x)
{
  float y = p[0] * x + p[1];
  int i = a * 5 + q[2];
  p[2] = y;
  q[3] = i;
  q[4] = 0;
  p[3] = 0;
  g (i);
  return i + q[5];
}
long h (int a, int b, int c, long *p) { p[1] = a; return (long) a * b + c + p[2]; }
