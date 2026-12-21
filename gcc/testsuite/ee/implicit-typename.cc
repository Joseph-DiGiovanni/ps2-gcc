// The name of an implicit typename has no `typename'.
template <class T> struct B { typedef int I; };
template <class T> struct D : B<T>
{
  typename B<T>::I a;
  I b;
};
D<int> d;
