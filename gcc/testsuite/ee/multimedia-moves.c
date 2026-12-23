/* FLAGS: -O2 */
/* Moves, constants and conversions of vectors. */
typedef int v16qi __attribute__ ((mode (V16QI)));
typedef int v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef int v2di __attribute__ ((mode (V2DI)));
typedef int ti __attribute__ ((mode (TI)));
extern v4si gw, gwa[];
extern int gi, ga[];
struct s { int i; v4si w; };
v4si f1 (v4si a) { return a; }
v8hi f2 (v4si a) { return (v8hi) a; }
v4si f3 (ti a) { return (v4si) a; }
ti f4 (v2di a) { return (ti) a; }
void f5 (v4si *p, v4si *q) { *p = *q; }
void f6 (v4si a) { gw = a; }
void f7 (v4si a, int i) { gwa[i] = a; }
v4si f8 (struct s *p) { return p->w; }
void f9 (int *p, v4si *q) { v4si t = *q; *p = 1; t = __builtin_mips5900_paddw (t, *q); *q = t; }
v16qi f10 (v16qi a, v16qi b, int i) { return i ? a : b; }
int f11 (v4si a) { v4si t[2]; t[1] = __builtin_mips5900_pabsw (a); return ((int *) t)[5]; }
v4si f12 (v4si a, v4si b, v4si (*f) (v4si)) { a = f (a); return __builtin_mips5900_psubw (a, b); }
