/* FLAGS: -O2 -G0 -foptimize-comparisons */
/* -foptimize-comparisons: a == b && c == d and a != b || c != d become
   one test of (a ^ b) | (c ^ d), and two tests of a sign become one, if
   the second comparison is cheap and as wide as the first.  */
int ga;
struct S { int x, y; } gs;
extern int h (int);
int f1 (int a, int b, int c, int d) { return a == b && c == d; }
int f2 (int a, int b, int c, int d) { return a != b || c != d; }
int f3 (int a, int b, int c, int d) { return a == b || c == d; }
int f4 (int a, int b) { return a == 0 && b == 0; }
int f5 (int a, int b) { return a == 5 && b == 0; }
void f6 (int a, int b, int c) { if (a == b + 1 && c == (a & 7)) h (1); }
int f7 (int a, int b) { return a < 0 || b < 0; }
int f8 (int a, int b) { return a < 0 && b < 0; }
int f9 (int a, int b) { return a >= 0 && b >= 0; }
int g1 (int a, int b) { return a >= 0 || b >= 0; }
int g2 (int a, int b) { return a < 0 && b >= 0; }
int g3 (short a, short b, unsigned short c, short d) { return a == b && c == d; }
int g4 (long a, long b, int c, int d) { return a == b && c == d; }
int g5 (long a, int b, int c, long d) { return a == b && c == d; }
int g6 (int a, int b, int *p) { return a == b && *p == 3; }
int g7 (int a, int b, int c, int d) { return a == b && c == a * d; }
int g8 (int a, int b, int c, int d, int e, int f) { return a == b && c == d && e == f; }
int g9 (struct S *p, int a) { return p->x == a && gs.x == 2; }
int h1 (int a, int b, int c, int d) { return a == b & c == d; }
int h2 (float a, float b, int c, int d) { return a == b && c == d; }
int h3 (int a, unsigned b, int c, int d) { return a == b && c == d; }
int h4 (char *a, char *b, int c, int d) { return a == b && c == d; }
int h5 (int a, int b) { return a < 0 || h (b) < 0; }
