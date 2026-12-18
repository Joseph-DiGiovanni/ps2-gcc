/* What becomes a multiply-add: not a sum with a narrow variable, but the
   product of an incremented variable.  */
int
narrow (int n, int k, unsigned char c, int *p)
{
  while (n--)
    p[n] = (unsigned char) (p[n] * k + c);
  return n;
}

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
