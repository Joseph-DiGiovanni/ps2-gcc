/* FLAGS: -O2 -G0 -pedantic */
/* Character constants in #if: not sign-extended, a wide one as mbtowc
   converts it.  */
#if '\377' == 255
int narrow;
#endif
#if L'a' == 'a' && L'\x1234' == 0x34
int wide;
#endif
#if L'\377' == 255
int wide_byte;
#endif
#if '\377\377\377\377' == -1
int four;
#endif
