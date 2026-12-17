/* FLAGS: -O2 -G0 -ffixed-16 -ffixed-17 -ffixed-18 -ffixed-19 -ffixed-20 -ffixed-21 */
/* With a frame pointer the address of a local array is one reload.  */
extern void g (int *, char *);
extern void h (int, int, int, int, int, int, int, int, int);

int
f (int n, int p, int q, int r, int s, int t, int u, int v)
{
  int a[40];
  int i;

  g (a, __builtin_alloca (n));
  for (i = 0; i < n; i++)
    {
      h (a[i], a[i + 1], p, q, r, s, t, u, v);
      p += q; q ^= r; r += s; t -= u; u += v; v ^= i; s += n;
    }
  return p + q + r + s + t + u + v;
}
