/* FLAGS: -Os */
/* Live range splitting when optimizing for size.  */
int f (int n, int *p, int *q)
{
  int i, s = 0, t = n * 3;
  q[0] = t;
  for (i = 0; i < n; i++)
    s += p[i] ^ t;
  q[1] = t;
  return s + t + n;
}
