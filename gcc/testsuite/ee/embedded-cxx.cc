// FLAGS: -O2 -fembedded-cxx
// There are no exceptions and no run-time type information, and virtual
// functions are called through thunks.
struct a { virtual int f (); int i; };
struct b { ~b (); };
int a::f () { return i; }
int call (a *p) { b x; return p->f (); }
