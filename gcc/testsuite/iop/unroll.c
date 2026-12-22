/* FLAGS: -O3 -G0 -funroll-loops */
int sum (int *p, int n) { int s = 0, i; for (i = 0; i < n; i++) s += p[i]; return s; }
void fill (short *p, int n, int v) { while (n--) *p++ = v; }
int nested (int a[10][10]) { int i, j, s = 0; for (i = 0; i < 10; i++) for (j = i; j < 10; j++) s += a[j][i]; return s; }
int scan (const char *s) { int n = 0; do if (*s == 'x') n++; while (*s++); return n; }
