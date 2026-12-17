/* FLAGS: -O2 -G0 -flive-range */
/* The address of a function that dies at its call counts as live across
   that call when the ranges are chosen.  */
extern int a[], b[]; extern void h (int);
typedef void F (int);
int f1 (F **t, int n, int x, int y) { F *p = *t; int s = 0; h (n); do { s += b[n] * x + y; p (s); p = t[n]; } while (n--); h (s); return s + n + x + y; }
int f2 (int (*p) (int), int n) { int s = 0; h (n); do { s += b[n]; p = (int (*) (int)) p (s); } while (a[--n]); h (1); return s + (int) p; }
int f3 (F *p, F *q, int n) { while (n--) { if (a[n]) { p (n); p = q; } } }
int f4 (F **t, int n) { F *p = *t; int i, s = 0; for (i = 0; i < n; i++) { s += b[i]; p (s); p = t[i]; } return s + n; }
