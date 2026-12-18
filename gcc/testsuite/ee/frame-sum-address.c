/* The sum of a register and the frame pointer in an address is not computed
   first when combine splits an insn: the constant goes to the frame pointer
   first.  */
struct s { char pad[136]; int t[6]; };
extern void init (struct s *);

int
f1 (int k, int n, struct s *p)
{
  struct s a[3];
  int j = 1;

  init (a);
  p->t[n] = a[k].t[j] + 1;
  return a[1].t[0];
}

void
f2 (int k, int n, struct s *p)
{
  struct s a[3];
  int j = 1;

  p->t[n] = a[k].t[j] + 1;
}

struct t { int a[4]; short h[8], p[8]; int q[4]; };
extern struct t sn;
extern int ga[];

void
f3 (void)
{
  ga[4] = sn.q[! sn.h[1]];
}

void
f4 (int k)
{
  ga[4] = sn.q[k != 0];
}

void
f5 (int k)
{
  struct s a[3];
  int j = 1;

  ga[4] = a[k].t[j];
}
