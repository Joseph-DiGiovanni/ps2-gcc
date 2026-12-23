// FLAGS: -O2 -G0 -fno-exceptions -funaligned-pointers
// A reload register can need a wider slot in the frame than was expected,
// which moves the return address.
typedef int ti __attribute__ ((mode (TI)));
struct ref { int kind, value; ref () {} ref (const ref &); ~ref () { drop (); }
	     void drop (); void clear (int); };
struct words { int v[7]; };
extern const words table;
struct vec { float x, y, z, w; } __attribute__ ((aligned (16)));
extern ref get (int, ref *, const void *, ...);
extern int put (void *, vec *, ti, ti, float, float, float, float);

ref
move (void *object, int count, ref *args)
{
  words copy = table;
  vec at, a, b;
  float f0, f1, f2, f3;

  get (7, args, &copy, &f0, &f1, &at, &f2, &f3, &a, &b);
  ref result;
  result.clear (0);
  put (object, &at, *(ti *) &a, *(ti *) &b, f0, f1, f2, f3);
  return result;
}
