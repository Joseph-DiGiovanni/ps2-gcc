/* FLAGS: -O2 -G0 -fshort-enums */
/* A comparison of a short enumeration with a constant above its last
   enumerator is decided at compile time; one within is not, nor is that
   of an integer of the same size.  */
enum e { A, B, C = 9 };
struct s { enum e x; };
int lt9 (enum e x) { return x < 9; }
int lt10 (enum e x) { return x < 10; }
int eq9 (enum e x) { return x == 9; }
int ne40 (enum e x) { return x != 40; }
int eq149 (struct s *p) { return p->x == 149; }
int gt9 (enum e x) { return x > 9; }
int le16 (enum e x) { return (int) x <= 16; }
int cl10 (unsigned char x) { return x < 10; }
