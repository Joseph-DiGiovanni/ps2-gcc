/* Conversions between vectors and 128-bit integers.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

extern void g (v4si, ti);
ti to_integer (v4si a) { return (ti) a; }
v8hi to_vector (ti a) { return (v8hi) a; }
void both (ti *p, v16qi *q) { g ((v4si) *p, (ti) *q); }
void copy (ti *p, v4sf *q) { *p = (ti) *q; q[1] = (v4sf) p[1]; }
