/* FLAGS: -O2 -mvu0-use-vf0-vf3 */
/* Moves between VU0 and the other registers.  vf0 is never allocated.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

extern v4sf g (v4sf, float);
v4sf save (v4sf a, v4sf b, float x)
{
  v4sf c = __builtin_mips5900_vadd (15, a, b, a);
  return __builtin_mips5900_vmul (15, g (c, x), c, b);
}
float two_zeros (v4sf a, v4sf b, v4sf *p, float *q)
{
  float x = 0, y = 0;
  while (q[0] > x)
    {
      p[0] = __builtin_mips5900_vaddf (3, a, x, b);
      p[1] = __builtin_mips5900_vaddf (3, b, y, a);
      x += y;
      q++;
    }
  return x + y;
}
void pressure (v4sf *p)
{
  v4sf a = p[0], b = p[1], c = p[2], d = p[3], e = p[4];
  p[0] = __builtin_mips5900_vadd (15, a, b, a);
  p[1] = __builtin_mips5900_vsub (15, c, d, a);
  p[2] = __builtin_mips5900_vmul (15, e, a, a);
  p[3] = __builtin_mips5900_vmax (15, b, d, a);
  p[4] = __builtin_mips5900_vmini (15, c, e, a);
}
v4sf pair (float *p, float x, float y, v4sf a)
{
  p[0] = x * y;
  p[1] = __builtin_mips5900_vgetf (a, 2);
  p[2] = -x;
  return __builtin_mips5900_vaddf (15, a, p[3], a);
}
