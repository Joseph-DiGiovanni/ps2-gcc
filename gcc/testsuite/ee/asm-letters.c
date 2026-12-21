/* The operand letters and the punctuation of asm templates.  */
int f1 (int a) { asm volatile ("x %0 [%H0] %A0" : : "r" (a)); return a; }
void f2 (void) { register int hi1 asm ("hi1"); asm volatile ("x [%H0]" : : "X" (hi1)); }
void f3 (void) { asm volatile ("x %^%("); asm volatile ("x %#%)"); }
void f4 (int a, int b) { asm volatile ("x%A0 %0, y%A1 %1" : : "r" (a), "r" (b)); }
