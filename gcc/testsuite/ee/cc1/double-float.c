/* Double multiplications, divisions and square roots in the FPU take 8,
   36 and 112 cycles in the scheduler.
   ARGS: -quiet -O2 -G0 -mdouble-float -ffast-math  */
double sqrt (double);
extern double gd;
extern float gf;
extern int gi;
double f1 (int a, int b) { gf += 1.0f; return (double) a * (double) b; }
double f2 (double a, double b, int c) { double q = a / b; gi = c + 1; gd = a - b; return q + 1.0; }
double f3 (double a, double b, int c) { gi = c * 3; gf += 2.0f; return sqrt (a) + b; }
