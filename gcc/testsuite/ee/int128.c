/* 128-bit integers in one register.  */
typedef unsigned int u128 __attribute__ ((mode (TI)));
typedef int s128 __attribute__ ((mode (TI)));
u128 load (u128 *p) { return *p; }
void copy (u128 *p, u128 *q) { *p = *q; }
s128 fromint (int x) { return x; }
long tolong (s128 x) { return x; }
u128 g (u128);
u128 keep (u128 a, u128 b) { g (a); return b; }
