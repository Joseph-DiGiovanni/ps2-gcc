/* FLAGS: -O2 -gcoff */
/* COFF debugging information has the nameless fields of a structure.  */
struct s { union { int i; float f; } u; int : 5; int j : 7; int : 0; int k; };
struct s v;
extern int n;
void f (void) { int a[n]; g (a, &v); }
