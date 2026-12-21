/* A named argument in an FP register takes no general register from the
   arguments after it.  */
typedef __builtin_va_list va_list;
int g (float, va_list);

int
f1 (float a, ...)
{
  va_list ap;
  int r;
  __builtin_stdarg_start (ap, a);
  r = g (a, ap);
  return r;
}

int
f2 (int a, float b, ...)
{
  va_list ap;
  int r;
  __builtin_stdarg_start (ap, b);
  r = __builtin_va_arg (ap, int) + __builtin_va_arg (ap, int);
  return r + a;
}

int f3 (float a, float b, ...) { return 1; }
int f4 (float a, int b, ...) { return b; }
int f5 (int a, int b, int c, int d, int e, int f, int h, float j, ...) { return 1; }
