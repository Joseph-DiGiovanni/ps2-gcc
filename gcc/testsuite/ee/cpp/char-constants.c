/* Character constants in #if.  */
#if '\377' < 0
int negative;
#else
int positive;
#endif
#if 'ab' == 24930
int two;
#endif
#if L'a' == 97 && L'\x1234' == 0x34
int wide;
#endif
#if 0x7fffffff + 1 > 0
int wider_than_32_bits;
#endif
