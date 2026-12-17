// FLAGS: -O2 -G0 -g
// __int128_t is not the type of __attribute__ ((mode (TI))).
typedef int ti __attribute__ ((mode (TI)));
typedef unsigned int tu __attribute__ ((mode (TI)));
void f (ti, __int128_t, tu, __uint128_t) {}
void g (ti *, __int128_t *, ti *) {}
template <class T> int sz (T *) { return sizeof (T); }
int u (__int128_t *a, ti *b) { return sz (a) + sz (b); }
