/* An index into an array in the stack frame is added to the stack pointer,
   and the offset of the array goes into the memory reference.  */
extern void fill (void *, void *);

struct s
{
  int pad[38];
  int t[6];
};

int
load (int i)
{
  struct s l;

  fill (&l, 0);
  return l.t[i];
}

void
store (int i, int j, int v)
{
  struct s l[2];
  int m[9];

  fill (l, m);
  l[1].t[i] = v;
  m[j + 1] = v;
  fill (l, m);
}
