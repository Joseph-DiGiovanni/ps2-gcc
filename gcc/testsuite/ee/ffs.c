/* The loop of ffs is padded as other short loops are.  */
int f1 (int a) { return __builtin_ffs (a); }
int f2 (int a) { return __builtin_ffs (a) + a; }
