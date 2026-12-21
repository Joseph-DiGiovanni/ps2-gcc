/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* A register that has a vector only during reload is saved as a whole.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

struct s { v4sf v; v4sf m[4]; v16qi b; v8hi h[4]; };
extern v8hi h;
extern float x;
extern v16qi g (v16qi);
v4sf f (int i, v4sf a, struct s *y, struct s *z, v16qi b)
{
  y->h[i & 3] = h;
  y->b = g (b);
  return __builtin_mips5900_vmsubf (15, __builtin_mips5900_vmadd (8, z[i].v, y->m[1], (v4sf) b, z[1].v),
		  __builtin_mips5900_vmsubf (15, a, a, x, a),
		  __builtin_mips5900_vrsqrt (a, 4, y->m[1], 2), (v4sf) b);
}
