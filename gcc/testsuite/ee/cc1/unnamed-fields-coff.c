/* The anonymous union and the padding have made-up names in the COFF
   debugging information.
   ARGS: -quiet -O2 -G0 -gcoff */

struct s
{
  union { int i; float f; };
  int low : 5;
  int : 3;
  int high : 8;
} s;

int
get (void)
{
  return s.i + s.high;
}
