/* FLAGS: -O2 -G0 */
/* As wide-literals.c.  */
unsigned long long a[] = { 0x8000000000000000ll, 18446744073709551615 };
int sizes[] = { sizeof (0x8000000000000000ll), sizeof (0x8000000000000000), sizeof (1ll) };
