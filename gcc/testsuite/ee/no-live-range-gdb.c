/* FLAGS: -O2 -g -fno-live-range-gdb */
/* Split live ranges are not described.  */
extern int g (int);
int v1 (int a, int *h)
{
  int i, s = g (1), t = g (2), u = g (3), w = g (4), x = g (5), y = g (6);
  int z = g (7), k = g (8), l = g (9), m = g (10), n = g (11);
  for (i = 0; i < a; i++)
    {
      s += h[i] * t + u * s;
      t += u;
      u += w;
    }
  g (s); g (t); g (u); g (w); g (x); g (y); g (z); g (k); g (l); g (m); g (n);
  return s + t + u + w + x + y + z + k + l + m + n;
}
