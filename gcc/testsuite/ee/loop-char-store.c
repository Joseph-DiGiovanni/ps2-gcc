/* The load of N must not leave the outer loop: the store in the inner
   loop, whose address is strength reduced, may change it.  */
extern int n;

struct s
{
  int a[4];
  char name[8];
};

int
f (int q, int r, struct s *p)
{
  int k = 0, j;

  for (;; k = 2)
    {
      while (q)
	{
	  k = q * n;
	  q = k;
	}
      j = 0;
      do
	{
	  p->name[++k] = r;
	  j++;
	}
      while (j);
    }
}
