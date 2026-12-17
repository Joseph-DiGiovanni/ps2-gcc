/* A variable that is set several times in a loop with volatile accesses.  */
extern volatile int v;
extern int gw, ga[];

void
f1 (void)
{
  int q = 0;

  do
    {
      q = 5;
      v = q;
      q = 9;
      v = q;
      q = gw;
      q++;
    }
  while (q < 100);
}

void
f2 (int n)
{
  int q = 0;

  do
    {
      v = q;
      q++;
      v = q;
      q = 0;
    }
  while (n--);
}

void
f3 (int k, int m)
{
  int q = 0;

  do
    {
      v = q;
      q = k;
      v = q;
      q = m;
      v = q;
      q = k + 3;
    }
  while (v);
}
