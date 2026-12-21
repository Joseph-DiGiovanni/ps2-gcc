/* FLAGS: -O0 */
/* A complex float is returned in two registers.  */
extern __complex__ float foo (void);
extern __complex__ float g;
extern double r, i;

__complex__ float f1 (void) { return foo (); }
void f2 (void) { __complex__ double d = foo (); r = __real__ d; i = __imag__ d; }
void f3 (void) { __complex__ float x[1]; x[0] = foo (); g = x[0] + x[0]; }
int f4 (void) { return foo () == g; }
float f5 (void) { return __imag__ foo (); }
