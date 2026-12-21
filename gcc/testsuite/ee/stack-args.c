/* Arguments on the stack are addressed by the stack pointer.  */
int g (int *);
int f (int a, int b, int c, int d, int e, int h, int i, int j, int k, int l)
{
  int x[4];
  g (x);
  return x[1] + k + l;
}
int *addr (int a, int b, int c, int d, int e, int h, int i, int j, int k, int l)
{
  g (&k);
  return &l;
}
void *ret (void) { g (0); return __builtin_return_address (0); }
int va (int a, ...)
{
  __builtin_va_list v;
  __builtin_stdarg_start (v, a);
  return __builtin_va_arg (v, int) + __builtin_va_arg (v, double);
}
