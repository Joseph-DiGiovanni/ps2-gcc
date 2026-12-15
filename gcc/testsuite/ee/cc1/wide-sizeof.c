/* Arithmetic on 128 bits is an error also where it is not evaluated.  */

typedef int s128 __attribute__ ((mode (TI)));
s128 x;

int
f (void)
{
  return sizeof (x + x);
}
