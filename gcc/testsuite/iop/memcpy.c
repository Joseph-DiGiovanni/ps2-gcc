/* FLAGS: -O2 -G0 -mmemcpy */
struct s { int a[20]; char c; }; struct small { char a, b, c; }; struct four { int a, b, c, d; };
void big (struct s *p, struct s *q) { *p = *q; }
void little (struct small *p, struct small *q) { *p = *q; }
struct four ret (struct four *p) { return *p; }
int take (struct four x, struct small y) { return x.c + y.b; }
void bytes (char *p) { __builtin_memcpy (p, "0123456789", 11); }
