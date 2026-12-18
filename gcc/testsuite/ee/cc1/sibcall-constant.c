/* A call through a register that holds the address of a function, both
   set in parts, matches the pattern of a sibling call.
   ARGS: -quiet -O2 -G0 */

extern int f (int *);
extern int more (int *);

extern inline void
put (int *p, int (*func) (int *))
{
  func (p);
}

int
test (int c)
{
  int a[4], b[4];
  more (a);
  put (a, f);
  more (b);
  for (; c;)
    c += a[c];
  put (b, f);
  return b[0];
}
