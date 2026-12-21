/* Position independent code.  */
/* FLAGS: -O2 -fPIC */
extern int x, a[];
extern int g (int), h (char *);
static int s;
int f1 (void) { return x; }
int f2 (int i) { return g (a[i]) + a[3]; }
int f3 (void) { return s++; }
int f4 (int i)
{
  switch (i)
    {
    case 1: return g (1);
    case 2: return g (5);
    case 3: return g (7);
    case 4: return 9;
    case 5: return g (3);
    case 6: return 12;
    }
  return 0;
}
int (*f5 (void)) (int) { return g; }
float f6 (float y) { return y * 0.45f + 3.7f; }
int f7 (int *p) { while (*p) h ("x"); return p[1]; }
