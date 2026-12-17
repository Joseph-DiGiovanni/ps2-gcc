/* FLAGS: -O2 -G0 -membedded-pic */
/* The number in the label of an address is that of the insn, counting the
   notes.  The deleted note at the start of a function does not stay in
   front of the label for the tail recursion.  */
extern int g (int);

void f1 (int n, int a) { g (a); f1 (n - 1, a + n); }
int f2 (int n) { return n ? g (n) : 3; }
void f3 (int n, int a) { if (n) return; f3 (n - 1, a + n); g (a); }
int (*f4 (int n)) (int) { return n ? f2 : g; }
int f5 (int n, int a) { if (n == 0) return a; return f5 (n - 1, a + n); }
