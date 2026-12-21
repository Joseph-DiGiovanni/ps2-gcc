// FLAGS: -O2 -fembedded-cxx -fpermissive
// Multiple inheritance and mutable are diagnosed, and there are no exceptions.
struct A { virtual ~A (); int a; };
struct B { int b; };
struct C : A, B { mutable int m; };
struct D { ~D (); };
void g ();
void f () { D d; g (); }
