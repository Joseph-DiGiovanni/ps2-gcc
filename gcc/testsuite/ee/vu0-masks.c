/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* Destination masks, fields and float operands.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v4sf mask0 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (0, a, b, c); }
v4sf mask1 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (1, a, b, c); }
v4sf mask2 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (2, a, b, c); }
v4sf mask3 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (3, a, b, c); }
v4sf mask4 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (4, a, b, c); }
v4sf mask5 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (5, a, b, c); }
v4sf mask6 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (6, a, b, c); }
v4sf mask7 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (7, a, b, c); }
v4sf mask8 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (8, a, b, c); }
v4sf mask9 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (9, a, b, c); }
v4sf mask10 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (10, a, b, c); }
v4sf mask11 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (11, a, b, c); }
v4sf mask12 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (12, a, b, c); }
v4sf mask13 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (13, a, b, c); }
v4sf mask14 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (14, a, b, c); }
v4sf mask15 (v4sf a, v4sf b, v4sf c) { return __builtin_mips5900_vadd (15, a, b, c); }
/* With all fields the last argument is evaluated, but not used.  */
extern v4sf g (void);
v4sf merge (v4sf a, v4sf b) { return __builtin_mips5900_vsub (15, a, b, g ()); }
v4sf convert (v4sf a, v4sf b) { return __builtin_mips5900_vitof0 (15, a, b); }
v4sf field (v4sf a, v4sf b) { return __builtin_mips5900_vmulbc (15, a, b, 8, a); }
v4sf scale (v4sf a, float *p) { return __builtin_mips5900_vmulf (15, a, *p, a); }
v4sf add_zero (v4sf a, v4sf b) { return __builtin_mips5900_vaddf (7, a, 0.0f, b); }
v4sf add_one (v4sf a, v4sf b) { return __builtin_mips5900_vaddf (7, a, 1.0f, b); }
v4sf divide (v4sf a, v4sf b)
{
  return __builtin_mips5900_vmulf (15, a, __builtin_mips5900_vdiv (a, 1, b, 8), a);
}
v4sf clamp (v4sf a, float x, float y)
{
  return __builtin_mips5900_vminif (15, __builtin_mips5900_vmaxf (15, a, x, a), y, a);
}
