// A member used without an object is reported once.
struct s
{
  int i;
  int a[2];
};

int f1 () { return sizeof (s::a[0]) + s::i; }
int f2 () { return s::i + s::a[1]; }
