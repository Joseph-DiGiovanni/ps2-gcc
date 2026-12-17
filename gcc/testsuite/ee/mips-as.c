/* FLAGS: -O2 -G0 -mmips-as */
/* Addresses are split into %hi and %lo with -mmips-as too.  */
extern int a[]; int b; extern void h (int *);
int f1 (void) { return b + a[3]; }
void f2 (int i) { a[i] = b; h (a); }
float f3 (void) { static float s = 1.5f; return s; }
