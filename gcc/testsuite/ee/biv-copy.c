/* An induction variable that is stepped twice, the second time by a copy
   of the sum that was used before.  */
struct s { char pad[40]; int p[4]; int t[6]; };
extern void init (struct s *, int *);

int
f1 (int n, int k)
{
  struct s l;
  int m[9];
  int i = 0, j = 1;

  init (&l, m);
  do
    {
      i = i + j;
      m[k] = l.t[i + 1] + i++;
    }
  while (n);
  return m[1];
}

void
f2 (int *w, int *p, int j, int n)
{
  int i = 0;

  do
    {
      i++;
      w[j] = p[i + 1];
      i++;
    }
  while (i < n);
}

int
f3 (int k)
{
  struct s l;
  struct s a[3];
  int i = 0, j = 1;

  init (&l, a[1].t);
  do
    {
      i = i + j;
      a[1].t[k] = l.p[i + 1];
      i++;
    }
  while (i);
  return l.t[k] + a[2].p[0];
}
