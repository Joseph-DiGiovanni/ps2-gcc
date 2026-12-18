// The assignment operator of a class with an anonymous union that holds
// an array or a class.
struct a { int i; a &operator= (const a &); };
struct b { a m; union { int u[4]; float f; }; int n; };
void f1 (b &x, const b &y) { x = y; }
