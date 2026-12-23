// FLAGS: -O2 -mno-split-addresses
// The address of a string constant is compared with zero after inlining.
static inline const char *f () { return ""; }
static inline char *g () { return 0; }

int
main ()
{
  if (f () == 0)
    return 2;
  if (g () != 0)
    return 3;
  if (f () == 0)
    return 4;
  return 0;
}
