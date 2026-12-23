/* FLAGS: -O2 */
/* Only volatile may qualify an asm with operands. */
void f (int x) { asm const ("#%0" : : "r" (x)); asm volatile ("#%0" : : "r" (x)); }
