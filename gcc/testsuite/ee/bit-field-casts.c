/* A cast of a bit-field to its declared type gives a value of that type, and
   a promoted bit-field can be fetched in a narrower mode.  */
struct f
{
  unsigned a : 12;
  int d : 9;
  unsigned c : 9;
  unsigned long e : 20;
  long s : 20;
};
extern struct f *p;
extern long l;
extern int i;
extern short h;
extern signed char b;

void f1 (void) { l = (unsigned long) p->e << 40; }
void f2 (void) { l = (long) p->s << 40; }
void f3 (void) { i = (unsigned) p->a << 25 >> 25; }
void f4 (int x) { i = (unsigned) p->a > x; }
void f5 (int x) { i = (unsigned long) p->e - 1 > x; }
void f6 (int x) { i = (unsigned) p->a - x < 0; }
void f7 (void) { p->a |= (unsigned) p->a; p->e ^= (unsigned long) p->e; }
void f8 (int x) { h = x ? p->d : 3; }
signed char f9 (void) { return 0 ^ p->d; }
signed char f10 (int x) { return x >= x ? p->d : i; }
void f11 (void) { b = -p->d; }
