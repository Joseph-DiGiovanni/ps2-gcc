/* The bytes after the aligned part of an unaligned structure.  */
typedef struct { char c[33]; } A;
typedef struct { char c[47]; } B;
typedef struct { char c[70]; } C;
void a (A *x, A *y) { *x = *y; }
void b (B *x, B *y) { *x = *y; }
void c (C *x, C *y) { *x = *y; }
