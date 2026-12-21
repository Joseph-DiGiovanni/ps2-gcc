/* FLAGS: -O2 -gdwarf-2 */
int g ();

int
f (int a, ...)
{
  __builtin_va_list ap;
  int r;

  __builtin_stdarg_start (ap, a);
  r = g (__builtin_va_arg (ap, int));
  return r + a;
}
