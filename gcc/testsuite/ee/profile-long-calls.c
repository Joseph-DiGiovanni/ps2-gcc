/* FLAGS: -O2 -p -mlong-calls -G0 */
/* Every function calls the profiler through a register.  */
struct s { int a[9]; } gs;

int f1 (int a) { return a; }
static int f2 (int a) { return a + 1; }
int f3 (int a) { return f2 (a) * f1 (a); }
struct s f4 (int a, ...) { return gs; }
int f5 (int a, int b, int c, int d, int e, int f, int g, int h, int i) { return a + i; }
int __attribute__ ((no_instrument_function)) f6 (void) { return 1; }

int
f7 (int a)
{
  int nested (int b) { return a + b; }

  return f5 (a, 1, 2, 3, 4, 5, 6, 7, 8) + nested (a) + g (nested);
}

int main (void) { return f1 (3); }
