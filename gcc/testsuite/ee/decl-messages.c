/* FLAGS: -O2 -G0 -pedantic -Winline */
/* The wording of the messages on prototypes that do not match, on
   structures without members and on inline functions with the addresses
   of labels.  */
struct a { };
union b { };
struct c { int : 3; };
void f1 ();
void f1 (int a, ...);
void f2 ();
void f2 (char c);
int g1 (a) int a; { return a; }
int g1 (void);
int g2 (a) int a; { return a; }
int g2 (double);
extern void *sink;
inline int h1 (int n) { static void *t[] = { &&a }; sink = t; a: return n; }
inline int h2 (int n) { static void *t[] = { &&a }; goto *t[n]; a: return n; }
int h3 (void) { return h1 (0) + h2 (0); }
