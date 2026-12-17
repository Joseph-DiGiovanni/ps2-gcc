/* FLAGS: -O2 -G0 -funaligned-pointers */
/* A 128-bit integer that may be unaligned moves doubleword by
   doubleword; reloading the upper one takes a single register next to
   the reload register of the whole.  */
typedef int T __attribute__ ((mode (TI)));
struct M { char c; T a __attribute__ ((packed)); };
extern T gt;
void f1 (T *a, T *b) { *a = *b; }
T f2 (T *a) { return *a; }
void f3 (T *a, T b) { *a = b; }
void f4 (T *a, T *b) { a[1] = b[3]; }
void f5 (struct M *a, struct M *b) { a->a = b->a; }
T f6 (struct M *b) { return b->a; }
void f7 (T *a) { *a = 0; }
void f8 (T *a) { *a = gt; }
void f9 (T *a) { gt = *a; }
