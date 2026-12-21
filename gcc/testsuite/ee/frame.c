/* FLAGS: -O0 */
/* The frame without optimization.  */
int g (int *);
int f (int n) { int x[4]; int y = n * 2; g (x); return x[n] + y; }
void *alloca_frame (int n) { g (__builtin_alloca (n)); return __builtin_frame_address (0); }
float saved (float a) { float b = a * 2; g (0); return b; }
