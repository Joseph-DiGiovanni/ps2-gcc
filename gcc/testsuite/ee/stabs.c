/* FLAGS: -O0 -g */
/* The stabs of the integer types with the GNU assembler: there is no
   `#@stabs', and the bounds of the ranges have 24 octal
   digits.  */
typedef int ti __attribute__ ((mode (TI)));
typedef unsigned int uti __attribute__ ((mode (TI)));
ti x;
uti y;
long z;
unsigned long long w;
int f (int p) { return p + (int) z; }
