/* Sums and products whose operands are converted or folded again when
   their tree is balanced.  */
int f1 (int a, int b, int p, int x, int y, int r) { return (a < b) * (p + x + y) + r; }
int f2 (int a, unsigned b, int c, unsigned d, int e) { return a + b + c + d + e; }
int f3 (int a, int b, int c, int d) { return (a + 1) + (b + 2) + (c - 3) + d; }
unsigned f4 (int a, short b, unsigned c, char d) { return a + b + c + d + (a > b); }
int f5 (int a, int b, int c, int d) { return ((a == b) + c) + ((c != d) + a) + (b > d); }
long f6 (long a, int b, long c, unsigned d) { return a + b + c + d + a; }
int f7 (int a, int b, int c, int d) { return a * b * (c < d) * 4 * d; }
int f8 (int a, int b, int c, int d) { return (a & b) & (c & 255) & (d ^ a); }
