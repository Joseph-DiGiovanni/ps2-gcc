int f (void) { return undeclared; }
struct s { int x; } v; int g (void) { return v.y + *v; }
int h (int a, int a); int k (void) { int x[-1]; f (1, 2); return "s" + 1.5; } }
