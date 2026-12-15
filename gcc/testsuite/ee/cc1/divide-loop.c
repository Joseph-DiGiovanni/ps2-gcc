/* The division of a doubleword by a constant in a loop: the trial of
   a multiplication by its inverse leaves no register behind.
   DUMPS: rtl
   ARGS: -quiet -O1 -G0 -dr */

unsigned long
f (unsigned long v, int n)
{
  while (n--)
    v -= v / 3;
  return v;
}
