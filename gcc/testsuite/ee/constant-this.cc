// Members of an object at a constant address.
struct A { int a; A (int i) : a (i) { } };
struct P { char c; };
struct B : public P, public A { B (int i) : A (i) { } };
struct C : public A { C (int i) : A (i) { } };
struct D : public B, public C
{
  virtual int g () { return B::a + C::a; }
  D () : B (41), C (42) { }
} d;
int main () { return d.g (); }
