/* The operand letters H and A of asm templates.  */
int f1 (int a, int b)
{
  int l, h;
  asm ("mult%A3 %2,%3" : "=l" (l), "=h" (h) : "r" (a), "r" (b));
  asm ("x %0 [%H0]" : : "l" (l));
  asm ("x %0 [%H0]" : : "r" (a));
  return l + h;
}
