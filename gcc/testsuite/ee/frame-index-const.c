/* FLAGS: -Os */
/* The constant of an index goes to the frame pointer when that is the
   first of the two other operands of the address, too.  */
struct s { long a[4]; float b[10]; };

void
f (struct s *s, int b)
{
  struct s v[5];
  int j = 2;

  v[j].b[j] = v[b].b[-7] = j;
  *s = v[b];
}
