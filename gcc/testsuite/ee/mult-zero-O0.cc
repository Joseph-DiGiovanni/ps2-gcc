// FLAGS: -O0
// A product with zero that is computed.
struct A { int a; virtual int f (int); };
extern A *p;
int f1 (int i) { return p->f (i) * 0; }
int f2 (int i) { return p->f (i) * 0 + i; }
