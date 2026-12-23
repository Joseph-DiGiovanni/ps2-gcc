/* FLAGS: -O2 -fno-schedule-insns */
/* The store of a product from LO is needed although a quotient that the
   register allocator puts there is reloaded later.  */
struct s { int a, b; short c; char d; };
extern struct s *gs;
int g ();

int
f (int a, int b, int c, int d)
{
  int v = gs->c;

  g (d, gs->d * (d << 3));
  g (d, (d / c) % v);
  return v;
}
