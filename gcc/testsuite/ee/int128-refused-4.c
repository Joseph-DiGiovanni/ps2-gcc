/* FLAGS: -O2 */
/* Refused: there is no 128-bit arithmetic. */
typedef int a128 __attribute__ ((mode (TI)));
a128 a, b; float f; int i, *p;
void g () { a = (a128) p; }
