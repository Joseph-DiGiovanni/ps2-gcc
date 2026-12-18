/* The constant of an index stays outside the sum of the index and the
   address of an array in the stack frame, but it is added to a constant
   that the address has already.  */
struct s { int p[8]; int t[40]; };
extern struct s *gp;
int g ();

int f1 (int m) { char d[2]; g (d); return d[m - 1]; }
int f2 (int m) { unsigned char d[100]; g (d); return d[m + 2]; }
void f3 (int m, char *q) { char d[100]; g (d); d[m - 1] = *q; }
int f4 (int m) { char d[100]; g (d); return d[m - 1] + d[m + 1]; }
int f5 (char *m) { char d[100]; g (d); return d[*m - 1]; }
int f6 (int m, int n) { char d[4][100]; int j = 1; g (d); return d[m][j]; }
void f7 (int m, int n) { int d[4][100]; int j = 1; gp->t[n] = d[m][j] + 1; }
void f8 (int m, int n) { struct s d[3]; int j = 1; gp->t[n] = d[m].t[j] + 1; }
int f9 (int m) { struct s d[3]; g (d); return d[m].t[3]; }

int
f10 (int m, struct s *q)
{
  struct s d[3], e;
  int j = 1;
  g (d, &e);
  return d[m].t[j] + e.t[m + 2] + q[m].t[j];
}
