/* The two multiply and divide units.  */
int madd (int a, int b, int c, int d) { return a * b + c * d; }
long wide (int a, int b) { return (long) a * b; }
long wmadd (int a, int b, int c, int d) { return (long) a * b + (long) c * d; }
unsigned long uwide (unsigned a, unsigned b) { return (unsigned long) a * b; }
int high (int a, int b) { return ((long) a * b) >> 32; }
int quot (int a, int b) { return a / b; }
unsigned rem (unsigned a, unsigned b) { return a % b; }
int both (int a, int b) { return a / b + a % b; }
int tenth (int a) { return a / 10; }
int two (int a, int b, int c, int d) { return a * b ^ c * d; }
