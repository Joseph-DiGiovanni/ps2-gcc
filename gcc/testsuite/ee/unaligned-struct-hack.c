/* FLAGS: -O2 -funaligned-struct-hack */
/* Bit-fields are accessed in the narrowest mode that holds them.  Other
   accesses and comparisons stay the same.  */
struct s { int a : 5; int b : 7; int c : 20; unsigned char d; unsigned e : 3; };

int get (struct s *p) { return p->b; }
void set (struct s *p, int v) { p->b = v; }
int get_wide (struct s *p) { return p->c; }
int test (struct s *p) { return p->e == 2 ? 5 : 9; }
int test_byte (struct s *p) { return p->d == 200; }
int test_mask (unsigned char *p) { if (*p & 16) return 3; return 4; }
