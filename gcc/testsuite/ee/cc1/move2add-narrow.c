/* ARGS: -quiet -O1 -G0 */
/* The flag needs a load of its own: the register holds 0x8000 before, of
   which only the low byte is 0.  */
struct n
{
  int k;
  unsigned int a:3, b:7, c:12;
  int d:9;
  unsigned int e:1;
  char name[10];
};

extern struct n gn, *gp, sn;
extern unsigned long l;

unsigned int
f (struct n *p, int i, unsigned int j)
{
  long z = 0;

  j = gn.e;
  (&sn)[j % 4].k = (gp->name[0x8000] = (j == i && j >= i));
  l = z;
  return 0x7fff;
}
