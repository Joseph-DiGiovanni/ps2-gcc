/* The lines after a macro call of several lines keep their numbers.  */
#define NOTHING(x)
#define ONE(x) x
#define TWO(x, y) y x
NOTHING (a

b)
int a = __LINE__;
ONE (int
b) = __LINE__;
int c = __LINE__;
TWO (
c,

d)
int d = __LINE__;
NOTHING (a
) NOTHING (b
c)
int e = __LINE__;
