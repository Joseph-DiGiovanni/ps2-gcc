/* FLAGS: -O3 -g */
/* The offsets in stabs are those of the frame.  */
long foo ()
{
  long x;
  asm ("" : "=r" (x) : "m" (x));
  return x;
}
