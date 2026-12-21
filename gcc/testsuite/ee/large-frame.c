/* Frames whose arguments need more than a 16-bit offset.  */
int g (int *, ...);
int f (int a, int b, int c, int d, int e, int h, int i, int j, int k, int l, int m)
{
  int x[20000];
  g (x, a, &l);
  return x[3] + l + m;
}
int near (int a, int b, int c, int d, int e, int h, int i, int j, int k, int m)
{
  int x[8060];
  g (x);
  return x[3] + m;
}
int va (int a, ...)
{
  __builtin_va_list v;
  int x[20000];
  __builtin_stdarg_start (v, a);
  g (x);
  return __builtin_va_arg (v, int) + __builtin_va_arg (v, long);
}
