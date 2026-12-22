/* FLAGS: -O2 -G0 -mlong-calls */
extern int g (int, int, int, int, int, int); extern int (*fp) (int); extern void v (const char *, ...);
int many (int a) { return g (a, 1, 2, 3, 4, 5) + g (a, a, a, a, a, a); }
int ptr (int a) { return fp (a) + 1; }
void var (double d) { v ("%f %d", d, 3); }
int leaf (int a) { int t[4]; t[a] = a; return t[3 - a]; }
void frame (void) { char b[40000]; v (b); }
int fact (int n) { return n < 2 ? 1 : n * fact (n - 1); }
