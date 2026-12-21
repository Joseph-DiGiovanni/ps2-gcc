/* Multimedia built-in functions that use HI and LO.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v4si t_pmaddh (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmaddh ((v8hi) a, (v8hi) b);
}
v2di t_pmadduw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmadduw ((v4si) a, (v4si) b);
}
v2di t_pmaddw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmaddw ((v4si) a, (v4si) b);
}
v2di t_pmfhi (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhi ();
}
v8hi t_pmfhl_lh (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhl_lh ();
}
v4si t_pmfhl_lw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhl_lw ();
}
v8hi t_pmfhl_sh (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhl_sh ();
}
v2di t_pmfhl_slw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhl_slw ();
}
v4si t_pmfhl_uw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmfhl_uw ();
}
v2di t_pmflo (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmflo ();
}
v4si t_pmsubh (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmsubh ((v8hi) a, (v8hi) b);
}
v2di t_pmsubw (v4si a, v4si b)
{
  __builtin_mips5900_pmtlo ((v2di) a);
  __builtin_mips5900_pmthi ((v2di) b);
  return __builtin_mips5900_pmsubw ((v4si) a, (v4si) b);
}
/* The result of one insn is the accumulator of the next.  */
v4si chain (v8hi a, v8hi b, v8hi c)
{
  __builtin_mips5900_pmulth (a, b);
  __builtin_mips5900_pmaddh (b, c);
  __builtin_mips5900_pmsubh (a, c);
  return __builtin_mips5900_pmfhl_lw ();
}
/* The products are used across a branch.  */
v2di branch (v4si a, v4si b, int i)
{
  if (i)
    __builtin_mips5900_pmultw (a, b);
  else
    __builtin_mips5900_pmthl_lw (a);
  return __builtin_mips5900_pmfhi ();
}
