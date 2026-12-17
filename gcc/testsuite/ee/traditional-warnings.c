/* FLAGS: -O2 -G0 -Wtraditional */
/* -Wtraditional says nothing of a non-static declaration after a static
   one.  */
static int f1 (int);
int f1 (int a) { return a; }
static int f2 ();
extern int f2 ();
static int f2 (a) int a; { return a; }
extern int f3 (int);
static int f3 (int a) { return a; }
int g (void) { return f1 (1) + f2 (2) + f3 (3); }
