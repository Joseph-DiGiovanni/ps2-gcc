// FLAGS: -O0 -g
// A class passed by reference whose address is stored at the start of the
// frame.
struct c { c (const c &); int i; };
void g ();

void f1 (c a) { g (); }
void f2 (int i, c a, c b) { g (); }
