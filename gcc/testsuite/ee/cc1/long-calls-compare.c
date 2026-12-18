/* The address of dpcmp in different comparisons with -mlong-calls.
   ARGS: -quiet -O2 -G0 -mlong-calls  */
extern int gi, gj;
void f1 (double a, double b) { gi = a < b; gj = a == b; }
void f2 (double a, double b) { gi = a > b; gj = b > a; }
int f3 (double a, double b) { if (a >= b) if (a) return 1; return 2; }
void f4 (double a, double b, double c) { gi = a + b; gj = a + c; }
