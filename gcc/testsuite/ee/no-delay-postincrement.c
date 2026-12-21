/* FLAGS: -O2 -fno-delay-postincrement */
int f1 (char *p) { int c = 0; while (*p++) c++; return c; }
int f2 (char **p) { return *(*p)++; }
void f3 (char *d, char *s) { while ((*d++ = *s++)); }
int f4 (int *a, int i) { a[i++] = i; return i; }
int f5 (int *a, int i) { return a[i++] + a[i++]; }
int f6 (int i, int j) { j = i-- + 2; return i + j; }
