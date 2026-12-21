/* FLAGS: -O2 -funaligned-struct-hack */
/* Bit-fields are accessed in the narrowest mode.  */
struct a { int x : 1, y : 10, z : 3; unsigned w : 20; int v; };
struct b { unsigned short p : 4, q : 9, r : 3; };
struct c { long l : 40; long m : 20; int n : 7; };
void f (struct a *p, int x) { p->x = x; p->y = x; }
int g (struct a *p) { return p->y + p->z + p->w; }
void h (struct b *p, int x) { p->q = x; }
void j (struct c *p, long x) { p->l = x; p->m = x; }
long k (struct c *p) { return p->l + p->m + p->n; }
int l (struct a *p) { return p->x && p->z == 2; }
