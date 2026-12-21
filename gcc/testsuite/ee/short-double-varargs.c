/* FLAGS: -O2 -fshort-double */
/* With short doubles, the general and the floating point registers have a
   save area each.  */
struct small { short a, b; };
struct large { int a[8]; };
typedef int ti __attribute__ ((mode (TI)));

double
f (int a, float b, ...)
{
  __builtin_va_list ap;
  double r;
  int i;

  __builtin_stdarg_start (ap, b);
  r = __builtin_va_arg (ap, double);
  i = __builtin_va_arg (ap, int);
  r += __builtin_va_arg (ap, struct small).b;
  r += __builtin_va_arg (ap, struct large).a[i];
  r += (int) __builtin_va_arg (ap, ti);
  __builtin_va_end (ap);
  return r + __builtin_va_arg (ap, long);
}

int g (int a, int b, int c, int d, int e, int f, int g, int h, ...)
{
  __builtin_va_list ap;

  __builtin_stdarg_start (ap, h);
  return __builtin_va_arg (ap, int);
}
