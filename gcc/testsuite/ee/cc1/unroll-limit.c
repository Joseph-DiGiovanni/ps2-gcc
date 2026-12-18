/* -funroll-loops with a known and an unknown number of iterations.
   ARGS: -quiet -O2 -G0 -funroll-loops */

void
copy (int *to, int *from)
{
  int i;
  for (i = 0; i < 64; i++)
    to[i] = from[i];
}

int
sum (int *p, int n)
{
  int i, s = 0;
  for (i = 0; i < n; i++)
    s += p[i] * 3 + (p[i] >> 2);
  return s;
}
