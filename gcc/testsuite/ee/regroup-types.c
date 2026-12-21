/* Operands of another type than the operation are not regrouped, and
   constants stay apart until the end.  */
unsigned a (unsigned a, int i) { return a + (1 - i); }
unsigned b (unsigned a, unsigned b, int i, int j) { return a + b + (i + j); }
char *c (char *p, int i) { return p + (31 - i); }
int d (int i, int j, int k, int l) { return (((i + j) + 10) + (k + 200)) + l; }
