/* FLAGS: -O3 -G0 -g */
/* The block notes of calls that are not expanded stay.  */
extern int h ();
static int f (int a) { int x = a; { int y = x; return y; } }

void g1 (char *p) { h ("a", f (1), f (2), 3, 4, 5, 6, 7, 8, 9); }
int g2 (int a) { return 1; h (f (a)); }
int g3 (int a) { if (a) return 1; else return 2; h (f (a)); }
