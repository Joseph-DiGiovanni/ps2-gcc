// FLAGS: -O0 -gdwarf-2
// Strings are shared, a typedef is described where it is used first, and
// arguments on the stack have the frame base.
typedef int integer;
typedef void (**handler) (void);

struct record
{
  integer number;
  const integer *pointer;
};

int
many (int a, int b, int c, int d, int e, int f, int g, int h, int first,
      double second, char third)
{
  handler local = 0;
  record value;

  value.number = first + third;
  return value.number + (int) second + (local != 0);
}
