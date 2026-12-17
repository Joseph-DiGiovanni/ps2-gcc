/* FLAGS: -O2 -G0 -Wtraditional */
/* Integer constants that do not fit in long long are 128 bits wide.  */
typedef int quad __attribute__ ((mode (TI)));
typedef unsigned int uquad __attribute__ ((mode (TI)));
unsigned long long a[] =
{
  0x7fffffffffffffffll,
  0x8000000000000000ll,
  0x8000000000000000ull,
  18446744073709551615,
  18446744073709551616,
  0x123456789abcdef0123456789,
  0x1ffffffffffffffffffffffffffffffffff
};
int sizes[] = { sizeof (0x8000000000000000ll), sizeof (18446744073709551616),
		sizeof (0x10000000000000000ull), sizeof (1ll) };
quad t = 0x123456789abcdef0123456789;
uquad u = 0xffffffffffffffffffffffffffffffff;
