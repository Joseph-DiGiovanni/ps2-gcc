// FLAGS: -O2 -fembedded-cxx
// Multiple inheritance and mutable are diagnosed, but not again when a
// template is instantiated.
struct a { int i; };
struct b { int j; };
struct c : a, b { mutable int k; };
template <class T> struct d : a, b { T t; };
d<int> e;
