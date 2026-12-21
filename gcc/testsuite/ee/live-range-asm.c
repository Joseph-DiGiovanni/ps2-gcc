/* The outputs of an asm share its operands.  */
typedef unsigned int u128 __attribute__ ((mode (TI)));
void f (u128 *d, u128 *s, int shift, int n)
{
  do
    {
      u128 lo, hi;
      asm ("mtsab %4, 0\n\tqfsrv %0, %2, %3\n\tqfsrv %1, %3, %2"
	   : "=&r" (lo), "=r" (hi) : "r" (s[0]), "r" (s[1]), "r" (shift));
      d[0] = lo;
      d[1] = hi;
      s += shift;
      d += shift * 2;
    }
  while (--n > 0);
  d[0] = s[shift];
}
