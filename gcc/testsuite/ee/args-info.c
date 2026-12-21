/* What __builtin_args_info tells of the arguments before the variable
   ones: whether there are any in general registers, their number, the
   general and the FP registers that they take, the words on the stack,
   and whether there is a prototype.  */
typedef int v4 __attribute__ ((mode (TI)));
struct big { int x[9]; };
int g (int, int, int, int, int, int);

#define INFO \
  g (__builtin_args_info (0), __builtin_args_info (1), \
     __builtin_args_info (2), __builtin_args_info (3), \
     __builtin_args_info (4), __builtin_args_info (5))

int f1 (int a, ...) { return INFO; }
int f2 (int a, double b, float c, struct big d, char *e, ...) { return INFO; }
int f3 (float a, float b, ...) { return INFO; }
int f4 (int a, int b, int c, int d, int e, int f, int i, int h, v4 j, int k, ...) { return INFO; }
int f5 (float a, float b, float c, float d, float e, float f, float h, float i, float j, int k, ...) { return INFO; }
int f6 (a, __builtin_va_alist) int a; int __builtin_va_alist; { return INFO; }
int f7 (float a) { return INFO; }
