/* The deletion of a void pointer and the choice of a conversion warn only
   with -pedantic; the messages here come without it.
   ARGS: -quiet -O2 -G0 -Wall -W */

struct A { operator int (); operator int () const; operator char * (); };
struct B { operator const char * () const; operator char * (); };

void f (const char *);

void
g (void *p, B b)
{
  f (b);
  delete p;
}
