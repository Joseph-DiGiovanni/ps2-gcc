/* FLAGS: -O2 -G0 */
#define CAT(a, b) a ## b
#define STR(x) #x
#define XSTR(x) STR (x)
#define V(f, args...) f (0 , ## args)
int CAT (x, 1) = __LINE__; const char *s = XSTR (CAT (a, b) "q\n" 'c'); const char *file = __FILE__;
void y (int, ...); void t (void) { V (y); V (y, 1, 2); }
#line 100 "other.c"
int l = __LINE__;
#ifdef __mips__
int mips;
#endif
#warning a warning
/* a comment /* in a comment */ int w; // C++ comment
