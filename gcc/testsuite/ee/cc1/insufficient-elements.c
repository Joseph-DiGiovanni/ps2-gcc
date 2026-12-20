/* An initializer of static storage that leaves the end of the object to
   be filled gives a warning, for padding and unions too.
   ARGS: -quiet -O2 -G0 -W */

struct a { int i, j; } a1 = { 1 }, a2 = { 1, 2 };
struct p { int i; char c; } p1 = { 1, 2 };
union u { char c; int i; } u1 = { 1 };
union v { int i; char c; } v1 = { 1 };
struct b { int i : 3; int j : 5; } b1 = { 1 };
struct z { int n; int f[0]; } z1 = { 1 };
int array[4] = { 1, 2 };
int rows[2][3] = { { 1, 2 }, { 1, 2, 3 } };
char string[4] = { "ab" };
int none[] = { 1, 2 };

void
f (void)
{
  static struct a local = { 1 };
  struct a automatic = { 1 };
  extern void g (void *);
  g (&local);
  g (&automatic);
}
