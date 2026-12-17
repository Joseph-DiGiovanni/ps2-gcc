/* FLAGS: -O2 -G0 -funroll-all-loops */
/* The iterations of a loop with two jumps to its top are counted.  */
extern int g (int), h (int);

void f1 (int n) { int i = 0; do { i++; if (g (i)) continue; h (i); } while (i < 10); }
void f2 (int n) { int i = 0; top: i++; if (g (i)) goto top; if (i < n) goto top; }
