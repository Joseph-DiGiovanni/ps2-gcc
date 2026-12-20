// The number of elements of an array new may have a side effect or be
// converted from another type: the size that a failing constructor
// frees is the one that was allocated.
struct C { int a; C (int = 1); ~C (); };
struct T { int n; int count (); static T *get (); };
void *operator new[] (unsigned int, int);

C *f1 (void *p) { return new C[(int) p]; }
C *f2 (T *t) { return new C[t->count ()]; }
C *f3 (float x) { return new C[(int) x]; }
C *f4 (int &n) { return new C[n++]; }
C *f5 (int n) { return new C[n > 3 ? n : 3]; }
C *f6 (int n) { return new (n) C[T::get ()->n + 1]; }
C *f7 (char c, short s) { return new C[c * s]; }
C *f8 (int n) { return new C[n]; }
C *f9 () { return new C[5]; }
