/* FLAGS: -O1 -G0 */
/* The address of an array element in the stack frame is an inclusive or
   if the offset of the element has no bit in common with that of the
   array.  */
struct v { float x, y, z; };
struct s { char pad[40]; int c; short q[8]; struct v v[6]; };
extern int g ();

int
f1 (int n, int k)
{
  struct s l;
  int i = 0, a = 0;

  if (i < k)
    g ();
  g (l, 39, &l.v[i].y, a);
  return l.q[k];
}
