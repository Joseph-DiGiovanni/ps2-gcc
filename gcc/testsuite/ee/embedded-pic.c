/* FLAGS: -O2 -membedded-pic */
/* With -membedded-pic the address of data that the file defines is
   relative to the function, several insns, and does not go in a delay
   slot.  */
static int s1; int g1; extern int e1; static float sf; const int c1 = 3;
extern void h (int), k (void); extern int m (int);
void f1 (int a) { s1 = a + 1; h (a); }
void f2 (int a) { g1 = a + 1; h (a); }
void f3 (int a) { e1 = a + 1; h (a); }
float f4 (float x, int a) { if (a) return x; k (); return sf; }
int f5 (int a) { if (m (a)) return s1; return m (2) + s1; }
int f6 (int a) { while (m (s1)) s1 = g1; return c1; }
