/* A volatile asm does not order the other uses of a register it uses.  */
void clear (float *);
void f (float *o, float *p, float *q)
{
  float w[16];
  clear (w);
  w[0] = q[0];
  w[5] = q[1];
  w[10] = q[2];
  asm volatile ("#use %0 %1 %2" : : "r" (o), "r" (p), "r" (w) : "memory");
}
