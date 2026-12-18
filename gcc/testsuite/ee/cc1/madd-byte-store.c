/* The address of the element is a multiply-add in its own place, not in
   that of the extension of the byte.  */
struct n
{
  struct n *next, *prev;
  int k;
  char name[36];
};

extern struct n sn;
extern int ga[], gu;
extern float w;

void
f (int i, struct n *p, int j)
{
  sn.k = 3;
  p[gu].k = ((unsigned char *) &sn)[j] = ga[i];
}

void
g (int i, int k, struct n *p, unsigned char *q, int j)
{
  p[i * k].k = q[j];
}
