struct S { virtual void f (void *); void g (void *); };
typedef void (S::*PMF) (void *);
struct A { int id; PMF pmf; };
void call (S *s, A *a) { (s->*(a->pmf)) (0); }
void call2 (S *s, PMF p) { (s->*p) (0); }
PMF q = &S::g, r = &S::f;
PMF make () { return &S::f; }
