/* FLAGS: -O2 */
/* The comma before an empty rest argument stays. */
#define P(f, a...) p (f, ## a)
#define Q(f, ...) p (f, ## __VA_ARGS__)
void p (int, ...); void f () { P (1, 2); Q (1, 2, 3); }
const char *s = "x";
#define S(x...) #x
#define R(f, a...) S (f , ## a)
const char *t = R (1), *u = R (1,), *v = R (1, 2, 3);
