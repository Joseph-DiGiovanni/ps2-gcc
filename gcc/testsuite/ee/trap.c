/* FLAGS: -O2 -mno-check-zero-division */
/* Traps.  */
void f (int a) { if (a) __builtin_trap (); }
int g (int a, int b) { return a / b; }
