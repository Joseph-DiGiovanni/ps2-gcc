/* FLAGS: -O2 -mvu0-use-vf1-vf31 */
/* Operand letters of an asm for VU0 instructions.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

void f0 (void) { asm volatile ("# %v0 %u0" : : "i" (0)); }
void f1 (void) { asm volatile ("# %v0 %u0" : : "i" (1)); }
void f2 (void) { asm volatile ("# %v0 %u0" : : "i" (2)); }
void f3 (void) { asm volatile ("# %v0 %u0" : : "i" (3)); }
void f4 (void) { asm volatile ("# %v0 %u0" : : "i" (4)); }
void f8 (void) { asm volatile ("# %v0 %u0" : : "i" (8)); }
void f16 (void) { asm volatile ("# %v0 %u0" : : "i" (16)); }
void f32 (void) { asm volatile ("# %v0 %u0" : : "i" (32)); }
void f64 (void) { asm volatile ("# %v0 %u0" : : "i" (64)); }
void f128 (void) { asm volatile ("# %v0 %u0" : : "i" (128)); }
void f256 (void) { asm volatile ("# %v0 %u0" : : "i" (256)); }
void f512 (void) { asm volatile ("# %v0 %u0" : : "i" (512)); }
void f1024 (void) { asm volatile ("# %v0 %u0" : : "i" (1024)); }
void f2048 (void) { asm volatile ("# %v0 %u0" : : "i" (2048)); }
void all (void) { asm volatile ("# %v0" : : "i" (15)); }
void zero (void) { asm volatile ("# %z0 %f0 %R0 %G0" : : "F" (0.0f)); }
void one (void) { asm volatile ("# %z0 %f0 %R0 %G0" : : "F" (1.0f)); }
void none (int i) { asm volatile ("# <%A0> <%H0> <%U0>" : : "r" (i)); }
v4sf vector (v4sf a, v4sf b)
{
  asm ("vadd%f1.%v3 %0,%1,%2" : "=j" (a) : "j" (a), "j" (b), "i" (7));
  return a;
}
