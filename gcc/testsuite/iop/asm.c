int irq (void) { int s; __asm__ volatile ("mfc0 %0,$12\n\tnop" : "=r" (s)); return s; }
int madd (int a, int b) { int lo; __asm__ ("mult %1,%2\n\tmflo %0" : "=r" (lo) : "r" (a), "r" (b) : "hi", "lo"); return lo; }
void put (int *p, int v) { __asm__ volatile ("sw %1,%0" : "=m" (*p) : "r" (v) : "memory"); }
register int gp_reg __asm__ ("$28"); int gp (void) { return gp_reg; }
void clob (void) { __asm__ volatile ("" : : : "$16", "$31"); }
