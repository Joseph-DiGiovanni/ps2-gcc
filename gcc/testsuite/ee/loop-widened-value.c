/* The final value of a long variable that is calculated from an int.  */
extern long l;
extern int n;

void
product (signed char c)
{
  int i;

  for (i = 0; i < 4; i++)
    l = (c >> 2) * i;
}

void
sum (int c)
{
  int s = 0, i;

  for (i = 0; i < 7; i++)
    {
      s += c;
      l = s * 4;
      s += 3;
    }
  n = s;
}
