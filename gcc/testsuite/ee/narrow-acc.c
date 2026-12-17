/* FLAGS: -O2 -G0 */
/* No multiply-accumulate with a narrower register as the accumulator.  */
struct s { char c; short h; unsigned char u; int i; }; extern struct s gs; extern int gi;
void f1 (char p0, char p1) { do p0 = p0 * p1 + (long) gs.c; while (gi-- > p1); gi = p0; }
void f2 (int p0, int p1) { do p0 = p0 * p1 + gs.i; while (gi-- > p1); gi = p0; }
void f3 (short p0, short p1) { do p0 = p0 * p1 + gs.h; while (gi-- > p1); gi = p0; }
int f4 (int a, int b, char c) { return a * b + c; }
int f5 (int a, int b, char c) { c += a; if (gi) return a * b + c; return 1; }
int f6 (int a, int b, long c) { if (gi) return a * b + (int) c; return 1; }
int f7 (int a, int b, long c) { return a * b + (int) c; }
char f8 (int a, int b, char c) { if (gi) return a * b + c; return 1; }
char f9 (char a, char b, char c) { return a * b + c; }
