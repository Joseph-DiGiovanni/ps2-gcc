// _asm is a keyword in C++ too.
int f1 (int a) { int b; _asm volatile ("move\t%0,%1" : "=r" (b) : "r" (a)); return b; }
void f2 (void) { _asm ("nop"); }
int f3 (void) _asm ("f3_name");
int f4 (void) { return f3 (); }
int _asm;
