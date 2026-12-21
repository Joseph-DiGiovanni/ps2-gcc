// FLAGS: -O2 -mvu0-use-vf1-vf31
// Built-in functions in inline functions and members.
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

struct vec
{
  v4sf v;
  vec (v4sf a) : v (a) {}
  vec operator+ (const vec &o) const { return __builtin_mips5900_vadd (15, v, o.v, v); }
  vec operator* (float f) const { return __builtin_mips5900_vmulf (15, v, f, v); }
  float x () const { return __builtin_mips5900_vgetf (v, 1); }
};
struct mat { v4sf m[4]; v4sf apply (v4sf) const; };
v4sf mat::apply (v4sf a) const
{
  v4sf t = __builtin_mips5900_vmulbc (15, m[0], a, 1, a);
  t = __builtin_mips5900_vmaddbc (15, t, m[1], a, 2, a);
  t = __builtin_mips5900_vmaddbc (15, t, m[2], a, 4, a);
  return __builtin_mips5900_vmaddbc (15, t, m[3], a, 8, a);
}
void add (vec *p, float f) { p[0] = p[1] + p[2] * f; }
float first (const vec &a, const vec &b) { return (a + b).x (); }
v2di unpack (v8hi a) { return (v2di) __builtin_mips5900_pextlh (a, (v8hi) (ti) 0); }
