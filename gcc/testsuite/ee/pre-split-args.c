/* FLAGS: -O2 -G0 -fno-force-mem */
/* A library call whose argument is a variable moves only if the insn that
   loads the high part of the variable's address is the first one in the
   function that does, or if that one has gone.  */
struct s { char c[3]; float f; long l; };
extern int gi, ga[];
extern struct s gs, *gp;
extern float gf;
extern double gd;

int
f1 (int k, int n)
{
  int i;

  ga[k] = (int) (gp->f * gf);
  do
    i = n | 1;
  while (gi > k);
  if ((gi ? (int) gs.l : n) * (int) gf)
    switch (n)
      {
      case 0:
	gd = .25f;
      }
  return i;
}
