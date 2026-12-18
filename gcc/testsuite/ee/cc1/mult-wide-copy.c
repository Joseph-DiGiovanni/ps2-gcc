/* The product of two sign-extended words that is copied to an argument
   register of __muldi3 stays an insn of its own.
   ARGS: -quiet -O1 -G0 */

struct s { int m; } *p;

int
f (long x, short y)
{
  short v = 127 * x * p->m;
  return v + y;
}

long
g (int a, int b, long c)
{
  return (long) a * b * c;
}
