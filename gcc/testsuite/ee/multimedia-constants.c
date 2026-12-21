/* Constant operands of multimedia built-in functions.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v4si zero1 (v4si a) { return __builtin_mips5900_paddw ((v4si) (ti) 0, a); }
v4si zero2 (v4si a) { return __builtin_mips5900_psubw (a, (v4si) (ti) 0); }
v2di zero_product (v4si a) { return __builtin_mips5900_pmultuw (a, (v4si) (ti) 0); }
v4si small (v4si a) { return __builtin_mips5900_paddw (a, (v4si) (ti) 5); }
v4si wide (v4si a) { return __builtin_mips5900_paddw (a, (v4si) (ti) 0x123456789abcdefL); }
v2di zero (void) { return (v2di) (ti) 0; }
v8hi count (v8hi a) { return __builtin_mips5900_psllh (a, 17); }
v4si count2 (v4si a) { return __builtin_mips5900_psrlw (a, 33); }
v4si count3 (v4si a, int i) { return __builtin_mips5900_psraw (a, i); }
void shift_amount (int i) { __builtin_mips5900_mtsab (i, 5); __builtin_mips5900_mtsah (3, 7); }
void shift_register (ti *p) { *p = __builtin_mips5900_qfsrv (p[1], p[2]); }
/* Zero is still known after a volatile insn.  */
extern v4si g (v4si, v4si);
v4si known (v4si a)
{
  v2di zero = (v2di) (ti) 0;
  asm volatile ("nop");
  return g (a, (v4si) zero);
}
