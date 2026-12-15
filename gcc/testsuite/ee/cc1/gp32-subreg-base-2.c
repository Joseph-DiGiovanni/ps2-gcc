/* The low part of the low part of a DImode integer plus a constant is an
   address too.
   ARGS: -quiet -O2 -G0 -mgp32 */

typedef int di __attribute__ ((mode (DI)));

extern int a[];
extern void f (int);

void
g (void)
{
  di v;
  char c = 32;
  while (1)
    switch (c ? c : a[1])
      {
      case 2:
	f ((short) (c + v));
      }
}
