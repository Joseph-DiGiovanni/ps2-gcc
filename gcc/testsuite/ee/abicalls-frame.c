/* FLAGS: -O2 -fPIC -mabicalls */
int f1 (int a) { return g (a) + 1; }
int f2 (int a) { return g (a) + a; }
int f3 (int a, int b) { return g (a) + g (b) + a; }
