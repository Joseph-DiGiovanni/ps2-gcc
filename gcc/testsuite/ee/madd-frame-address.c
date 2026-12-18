/* The accumulator of a multiply-add is the address of an array in the
   stack frame, for which no register is left: reload adds the offset of
   the array to the sum.  */
struct s { char pad[40]; int a[4]; short q[8]; int t[6]; };
extern int g ();
extern int gt[];

int
f1 (int n, int k, struct s *p)
{
  struct s l;
  struct s a[3];
  int m[9];
  int w[4][5];
  int i = 0, r = g (w);

  for (; k;)
    r = l.q[k];
  do
    {
      w[k + 4][i + 1] = gt[k];
      g (a[1]);
    }
  while (n);
  if (w[k][i & 3])
    g (a[1], w, a[1]);
  return p->a[i];
}
