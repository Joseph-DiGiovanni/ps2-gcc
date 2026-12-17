/* FLAGS: -O2 -G0 */
/* PRE moves whole library calls (128-bit registers aside, the R5900 has
   no doubleword division and no double-precision FPU) and the constants
   that they take.  A call that is available in a block is computed again
   at its end.  */
extern int g (int);
extern double x[9], gd;
extern long long y[9];
double f1 (double a, double b, int n) { double r; if (n) g (1); r = a * b; if (g (n)) return a * b; return r + 1; }
double f2 (double a, double b, int n) { double r = 0; if (n) g (1); if (g (3)) r = a * b; g (2); return r + a * b; }
void f3 (unsigned long long a, unsigned long long b, int n) { if (n) g (1); y[0] = a % b; if (g (2)) g (2); y[2] = a / b; if (g (3)) g (4); y[1] = a % b; g (1); y[4] = a / b; }
void f4 (double a, double b, int n) { if (n) g (1); g (5); do x[g (1)] = a * b; while (g (n)); }
void f5 (double a, double b, int n) { if (n) g (1); if (g (2)) x[0] = a * b; else x[1] = a - b; if (g (3)) x[2] = a * b; else x[2] = b; x[3] = a * b; }
void f6 (int a, unsigned b, int n) { if (n) g (1); x[0] = b; if (g (3)) g (5); x[3] = b; }
void f7 (long long a, int n) { if (n) g (1); y[0] = a / 70000; if (g (2)) g (2); y[2] = a / 70000; }
void f8 (double a, int n) { if (n) g (1); do { g (3); x[0] = a / 3.0; } while (g (9)); }
double f9 (double a, int n) { if (n) g (1); if (a > 0) gd = a + 0.0; if (n) g (2); return a; }
double g1 (double a, int n) { double x = 1.5, y; if (n) g (1); x = 2.5; y = a + x; if (n) g (2); return x * y; }
