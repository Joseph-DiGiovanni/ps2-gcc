extern int e[], g (void);
void f1 (void) { while (e[0] + e[1] + e[2] + e[3] + e[4] + e[5] + e[6]) g (); }
void f2 (void) { while (e[0] + e[1] + e[2] + e[3] + e[4] + e[5] + e[6] + e[7]) g (); }
void f3 (void) { while (e[0] && e[1] && e[2] && e[3] && e[4] && e[5]) g (); }
