/* FLAGS: -O3 -G0 */
static __inline__ int sq (int x) { return x * x; } extern __inline__ int ex (int x) { return x + 1; } int ex (int x);
int f (int a) { return sq (a) + sq (3) + ex (a); } int (*p) (int) = ex;
int outer (int a) { int inner (int b) { return a + b; } int (*q) (int) = inner; return inner (1) + q (2); }
