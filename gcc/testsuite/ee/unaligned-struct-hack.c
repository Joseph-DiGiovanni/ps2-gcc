/* FLAGS: -O2 -G0 -funaligned-struct-hack */
/* -funaligned-struct-hack: a bit-field is accessed in the narrowest mode
   that holds it, not in the widest that its alignment allows.  Fields
   that are compared together are still read together, and a volatile one
   is always accessed in the narrowest mode.  */
struct S { unsigned a : 4, b : 4, c : 9, d : 15; int e; };
struct C { char a, b, c, d; short s, t; };
int f1 (struct S *p) { return p->a; }
int f2 (struct S *p) { return p->b; }
int f3 (struct S *p) { return p->c; }
void f4 (struct S *p, int v) { p->b = v; }
void f5 (struct S *p) { p->d = 3; }
int f6 (struct S *p) { return p->a == 3 && p->b == 5; }
int f7 (struct C *p) { return p->a == 1 && p->b == 2; }
int f8 (struct C *p, struct C *q) { return p->a == q->a && p->b == q->b; }
int f9 (struct C *p) { return p->s != 1 || p->t != 2; }
int g1 (volatile struct S *p) { return p->b; }
void g2 (struct S *p) { p->a |= 1; p->c++; }
