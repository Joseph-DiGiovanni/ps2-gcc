/* Extensions of parameters and of values that are truncated again.  */
int s (short x) { return x; }
int c (char x) { return x; }
int u (unsigned char x) { return x; }
long w (int x) { return x; }
unsigned long z (unsigned x) { return x; }
long m (int x) { return x * 2L; }
int same (char x, char y) { return x == y; }
void store (char *p, char x) { *p = x; }
int inc (short x) { x += 1; return x; }
int trunc (int x, int y) { int z = (char) x; return (char) (z + y); }
unsigned long low (long x) { return x & 0xffffffffL; }
