/* FLAGS: -O2 */
/* Conversions between integers are valid. */
typedef int a128 __attribute__ ((mode (TI))); typedef unsigned u128 __attribute__ ((mode (TI)));
a128 a; u128 u; int i; long l; char c; unsigned short s; enum e { x } v;
void g () { a = i; a = l; a = c; a = s; a = v; i = a; l = a; c = a; u = a; }
