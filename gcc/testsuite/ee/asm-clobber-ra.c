/* The return address is saved as a doubleword also if an asm clobbers
   it.  */
int f1 (int a) { asm ("x %0" : "+r" (a) : : "$31"); return a; }
int f2 (int a) { asm ("x %0" : "+r" (a) : : "$31", "$16", "$17"); return a; }
