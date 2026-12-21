/* FLAGS: -O2 -mlong-calls -mrnames */
extern int g (int, int);
int f1 (int a) { return g (a, 0); }
void f2 (char *p) { __builtin_memset (p, 0, 160); }
int f3 (int a, int b) { return -a / b; }
int f4 (int a) { return ~a; }
int f5 (int a) { return a < 0 ? -a : a; }
