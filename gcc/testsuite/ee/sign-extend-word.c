/* FLAGS: -O2 */
/* Combine can sign extend the low part of a register in SImode.  */
struct s { short m; };
extern struct s ga[], *gp;
extern char gc[];
extern int gi[];

int
f (struct s s, char *p, int q, int a, float x)
{
  struct s v, w[2];
  int j = ga[p[3]].m = v.m < gp->m ? w[(int) x].m : gp->m;

  gc[j] = v.m - v.m + 1;
  v.m = gp->m;
  gi[7]++;
  return v.m;
}
