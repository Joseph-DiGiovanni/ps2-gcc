// Operands are instantiated from the left to the right.
template <int I> int bar () { return I; }
template <class T> int foo (T) { return bar<sizeof (T) + 4> () + bar<sizeof (long) + 7> (); }
template <class T> int cond (T x) { return x ? bar<sizeof (T) + 1> () : bar<sizeof (T) + 2> (); }
int main () { return foo (2) + cond (3); }
