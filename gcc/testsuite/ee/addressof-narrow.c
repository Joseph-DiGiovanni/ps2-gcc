/* FLAGS: -O1 -G0 */
/* An argument read in a narrower mode, whose address is taken but not
   used, goes to a register.  */
int g ();

void f1 (int n) { g ((char) n); g (*&n); }
void f2 (int n) { g ((short) n); g (*&n, n); }
int f3 (int n, int *p) { *p = (unsigned char) n; return *&n + *p; }
void f4 (unsigned n) { char c = *(char *) &n; g (c, n); }
