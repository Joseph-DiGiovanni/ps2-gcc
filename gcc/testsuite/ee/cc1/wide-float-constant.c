/* A floating constant converted to 128 bits is an error like a floating
   variable.  */

typedef int s128 __attribute__ ((mode (TI)));
s128 x;

void
f (void)
{
  x = 1;
  x = 1.0f;
}
