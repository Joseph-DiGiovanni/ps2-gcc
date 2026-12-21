/* Single precision in hardware, double precision in software.  */
float dot (float *a, float *b)
{
  return a[0] * b[0] + a[1] * b[1] + a[2] * b[2] + a[3] * b[3];
}
int less (float a, float b) { return a < b; }
int toint (float a) { return a; }
unsigned touns (float a) { return a; }
float tofloat (int a) { return a; }
float ftenth (void) { return 0.1f; }
float max (float a, float b) { return a > b ? a : b; }
float quot (float a, float b) { return a / b; }
double dadd (double a, double b) { return a + b; }
void zero (float *p, float x) { p[0] = 0; p[1] = x; p[2] = 0; }
