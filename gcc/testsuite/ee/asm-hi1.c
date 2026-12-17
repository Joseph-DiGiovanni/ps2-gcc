/* The operand letter H of asm templates.  */
int f1 (int a) { asm volatile ("x %0 [%H0]" : : "r" (a)); return a; }
void f2 (void) { register int lo1 asm ("lo1"); asm volatile ("x [%H0]" : : "X" (lo1)); }
void f3 (void) { asm volatile ("x [%H0]" : : "F" (0.5)); }
