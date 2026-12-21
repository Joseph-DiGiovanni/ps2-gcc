// A class with one base and no members has the mode of the base.
struct a { float f; };
struct b : a { int g (); };
struct c { char s[4]; } __attribute__ ((aligned (4)));
struct d : c { };
struct e { int i __attribute__ ((mode (TI))); };
struct f : e { };
b f1 (int i, b x, b y) { return i ? x : y; }
float f2 (b x) { return x.f; }
int f3 (d x) { return x.s[1]; }
d f4 (d *p) { return *p; }
f f5 (f x) { return x; }
