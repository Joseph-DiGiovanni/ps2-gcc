/* FLAGS: -O2 -G0 -fpack-struct */
/* A 128-bit value that a pointer may point to unaligned is one bit field.  */
typedef unsigned int u128 __attribute__ ((mode (TI)));
typedef int s128 __attribute__ ((mode (TI)));
struct q { u128 a; int b; u128 c; }; extern struct q gq; extern u128 gu; extern u128 ga[];
extern void h (u128, u128 *);
void a1 (u128 *p, u128 *q) { *p = *q; p[1] = q[3]; }
void a2 (struct q *p, struct q *q) { p->a = q->c; p->c = q->a; *p = *q; }
void a3 (u128 *p) { h (*p, p + 1); h (p[2], 0); gu = *p; *p = gu; ga[3] = *p++; h (*p, p); }
u128 a4 (s128 *p, int i) { return p[i]; }
void a5 (u128 *p) { register u128 x = *p; h (x, p); p[1] = x; p[2] = 0; p[3] = 5; }
void a6 (__complex__ double *p, __complex__ double *q, __complex__ long *r) { *p = *q; r[0] = r[1]; }
void a7 (double *p, double *q) { *p = *q + 1; }
long a8 (long *p) { p[1] = p[2]; return *p; }
void a9 (void) { *(volatile u128 *) 0x10007010 = ((volatile u128 *) ga)[1]; }
