/* __builtin_expect is its first argument.  */
int f1 (int a) { if (__builtin_expect (a == 0, 1)) return g (a); return 2; }
int f2 (int a, int b) { return __builtin_expect (a, 0) + b; }
int f3 (int *p) { while (__builtin_expect (*p++ != 0, 1)) h (p); return *p; }
