/* A variable in a VU0 register has GCC's number of the register in its
   stab.
   ARGS: -quiet -O2 -G0 -g */

typedef int ti __attribute__ ((mode (TI)));
register ti vf5 asm ("vf5");
register ti last asm ("vf31");

void
copy (ti *p)
{
  register ti t asm ("vf12") = *p;
  asm volatile ("vmul.xyzw %0,%0,%0" : "=f" (t) : "0" (t));
  *p = t;
}
