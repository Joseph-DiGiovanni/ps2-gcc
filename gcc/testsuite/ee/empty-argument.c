/* An argument without a size takes no register.  */
struct empty {};
struct zero { int z[0]; };

int f1 (struct empty e, int a, int b) { return a - b; }
int f2 (int a, struct zero z, int b) { return a - b; }

int
f3 (int a)
{
  struct empty e;
  struct zero z;

  return f1 (e, a, 2) + f2 (3, z, a);
}
