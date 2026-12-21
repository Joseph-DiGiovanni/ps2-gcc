/* Structure assignments, with and without a loop.  */
typedef struct { char c[16]; } A;
typedef struct { short s[20]; } B;
typedef struct { int i[25]; } C;
typedef struct { long l[40]; } D;
void a (A *x, A *y) { *x = *y; }
void b (B *x, B *y) { *x = *y; }
void c (C *x, C *y) { *x = *y; }
void d (D *x, D *y) { *x = *y; }
void n (char *x, char *y, unsigned n) { __builtin_memcpy (x, y, n); }
