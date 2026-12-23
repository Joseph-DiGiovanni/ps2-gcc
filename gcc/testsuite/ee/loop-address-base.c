/* FLAGS: -O2 */
/* Loops that store through reduced addresses on the stack.  */
struct s { float m[34]; char n; };
struct u { short m; };
extern struct s gs[];
extern struct u gu[];
extern char gc[];
extern int gp, ga[];
int g ();

void
f1 (int b, int x)
{
  int i, j;

  for (i = 0; i < b; i++)
    {
      gu[x].m = gc[5];
      for (j = 0; i; j++)
	gs[b].m[j] = *&i;
    }
}

int
f2 (int b)
{
  char v[4][25];
  int i = g ();

  for (; gp;)
    for (; i < gp; i++)
      v[i + 8][b + 2] = 255;
  return v[b][b];
}

int
f3 (int a, int b)
{
  unsigned v[8];
  int i, j = b;

  for (i = a; i;)
    for (; j < v[a * 2]; j++)
      {
	v[a + 16] = 1;
	g (&i);
      }
  return ga[a + b] < v[b] - v[i];
}

struct t { unsigned m[8]; int n[4]; };

void
f4 (int a, struct t *p)
{
  struct t v;
  int j;

  for (;;)
    {
      for (j = a; a; j++)
	v.n[j] = v.m[5];
      *p = v;
    }
}
