// FLAGS: -O2 -G0 -fno-exceptions
// The arguments of a call that returns a class are evaluated in each
// expansion of the outer call.
struct T { int a; T (); T (const T &); };
struct D { D (); ~D (); D (const D &); int x; };
T ft (); T conv (const T &); void gt (T);
D fd (); D dc (const D &); void gd (D);
struct V { virtual T m (T); };

void h1 () { gt (conv (ft ())); }
void h2 () { gd (dc (fd ())); }
void h3 () { gt (conv (T ())); }
void h4 (V *v) { gt (v->m (conv (v->m (ft ())))); }
void h5 (int a) { gt (conv (({ T t; t.a = a; t; }))); }
