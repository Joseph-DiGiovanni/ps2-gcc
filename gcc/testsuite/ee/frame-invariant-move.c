/* FLAGS: -O2 -G0 -fno-omit-frame-pointer */
/* The address of a local array goes directly to an argument register.  */
extern int end (int *, int *), ne (int *, int *), k (int);
int f (int n)
{
  int a[4], b[4], c[4];
  int i = 0, s = 0, t = 0, u = 1, v = 2, w = 3, x = 4;
  end (b, a);
  while (ne (c, b))
    {
      end (b, a); s += k (u); t += k (v); u ^= k (w); v += k (x); w -= k (s); x += k (t) + i++;
      end (c, b); ne (a, c); end (a, b); s ^= n; ne (c, a);
    }
  return s + t + u + v + w + x;
}
