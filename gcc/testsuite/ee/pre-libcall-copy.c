/* The new copy of a library call that PRE moves out of a loop ends in a
   move from the register the call returns its value in.  */
struct s { int a[3]; };
extern struct s gs[];
int g ();

int
f1 (float x, int b)
{
  int v[7], w[9];
  g (v);
  for (;;)
    for (; gs[(int) x].a[0];)
      {
	w[2] = v[(int) x];
	g (w);
      }
}

int
f2 (float x)
{
  char c = g ();
  struct s v;
  for (;;)
    for (; gs[(int) x].a[1];)
      {
	v.a[(int) x] = c;
	g (&v);
      }
}
