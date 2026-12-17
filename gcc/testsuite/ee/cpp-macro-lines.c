/* The lines after a macro call of several lines keep their numbers.  */
#define NOTHING(x)
#define ONE(x) x
NOTHING (a

b)
int a = __LINE__;
ONE (int
b) = __LINE__;
#line 100
NOTHING (a
) NOTHING (b
c)
#if 'ab' == 24930 && L'a' == 97 && L'\x1234' == 0x34 && '\377' > 0
int c = __LINE__;
#endif
undeclared line;
