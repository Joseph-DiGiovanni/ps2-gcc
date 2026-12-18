/* ARGS: -quiet -O2 -G0 -fexceptions -frtti */

struct A { A (); virtual ~A (); virtual int f (); int x; };
struct B : A { int f (); };

int
g (A *p)
{
  A a;
  try
    {
      if (B *b = dynamic_cast<B *> (p))
	return b->x;
      return a.f ();
    }
  catch (int i)
    {
      return i;
    }
}
