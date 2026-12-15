/* The zero register in 128-bit constants has its name with -mrnames;
   the copy of a register has $0.
   ARGS: -quiet -O2 -G0 -mrnames  */
typedef int TI __attribute__ ((mode (TI)));
TI f0 (int a, TI b) { return b; }
TI f1 (void) { return 0; }
TI f2 (void) { return 5; }
TI f3 (void) { return 0x12340000; }
TI f4 (void) { return 0x12345678; }
TI f5 (void) { return -1; }
TI f6 (void) { return 0x123456789abcdefL; }
