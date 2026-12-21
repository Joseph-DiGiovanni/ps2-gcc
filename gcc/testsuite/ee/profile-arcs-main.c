/* FLAGS: -O2 -fprofile-arcs */
/* The counts are written when main returns.  */
int g ();

int
main (int argc)
{
  if (g (argc))
    return 3;
  return g (1) + 1;
}
