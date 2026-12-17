/* FLAGS: -O2 -G0 -fpic */
/* Without split addresses, a 128-bit value is loaded from a register plus
   any constant, as other values are: a negative offset counts as
   unsigned, a large offset or an array stays in the instruction.  */
typedef int T __attribute__ ((mode (TI)));
struct V { T q; int a[4]; };
extern T ga[]; extern struct V gv[];
T f1 (struct V *p) { return p[-1].q; }
T f2 (T *p) { return p[-1]; }
int f3 (int *p) { return p[-1]; }
void f4 (T *p, T *q) { p[-1] = q[1]; }
T f5 (int i) { return ga[i - 1]; }
T f6 (T *p, unsigned i) { return p[i - 1]; }
T f7 (T *p) { return p[5000]; }
void f8 (T *p) { ga[3] = p[-5000]; }
T f9 (int i) { return gv[i].q; }
T g1 (void) { return ga[4]; }
