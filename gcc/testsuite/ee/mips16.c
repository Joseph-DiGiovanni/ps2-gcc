/* FLAGS: -O2 -mips16 */
/* The mips16 has no sibling calls and no multiply with three operands,
   and the arguments on the stack are addressed from the end of the
   frame.  */
int f1 (int a) { return g (a + 1); }
int f2 (int a, int b) { return a * b; }
int
f3 (int a, int b, int c, int d, int e, int f, int g, int h, int i, int j)
{
  return f4 (a, b, c, d, e, f, g, h, i, j) + 1;
}
