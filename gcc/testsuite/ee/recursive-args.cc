// FLAGS: -O3 -G0 -fno-exceptions
// The arguments of a recursive call are evaluated in each expansion of
// the call, and count for whether the function is inlined.
struct B { int i; };
B add (const B &l, const B &r) { B v; v.i = l.i + r.i; return v; }
B sub (const B &l, int r) { B v; v.i = l.i - r; return v; }

B
rec (const B &r)
{
  if (r.i < 2)
    return r;
  else
    return add (rec (sub (r, 1)), rec (sub (r, 2)));
}

B twice (const B &r) { if (r.i < 2) return r; return twice (twice (r)); }

int
use ()
{
  B k;
  k.i = 15;
  k = rec (k);
  return k.i != 610;
}
