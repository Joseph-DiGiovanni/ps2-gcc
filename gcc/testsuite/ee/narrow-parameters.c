/* Extensions of narrow parameters stay in the insns that use them.  */
extern int g (int);
int f (short a, char b, unsigned char c)
{
  g (a);
  return a + b * c;
}
int h (short a, short b) { return a < b ? g (a) : a; }
void s (long *p, int a, short b) { p[0] = a; p[1] = b; }
