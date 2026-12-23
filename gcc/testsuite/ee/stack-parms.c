/* FLAGS: -O2 -g */
/* Parameters passed on the stack that live there, because their address
   is taken or no register is left, have a second stab.  */
extern int g (int, int, int, int);
extern void h (int *, int, int);

int
lives_on_stack (int a, int b, int c, int d, int e, int f, int g1, int h1,
		int i, int j, int k)
{
  int x[4];

  h (x, i, j);
  return g (a + b + c + d, e + f, g1 + h1, x[1]) + i * 3 + j + k + x[0];
}

int
lives_in_register (int a, int b, int c, int d, int e, int f, int g1, int h1,
		   int i)
{
  int s = g (a, b, c, i);

  return s + i;
}
