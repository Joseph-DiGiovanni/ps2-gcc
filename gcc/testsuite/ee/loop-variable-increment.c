/* A loop with a constant bound and an increment that is no constant is
   not reversed.  */
int f1 (int a) { int i, n; for (;;) { for (i = 0; i < 100; i += n); } }
int f2 (int a) { int i; for (i = 0; i < 100; i += a); return a; }
