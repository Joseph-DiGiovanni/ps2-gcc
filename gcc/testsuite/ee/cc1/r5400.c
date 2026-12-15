/* ARGS: -quiet -O2 -G0 -mcpu=r5400 */
/* The VR5400 issues two instructions a cycle, of whatever kind; a
   multiplication takes 3 cycles and a division 34.  */
int f1 (int a, int b, int *p) { return a * b + p[0] / p[1] + p[2]; }

float
f2 (float a, float b, float *p)
{
  float x = a * b;
  p[0] = x + p[1];
  p[2] = a / b;
  p[3] = b - a;
  return x * p[4];
}

int
f3 (int *p, int *q, int n)
{
  int i, s = 0;
  for (i = 0; i < n; i++)
    s += p[i] * q[i];
  return s;
}

int f4 (float a, int b) { return (int) a + (a < 1.0f ? b : -b); }
