#if 1 << 32
int shifted;
#endif
#if 4294967296
int large;
#endif
#if 0x7fffffff + 1 < 0
int wrapped;
#endif
#if 0xffffffff == -1
int minus_one;
#endif
#if -1 > 0u
int unsigned_;
#endif
#if 'ab' == 24930 && '\377' < 0
int chars;
#endif
int end;
