/* FLAGS: -O2 -G0 -mips16 */
/* Divisions, loops and calls in MIPS16 code.  */
extern int g (int, int); extern long gl;
int d1 (int a, int b) { return a / b; }
unsigned d2 (unsigned a, unsigned b) { return a / b + a % b; }
int d3 (int a) { return a / 3 + a % 10 + a / 0; }
long d4 (long a, long b) { return a / b + a % b; }
int d5 (int *p, int n) { int s = 0, i; for (i = 0; i < n; i++) s += p[i] / (i + 1); return g (s, s % n); }
extern int g1 (int);
int l1 (int n) { int i, s = 0; for (i = 0; i < n; i++) s += g1 (i); return s; }
int l2 (int n) { if (n) g1 (1); else g1 (2); while (g1 (n)) { if (g1 (3)) break; n++; } return n; }
int l3 (int n) { switch (n) { case 0: return 4; case 1: return g(3); case 2: return 9; case 3: return 11; case 4: return g1 (8); case 5: return 2; } return 0; }
