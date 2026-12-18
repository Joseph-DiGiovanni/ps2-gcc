/* FLAGS: -O1 */
/* Combine adds a constant to the frame pointer in a sum, and can then
   select an address in the array with a conditional move.  */
struct t { char c[15]; };
extern char gc[];

void
f (int *p, int a)
{
  int j = 1;
  struct t v[5];

  *p = *&j;
  gc[a + 12] = v[j].c[2];
}
