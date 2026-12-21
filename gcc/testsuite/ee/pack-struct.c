/* FLAGS: -O2 -fpack-struct */
struct s { char c; int a; __complex__ float z; };
extern int x[], y[]; int f1 (int *p) { int a = *p; x[0] = 3; return a + *p; }
__complex__ float f2 (__complex__ float *p) { return *p; }
__complex__ short f3 (__complex__ short *p) { return *p; }
int f4 (struct s *p) { return p->a; }
float f5 (float *p) { return *p; }
