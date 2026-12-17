/* FLAGS: -O1 -G0 */
/* A multiply-add stays where the product and the sum were computed; it does
   not take the place of a conversion after it.  */
struct n { struct n *next, *prev; short s; char pad[74]; unsigned a : 3, b : 7; };
extern struct n gn, gna[];
extern unsigned char gb[];

void f1 (int i) { unsigned short c = 0; gna[gna[i].s].s = c++ + gn.b; }
void f2 (struct n *p, int i, int j) { p[i].s = gb[j]; }
void f3 (int i, int k) { gna[gna[i].s].s = (unsigned char) (gn.s >> k); }
