// The section of a static variable of an inline function.
inline int f () { static int count = 1; return count++; }
template <class T> int g (T) { static int n = 2; return n++; }
int h () { return f () + g (1); }
