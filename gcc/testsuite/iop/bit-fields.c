struct b { unsigned a : 3; int b : 7; unsigned c : 14; unsigned long d : 8; short e : 5; } x;
int get (struct b *p) { return p->a + p->b + p->c + p->d + p->e; }
void set (int v) { x.a = v; x.b = v; x.c = 5; x.d = 1; x.e = v >> 3; }
