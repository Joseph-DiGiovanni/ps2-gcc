/* -mmad and -m3900 do not change the R5900's multiplications.
   ARGS: -quiet -O2 -G0 -mmad  */
int f1 (unsigned short a) { a = a * a; return a; }
int f2 (int a, int b, int c) { return a * b + c; }
unsigned char f3 (int a, int b) { return a * b; }
long f4 (int a, int b, long c) { return (long) a * b + c; }
