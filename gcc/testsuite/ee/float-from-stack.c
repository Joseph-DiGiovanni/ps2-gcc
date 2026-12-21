/* FLAGS: -O2 -ffixed-16 -ffixed-17 -ffixed-18 -ffixed-19 -ffixed-20 -ffixed-21 -ffixed-22 -ffixed-23 -ffixed-30 */
/* Conversions of integers that are on the stack. */
extern int gi;
extern unsigned gu;
extern float gf;
extern double gd;
extern void ev (void);
extern float ef (float);
void f1 (int i) { ev (); i--; gf = i; }
float f2 (int i, int j) { gd = j; j += 16; return j; }
float f3 (double d, int i) { if (d < i) gu = i; i--; return (float) i; }
unsigned f4 (unsigned i, unsigned short j) { gi++; if (j) gf = ef (j); return j; }
float f5 (float a, int i, unsigned char c) { gi = i; if (c == 1) a += 2.5f; ev (); return a * i; }
