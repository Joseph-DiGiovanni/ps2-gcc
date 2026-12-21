/* FLAGS: -O1 -mint64 */
extern struct { unsigned a : 12; int d : 9; unsigned long e : 20; } s;
extern short gs;

signed char f1 (void) { signed char c = -s.d; return c; }
void f2 (void) { gs = ~s.d; }
