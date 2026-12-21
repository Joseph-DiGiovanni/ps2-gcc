/* FLAGS: -O2 -ffast-math */
/* Square roots, minima and sums that can be regrouped.  */
extern float sqrtf (float);
float s (float a) { return __builtin_sqrtf (a); }
float r (float a) { return 1 / __builtin_sqrtf (a); }
float m (float a, float b) { return a < b ? a : b; }
float sum (float a, float b, float c, float d) { return a + b + c + d; }
