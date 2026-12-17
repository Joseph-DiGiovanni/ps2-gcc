/* A widening multiply uses the R5900's own pattern, and a sum times a
   factor becomes a multiply-accumulate.  */
/* The product goes to a hard register.  */
extern void g (long, long);
int f1 (int a, int b) { a = (a + 1) * b; g (a, 0); return a; }
void f2 (int *a, int b) { g (b, (long) (a[0] - 1) * a[1]); }
void f3 (int a, int b, int c) { g (a * b + c, 0); }
