/* The errors of a function do not end the compilation.  */
int f1 (int a, ...) { __builtin_stdarg_start (p, a); return __builtin_va_arg (p, int); }
int f2 (int a, ...) { int p; __builtin_stdarg_start (p, a); return 1; }
int f3 (int a) { return b; }
