/* FLAGS: -O2 -g */
/* A register that a loop uses gets another one inside of the loop, which the
   stabs describe.  */
extern int g (int);
int h[10];
int f (int a, int b, int c, int d, int e)
{
  int i, s = 0, t = b, u = c, q = d;
  static int z;
  g (1);
  g (t);
  z = q;
  for (i = 0; i < a; i++)
    {
      s += h[i] * t + u * s;
      u ^= s * q;
      t += u;
    }
  g (s);
  g (t);
  g (u);
  g (q);
  g (b);
  g (c);
  return s + t + u + a + q + z + b + c + e;
}
