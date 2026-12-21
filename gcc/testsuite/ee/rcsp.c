/* FLAGS: -O2 -frcsp */
extern int g (int);
int f (int *p, int n) { int i, s = 0; for (i = 0; i < n; i++) { if (p[i] > 3) s += g (p[i]); else s += p[i + 1] * 3; } return s; }
int h (int a, int b) { if (a) return g (b) + a; return a * b + g (a); }
