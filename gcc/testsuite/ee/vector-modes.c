/* Vector modes in one register.  */
typedef int v4si __attribute__ ((mode (V4SI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
v4si load (v4si *p) { return *p; }
void copy (v8hi *p, v8hi *q) { *p = *q; }
int g (void);
v4si keep (v4si a) { g (); return a; }
