// FLAGS: -O0 -g
// The qualified version of an array has a name of its own.
typedef int triple[3];

void f (const int (&a)[3]);
void g (const triple &a);
const triple one = { 1, 2, 3 };
triple two;
class c { public: triple t; };
c three;
