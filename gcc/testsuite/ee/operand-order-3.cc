// FLAGS: -O0
// The functions that the operands of an operator in a template call are
// instantiated from the left to the right.
struct any { int x; };

template <class T> struct item
{
  item () {}
  item (any) {}
  void operator= (any) {}
  int operator[] (int) { return 1; }
  void h (int) {}
};

template <class T> struct items { item<T> operator() () { return item<T> (); } };
template <class T> struct pointer { item<T> *operator() () { return 0; } };
template <class T> struct value { any operator() () { return any (); } };
template <class T> struct index { int operator() () { return 2; } };

template <class T> struct user
{
  void f1 () { items<T> a; value<T> b; a () = b (); }
  int f2 () { items<short> a; index<short> b; return a ()[b ()]; }
  void f3 () { items<char> a; index<char> b; a ().h (b ()); }
  void f4 () { pointer<long> a; index<long> b; a ()->h (b ()); }
};

template struct user<int>;
