/* Combine and products: loads from an array of structures at a constant
   address in a conversion, and a product that is known to be zero.  */
struct m { int a[3]; int k; int b[36]; };
struct n { long a[3]; float w; long l; };
static struct n sn;
extern int e1 (int);

void
f1 (int i)
{
  struct m *p = 0;

  sn.w = (float) p[i].k;
}

void
f2 (unsigned i)
{
  struct m *p = 0;

  sn.l = (unsigned) p[i].k;
}

void
f3 (struct m *p, int i)
{
  int s = 0;
  int q;

  for (q = 0; q < 9; q++)
    e1 (q + s);
  if (i)
    p[i].k = s * s;
}
