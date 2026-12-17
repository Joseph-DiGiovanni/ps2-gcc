/* FLAGS: -O2 -G0 -W -Wall */
/* Nameless bit-fields need no initializer.  */
struct { int a:4; int :4; int b:4; int c:4; } x1 = { 2, 3, 4 };
struct { int a:4; int :4; int b:4; int c:4; } x2 = { 2, 3 };
struct { int a; int :0; } x3[] = { { 2 }, { 3 } };
