/* A product and a quotient are not added by a multiply-accumulate, also
   when the insn that divides gives the remainder too.  */
extern int gi;
int g ();

int f1 (int a, int b, int c) { return b * c + a / c + a % c; }
int f2 (int a, int b, int c) { int q = b * c; q += a / 10; q += a % 10; return q; }

int
f3 (int a, int b, int c)
{
  int d;
  int e = b * c;
  d = a / c;
  gi = a % c;
  return e + d;
}

int
f4 (int a, int b, int c)
{
  int d;
  int e = b * c;
  d = a % c;
  gi = a / c;
  return e + d + 3;
}

int f5 (int a, int b, int c) { return b * c + a / c; }
int f6 (int a, int b, int c) { int d = a / c, e = b % c; return b * c + d + e; }
unsigned f7 (unsigned a, unsigned b, unsigned c) { return b * c + a / c + a % c; }
