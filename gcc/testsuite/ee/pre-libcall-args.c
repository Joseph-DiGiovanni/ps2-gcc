/* FLAGS: -O2 -G0 -mlong-calls */
/* PRE does not move a library call through a register.  */
extern float gf;

int
f1 (void)
{
  long *sp;
  void **pc;
  static void *labels[] = { &&l1, &&l2 };

  goto *pc;
 l1:
  pc++;
 l2:
  {
    float from;
    *(long *) sp = from;
    goto *pc;
  }
}

int
f2 (int n, float x, int *p)
{
  int i, s = 0;

  for (i = 0; i < n; i++)
    {
      s += p[i] * (int) x;
      if (s & 4)
	s ^= (int) x + i;
    }
  return s + (int) gf;
}
