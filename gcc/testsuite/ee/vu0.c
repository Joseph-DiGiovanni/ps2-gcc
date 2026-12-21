/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* Each VU0 built-in function.  The result of vrinit must stay in R, so
   that vrget and vrnext use it directly.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v4sf t_vabs (v4sf a, v4sf b) { return __builtin_mips5900_vabs (7, a, b); }
v4sf t_vadd (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vadd (7, a, b, c);
}
v4sf t_vaddbc (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vaddbc (7, a, b, 4, c);
}
v4sf t_vaddf (v4sf a, float b, v4sf c)
{
  return __builtin_mips5900_vaddf (7, a, b, c);
}
void t_vclip (v4sf a, v4sf b) { __builtin_mips5900_vclip (a, b); }
float t_vdiv (v4sf a, v4sf b) { return __builtin_mips5900_vdiv (a, 4, b, 4); }
v4sf t_vftoi0 (v4sf a, v4sf b) { return __builtin_mips5900_vftoi0 (7, a, b); }
v4sf t_vftoi4 (v4sf a, v4sf b) { return __builtin_mips5900_vftoi4 (7, a, b); }
v4sf t_vftoi12 (v4sf a, v4sf b)
{
  return __builtin_mips5900_vftoi12 (7, a, b);
}
v4sf t_vftoi15 (v4sf a, v4sf b)
{
  return __builtin_mips5900_vftoi15 (7, a, b);
}
v4sf t_vitof0 (v4sf a, v4sf b) { return __builtin_mips5900_vitof0 (7, a, b); }
v4sf t_vitof4 (v4sf a, v4sf b) { return __builtin_mips5900_vitof4 (7, a, b); }
v4sf t_vitof12 (v4sf a, v4sf b)
{
  return __builtin_mips5900_vitof12 (7, a, b);
}
v4sf t_vitof15 (v4sf a, v4sf b)
{
  return __builtin_mips5900_vitof15 (7, a, b);
}
v4sf t_vmadd (v4sf a, v4sf b, v4sf c, v4sf d)
{
  return __builtin_mips5900_vmadd (7, a, b, c, d);
}
v4sf t_vmaddbc (v4sf a, v4sf b, v4sf c, v4sf d)
{
  return __builtin_mips5900_vmaddbc (7, a, b, c, 4, d);
}
v4sf t_vmaddf (v4sf a, v4sf b, float c, v4sf d)
{
  return __builtin_mips5900_vmaddf (7, a, b, c, d);
}
v4sf t_vmax (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vmax (7, a, b, c);
}
v4sf t_vmaxbc (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vmaxbc (7, a, b, 4, c);
}
v4sf t_vmaxf (v4sf a, float b, v4sf c)
{
  return __builtin_mips5900_vmaxf (7, a, b, c);
}
v4sf t_vmini (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vmini (7, a, b, c);
}
v4sf t_vminibc (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vminibc (7, a, b, 4, c);
}
v4sf t_vminif (v4sf a, float b, v4sf c)
{
  return __builtin_mips5900_vminif (7, a, b, c);
}
v4sf t_vmove (v4sf a, v4sf b) { return __builtin_mips5900_vmove (7, a, b); }
v4sf t_vmr32 (v4sf a, v4sf b) { return __builtin_mips5900_vmr32 (7, a, b); }
v4sf t_vmsub (v4sf a, v4sf b, v4sf c, v4sf d)
{
  return __builtin_mips5900_vmsub (7, a, b, c, d);
}
v4sf t_vmsubbc (v4sf a, v4sf b, v4sf c, v4sf d)
{
  return __builtin_mips5900_vmsubbc (7, a, b, c, 4, d);
}
v4sf t_vmsubf (v4sf a, v4sf b, float c, v4sf d)
{
  return __builtin_mips5900_vmsubf (7, a, b, c, d);
}
v4sf t_vmul (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vmul (7, a, b, c);
}
v4sf t_vmulbc (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vmulbc (7, a, b, 4, c);
}
v4sf t_vmulf (v4sf a, float b, v4sf c)
{
  return __builtin_mips5900_vmulf (7, a, b, c);
}
void t_vnop (void) { __builtin_mips5900_vnop (); }
v4sf t_vopmula (v4sf a, v4sf b) { return __builtin_mips5900_vopmula (a, b); }
v4sf t_vopmsub (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vopmsub (a, b, c);
}
void t_vrinit (v4sf a) { __builtin_mips5900_vrinit (a, 1); }
float t_vrsqrt (v4sf a, v4sf b)
{
  return __builtin_mips5900_vrsqrt (a, 4, b, 4);
}
float t_vsqrt (v4sf a) { return __builtin_mips5900_vsqrt (a, 4); }
v4sf t_vsub (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vsub (7, a, b, c);
}
v4sf t_vsubbc (v4sf a, v4sf b, v4sf c)
{
  return __builtin_mips5900_vsubbc (7, a, b, 4, c);
}
v4sf t_vsubf (v4sf a, float b, v4sf c)
{
  return __builtin_mips5900_vsubf (7, a, b, c);
}
float t_vwaitq (float a) { return __builtin_mips5900_vwaitq (a); }
float t_vgetf (v4sf a) { return __builtin_mips5900_vgetf (a, 4); }
v4sf t_vpromotef (float a) { return __builtin_mips5900_vpromotef (a); }
v4sf t_vrget (v4sf a, v4sf b) { return __builtin_mips5900_vrget (7, __builtin_mips5900_vrinit (a, 1), b); }
v4sf t_vrnext (v4sf a, v4sf b) { return __builtin_mips5900_vrnext (7, __builtin_mips5900_vrinit (a, 1), b); }
