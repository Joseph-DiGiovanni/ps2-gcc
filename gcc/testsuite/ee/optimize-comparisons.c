/* FLAGS: -O2 -foptimize-comparisons */
/* Tests for equality are combined without branches.  */
int and (int a, int b) { return a == 12 && b == 3; }
int or (int a, int b) { return a != 12 || b != 3; }
int three (int a, int b, int c) { return a == 12 && b == 3 && c == 4; }
int regs (int a, int b, int c, int d) { return a == c && b == d; }
int longs (long a, long b) { return a == 12 && b == 3; }
int mixed (long a, int b) { return a == 12 && b == 3; }
int less (int a, int b) { return a < 12 && b == 3; }
