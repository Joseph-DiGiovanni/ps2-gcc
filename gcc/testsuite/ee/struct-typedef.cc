// FLAGS: -O2 -g
// A typedef of a class with its own name is a type of its own.
typedef struct DL { int a; int b; } DL;
struct P { int q; };
typedef struct P P;
typedef DL DL2;
DL x;
P y;
DL2 w;
