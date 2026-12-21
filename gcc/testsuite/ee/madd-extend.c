/* Sums of products of sign or zero extended operands.  */
long f1 (int a, int b, int c, int d) { return (long) a * b + (long) c * d; }
long f2 (int *p, int *q) { return (long) p[0] * q[0] + (long) p[1] * q[1] + (long) p[2] * q[2]; }
long f3 (unsigned a, unsigned b, long c) { return (unsigned long) a * b + c; }
long f4 (int a, long c) { return (long) a * 88 + c; }
long f5 (int a, int b, int *p) { return (long) a * b + (long) p[0] * a + (long) 15 * p[1]; }
