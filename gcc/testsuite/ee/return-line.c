/* FLAGS: -O3 -g */
/* Line numbers around a return without a frame.  */
foo (p1, p2)
     short p1, *p2;
{
  int a;
  return (int) p1 + (int) *p2;
}
