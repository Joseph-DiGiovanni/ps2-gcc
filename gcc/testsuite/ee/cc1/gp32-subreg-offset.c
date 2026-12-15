/* ARGS: -quiet -O2 -G0 -mgp32 */
/* The low part of a constant that a wider pseudo held is an offset from
   a register too: adding a zero that is found so late takes no insn.  */
extern int a[];
int g ();

void
f1 (int n, int x)
{
  long long v = 1000000;
  int i;
  while (g (n))
    {
      do
	v = 0.5f;
      while (i);
      if (x == 11)
	a[63] += v;
    }
}

int
f2 (int n, int x)
{
  long long v = 1000000;
  do
    v = 0;
  while (g (n));
  if (x == 11)
    a[63] += v;
  return x;
}
