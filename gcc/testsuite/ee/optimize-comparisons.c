/* FLAGS: -O2 -foptimize-comparisons */
/* Several tests for equality become one.  */
int both (int a, int b, int c, int d) { return a == b && c == d; }
int either (int a, int b, int c, int d) { return a != b || c != d; }
int three (int a, int b, int c) { if (a == 1 && b == 2 && c == 3) return 7; return 8; }
int mixed (int a, int b, int c, int d) { return a == b || c == d; }
int widths (int a, int b, long c, long d) { return a == b && c == d; }
int bit (int a, int b) { return a == 0 && (b & 16) == 0; }
int sum (int a, int b, int c, int d) { return a != b || c + d != 9; }
int load (int a, int *p) { return a == 0 && *p == 0; }
int shorts (unsigned short a, unsigned short b, unsigned short c,
	    unsigned short d) { return a == b && c == d; }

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
