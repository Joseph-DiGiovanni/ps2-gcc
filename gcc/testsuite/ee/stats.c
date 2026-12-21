/* FLAGS: -O2 -mstats */
struct a { char c[19]; } ga, gb;

void f1 (struct a *p, struct a *q) { *p = *q; }
int f2 (int a) { return a < 0 ? -a : a; }
int f3 (int a) { return __builtin_ffs (a) + g (a); }
void f4 (void) { ga = gb; }
int f5 (int a) { asm ("x %0" : "+r" (a) : : "$31"); return a; }
