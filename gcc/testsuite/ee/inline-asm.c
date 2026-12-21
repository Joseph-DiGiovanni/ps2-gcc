/* Operands and clobbers of an asm.  */
int f (int a, int b)
{
  int r;
  asm ("#NAME %0 %1 %2 %3" : "=r" (r) : "r" (a), "I" (5), "m" (b) : "$8", "$16");
  return r;
}
void m (int *p) { asm volatile ("#use %0" : : "m" (p[3]) : "memory"); }
