/* FLAGS: -O1 -G0 */
/* A variable that is set once, but not on every way to its use, does not
   have the value of that insn there.  */
extern int gi;
extern short gs[];

int f1 (int a) { int q; if (a == 0) q = 0; return q / 3 > 1 ? 5 : gi; }
int f2 (int a) { int q; if (a == 0) q = 7; return (q & 7) + gi; }
int f3 (int a, int b) { int q; if (a) { q = b < a; gi = q; } return (q & 1) | b; }
void f4 (int a) { int q; if (a > 3) q = 1; gs[a] = q << 1; }
