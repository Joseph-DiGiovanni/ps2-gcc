/* FLAGS: -O2 -foptimize-comparisons */
int f1 (int a, int b, int c, int d) { return a == b && (c & 16) == d; }
int f2 (int a, int b, int c, int d) { return a != b || c + d != a; }
int f3 (unsigned a, unsigned b, unsigned c, unsigned d) { return a == 0 && ~c == 0; }
int f4 (int a, int b, int c, int d) { return a == b && c * d == 3; }
int f5 (int a, int b, int *c, int d) { return a == b && *c == d; }
int f6 (int a, int b, int c, int d) { return a != b || (c << 2) != d; }

/* Tests of signs become one, too.  */
int negative (int a, int b) { return a < 0 || b < 0; }
int both_negative (long a, long b) { return a < 0 && b < 0; }
int positive (short a, short b) { return a >= 0 && b >= 0; }
int negative_bits (int a, int b, int c) { if (a < 0 || (b & c) < 0) return 4; return 7; }

/* Narrow operands can differ in signedness.  */
int chars (unsigned char a, signed char b) { return a == 0 && b == 0; }
int other_chars (signed char a, unsigned char b) { return a != 3 || b != 7; }
int shorts_and_bits (short a, short b, unsigned short c)
{ return a == b && (c & 3) == 0; }
