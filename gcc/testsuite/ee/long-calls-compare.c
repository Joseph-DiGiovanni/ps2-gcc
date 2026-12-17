/* FLAGS: -O2 -G0 -mlong-calls */
/* With -mlong-calls the address of dpcmp is loaded once for all calls for
   the same comparison, and again for another comparison.  */
extern void h (int);
int f1 (double a, double b) { int s = 0; if (a < b) s = 1; if (a > b) s += 2; return s; }
int f2 (double a, double b, double c) { return (a < b) + (b < c); }
int f3 (double a, double b) { return (a == b) + (a != b); }
double f4 (double a, double b, double c) { return a * b * c; }
int f5 (double a, double b) { if (a == b) h (1); if (a != b) h (6); return 0; }
