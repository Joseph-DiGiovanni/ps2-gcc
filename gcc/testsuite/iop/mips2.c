/* FLAGS: -O2 -G0 -mips2 */
double add (double a, double b) { return a + b; }
double sub (double a, float b) { return a - b; }
float mul (float a, float b) { return a * b; }
double quo (double a, double b) { return a / b; }
double neg (double a) { return -a; }
float negf (float a) { return -a; }
int cmp (double a, double b) { return (a < b) + (a == b) * 2 + (a >= b) * 4 + (a != b) * 8; }
int cmpf (float a, float b) { return (a < b) + (a == b) * 2 + (a > b) * 4 + (a <= b) * 8; }
int fix (double a) { return (int) a; }
unsigned fixuns (double a) { return (unsigned) a; }
int fixf (float a) { return (int) a; }
double flt (int i) { return i; }
double fltuns (unsigned i) { return i; }
float fltf (int i) { return i; }
double ext (float f) { return f; }
float trunc_ (double d) { return d; }
double konst (void) { return 3.14159265358979; }
int d (int a, int b) { return a / b; }
int m (int a, int b) { return a % b; }
unsigned ud (unsigned a) { return a / 10; }
int d3 (int a) { return a / 3 + a % 3; }
int d8 (int a) { return a / 8 + a % 8; }
int both (int a, int b) { return a / b + a % b; }
int muli (int a) { return a * 100 + a * 7; }
