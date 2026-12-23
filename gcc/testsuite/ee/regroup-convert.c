/* Sums whose operands are converted when they are regrouped.  */
int f1 (int a, int b, int p, int x, int y, int r) { return (a < b) * (p + x + y) + r; }
int f2 (int a, unsigned b, int c, unsigned d, int e) { return a + b + c + d + e; }
unsigned f3 (int a, short b, unsigned c, char d) { return a + b + c + d + (a > b); }
int f4 (int a, int b, int c, int d) { return ((a == b) + c) + ((c != d) + a) + (b > d); }
int f6 (int a, int b, int c, unsigned d) { return a + (((c + d) + a) + (b + (d >= d))); }
int f7 (short a, unsigned c) { return a + ((c + a) + (a ? c : 1)) + c; }
long f5 (long a, int b, long c, unsigned d) { return a + b + c + d + a; }
