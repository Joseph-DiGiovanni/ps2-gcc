#define PACKED __attribute__ ((packed))
struct f { char c; __complex__ float z; } PACKED;
struct i { char c; __complex__ int z; } PACKED;
struct h { char c; __complex__ short z; } PACKED;
struct d { char c; __complex__ double z; } PACKED;
void f1 (struct f *p, __complex__ float *q) { *q = p->z; }
void f2 (struct i *p, __complex__ int *q) { *q = p->z; }
__complex__ float f3 (struct f *p) { return p->z; }
__complex__ short f4 (struct h *p) { return p->z; }
__complex__ double f5 (struct d *p) { return p->z; }
void f6 (struct f *p, __complex__ float *q) { p->z = *q; }
