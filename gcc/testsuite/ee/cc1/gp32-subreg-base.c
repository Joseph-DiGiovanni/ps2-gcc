/* The low word of a DImode integer serves as an address.
   ARGS: -quiet -O2 -G0 -mgp32 */

typedef int di __attribute__ ((mode (DI)));

int
f (int *p)
{
  di x = (int) p;
  return ((int *) (int) x)[3];
}

int
g (di x)
{
  return *(int *) (int) x;
}
