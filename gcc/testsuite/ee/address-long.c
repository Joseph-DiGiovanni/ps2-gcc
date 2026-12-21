/* The address of an object as a doubleword is made in two insns.  */
extern char b[];
extern int w[];
extern long l;
extern void ex (long, unsigned long, int);

void f1 (char *p) { l = ((long) p - (long) b) >> 4; }
long f2 (void) { return (long) b; }
void f3 (void) { ex ((long) b, (unsigned long) b, (int) b); }
long f4 (int i) { return (long) &w[i]; }
long f5 (int n) { long t = 0; while (n--) t += (long) b + n; return t; }
int f6 (long x) { return (long) b < x; }
