/* Exceptions and run-time type information are off by default.
   ARGS: -quiet -O2 -G0 */

struct A { A (); virtual ~A (); virtual int f (); int x; };

int A::f () { return x; }

int
g ()
{
  A a;
  return a.f ();
}
