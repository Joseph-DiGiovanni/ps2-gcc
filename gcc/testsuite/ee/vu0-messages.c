/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* Wrong arguments.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v4sf type (v4si a) { return __builtin_mips5900_vopmula (a, a); }
v4sf many (v4sf a) { return __builtin_mips5900_vopmula (a, a, a); }
v4sf few (v4sf a) { return __builtin_mips5900_vadd (15, a, a); }
