/* ARGS: -quiet -O2 -G0 -membedded-pic */
/* The address of data that the file defines is relative to the function,
   several insns, and does not go in a delay slot; a register plus any
   constant is the address of a 128-bit value.  */
typedef int ti __attribute__ ((mode (TI)));

static int s1;
int g1;
static float sf;
extern void h (int), k (void);
extern int m (int);

void f1 (int a) { s1 = a + 1; h (a); }
void f2 (int a) { g1 = a + 1; h (a); }
float f4 (float x, int a) { if (a) return x; k (); return sf; }
int f5 (int a) { if (m (a)) return s1; return m (2) + s1; }
int f6 (int a) { while (m (s1)) s1 = g1; return 3; }

ti f7 (ti *p) { return p[5000]; }
void f8 (char *p, ti x) { *(ti *) (p + 0x12340) = x; }
