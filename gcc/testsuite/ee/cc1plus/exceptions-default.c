/* The defaults for exceptions and run-time type information.
   ARGS: -quiet -O2 -G0 */

struct A { A (); virtual ~A (); virtual int f (); int x; };

int A::f () { return x; }

int
g ()
{
  A a;
  return a.f ();
}
