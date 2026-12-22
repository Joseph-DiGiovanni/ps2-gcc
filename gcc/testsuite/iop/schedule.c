/* FLAGS: -O2 -G0 -fno-schedule-insns -fno-schedule-insns2 -fno-delayed-branch */
double add (double a, double b) { return a + b; }
double sub (double a, float b) { return a - b; }
float mul (float a, float b) { return a * b; }
double quo (double a, double b) { return a / b; }
double neg (double a) { return -a; }
float negf (float a) { return -a; }
int cmp (double a, double b) { return (a < b) + (a == b) * 2 + (a >= b) * 4 + (a != b) * 8; }
int cmpf (float a, float b) { return (a < b) + (a == b) * 2 + (a > b) * 4 + (a <= b) * 8; }
int fix (double a) { return (int) a; }
unsigned fixuns (double a) { return (unsigned) a; }
int fixf (float a) { return (int) a; }
double flt (int i) { return i; }
double fltuns (unsigned i) { return i; }
float fltf (int i) { return i; }
double ext (float f) { return f; }
float trunc_ (double d) { return d; }
double konst (void) { return 3.14159265358979; }
int sum (int *p, int n) { int s = 0, i; for (i = 0; i < n; i++) s += p[i]; return s; }
void fill (short *p, int n, int v) { while (n--) *p++ = v; }
int nested (int a[10][10]) { int i, j, s = 0; for (i = 0; i < 10; i++) for (j = i; j < 10; j++) s += a[j][i]; return s; }
int scan (const char *s) { int n = 0; do if (*s == 'x') n++; while (*s++); return n; }
