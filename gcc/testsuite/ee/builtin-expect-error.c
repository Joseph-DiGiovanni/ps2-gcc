/* The second argument of __builtin_expect is a constant.  */
int f (int a, int b) { return __builtin_expect (a, b); }
