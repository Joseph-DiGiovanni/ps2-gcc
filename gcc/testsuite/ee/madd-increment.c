/* The product of an incremented variable is a multiply-add.  */
int
increment (int n, int k, int x, int *p)
{
  while (n--)
    {
      x = ++x * k;
      p[x & 7] = x;
    }
  return x;
}

int
increment_other (int x, int k)
{
  return (x + 1) * k;
}
