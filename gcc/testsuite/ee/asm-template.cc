// The strings and the qualifiers of an asm statement in a template.
template <class T> T
f (T a)
{
  T r;

  asm volatile ("x %0,"
		"%1" : "=r" (r) : "r" (a) : "memory");
  asm ("y %0" : "=r" (r) : "r" (a));
  return r;
}

template int f<int> (int);
template long f<long> (long);
