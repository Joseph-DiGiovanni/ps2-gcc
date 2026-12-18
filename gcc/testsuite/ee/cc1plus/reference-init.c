// The initialization of a reference uses no explicit constructor.
struct a { explicit a (int); };
void f () { const a &r = 1; }
