/* The names of the variables in the comments.  */
/* FLAGS: -O2 -fverbose-asm */
int a (short x) { short y = x + 1; return y * 3; }
int b (signed char x) { signed char y = x + 1; return y * 3; }
long c (short x, int y) { short z = x + y; return z; }
