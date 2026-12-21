/* Sums of doubleword products of signed and of unsigned words and of words
   in memory.  */
extern int gi, gj, *p;
extern unsigned *up;

long f1 (unsigned x, unsigned y, int z) { return (long) x * x + (long) y * y + z; }
long f2 (int x, unsigned y, int z) { return (long) x * x + (long) y * y + z; }
long f3 (int a, unsigned b, unsigned c) { return (unsigned long) c * b + (long) gi * a; }
long f4 (int a, int b) { return (long) a * b + (long) p[1] * p[2]; }
long f5 (int a, int b) { return (long) a * b + (long) gi * gj; }
long f6 (unsigned a, unsigned b) { return (unsigned long) a * b + (unsigned long) *up * b; }
