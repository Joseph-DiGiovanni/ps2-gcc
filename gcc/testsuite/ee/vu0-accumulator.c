/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* Chains through the accumulator, and how they are scheduled.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

struct s { struct s *n; v4sf v; };
v4sf transform (v4sf *m, v4sf a)
{
  v4sf t = __builtin_mips5900_vmulbc (15, m[0], a, 1, a);
  t = __builtin_mips5900_vmaddbc (15, t, m[1], a, 2, a);
  t = __builtin_mips5900_vmaddbc (15, t, m[2], a, 4, a);
  return __builtin_mips5900_vmaddbc (15, t, m[3], a, 8, a);
}
v4sf cross (v4sf a, v4sf b) { return __builtin_mips5900_vopmsub (__builtin_mips5900_vopmula (a, b), b, a); }
v4sf copy (v4sf a, v4sf b, v4sf c)
{
  v4sf t = __builtin_mips5900_vopmula (a, b);
  return __builtin_mips5900_vadd (3, __builtin_mips5900_vmsub (7, t, a, b, t), __builtin_mips5900_vabs (1, t, a), c);
}
/* The second product waits for the use of the first one.  */
void wait (v4sf a, v4sf b, v4sf c, v4sf *p, struct s *s)
{
  v4sf x = __builtin_mips5900_vmul (15, a, b, c);
  v4sf y = __builtin_mips5900_vmadd (15, s->v, b, c, a);
  p[0] = __builtin_mips5900_vmadd (15, x, b, s->n->n->n->v, c);
  p[1] = __builtin_mips5900_vmadd (15, y, b, a, c);
}
/* One use is enough.  */
void wait2 (v4sf a, v4sf b, v4sf c, v4sf *p, struct s *s)
{
  v4sf x = __builtin_mips5900_vmul (15, a, b, c);
  v4sf y = __builtin_mips5900_vmadd (15, s->v, b, c, a);
  p[0] = __builtin_mips5900_vmadd (15, x, b, s->n->n->n->v, c);
  p[1] = __builtin_mips5900_vmadd (15, y, b, a, c);
  p[2] = __builtin_mips5900_vmadd (15, x, b, a, c);
}
