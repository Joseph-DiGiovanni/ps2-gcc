// Errors in the operands of a template come from the left to the right.
template <class T> int foo (T x) { return x.one + x.two; }
struct S { };
int f (S s) { return foo (s); }
template <class T> int bar (T) { return one + two; }
int g () { return bar (1); }
