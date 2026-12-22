/* __builtin_getunaligned may load over its address register, and a store
   of a value in memory in a loop loads it before the loop.
   ARGS: -quiet -O2 -G0  */
extern int gi, g (int);
extern char *gq;
struct s { int a; char *p; };
int f1 (char *p) { return g (__builtin_getunaligned (p)) + 1; }
int f2 (char *p, int i) { return __builtin_getunaligned (p + i) / __builtin_getunaligned (p); }
int f3 (char *p, char *q) { return __builtin_getunaligned (p) * 3 + __builtin_getunaligned (q); }
void f4 (int i) { while (i--) __builtin_setunaligned (gq, gi); }
int f5 (struct s *s, int j, int i) { int k = __builtin_getunaligned (s->p + j); while (i--) __builtin_setunaligned (s->p, s->a); return k; }
