long labs (long);
long f1 (int x) { return labs (x); }
int f2 (int x) { return labs (x); }
long f3 (int x) { return (long) x < 0 ? -(long) x : (long) x; }
