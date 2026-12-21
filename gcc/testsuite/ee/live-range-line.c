/* FLAGS: -O2 -g */
/* Line numbers next to the copies of a live range.  */
extern int *open_it (int);
extern int put (int *, int);
int f (int n, int y)
{
  int i, s = y * 3, t = y;
  int *p = open_it (y);
  if (n)
    {
      if (p == 0)
	goto out;
      s = p[1];
      for (i = 0; i < n; i++)
	t += put (p, s);
      p[2] = t;
      p[3] = s;
    }
out:
  return t + s;
}
