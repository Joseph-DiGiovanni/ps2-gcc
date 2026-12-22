int aligned __attribute__ ((aligned (32))) = 1;
struct p { char c; int i; } __attribute__ ((packed)) pk;
int get (void) { return pk.i; }
void nr (void) __attribute__ ((noreturn));
void h (int x) { if (x) nr (); aligned = 0; }
static int zero_init = 0, unused_var;
int *z (void) { return &zero_init; }
const int table[] = { 1, 2, 3 };
