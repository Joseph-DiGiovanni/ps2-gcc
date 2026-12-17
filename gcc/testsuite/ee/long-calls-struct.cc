// FLAGS: -O2 -G0 -fno-exceptions -mlong-calls
// With -mlong-calls there are no sibling calls: a structure that is passed
// by reference to its copy goes to the last call of a function without
// another copy.  A recursive call is still a jump.
struct matrix { int a[16]; };
extern void init (matrix *);
extern int det (matrix), trace (int);

int f1 () { matrix r; init (&r); int e = det (r); return e; }
int f2 (matrix m, int n) { if (n) return f2 (m, n - 1); return m.a[1]; }
int f3 (int n) { matrix r; init (&r); if (n) return f3 (det (r)); return 1; }
int f4 (matrix m) { matrix c = m; return trace (det (c)); }
