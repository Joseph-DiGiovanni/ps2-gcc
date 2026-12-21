// FLAGS: -O2 -fno-exceptions
// Constructors are called through .ctors.
struct S { S (int); ~S (); int a; };
S s (3);
