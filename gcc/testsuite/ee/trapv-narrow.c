/* FLAGS: -O2 -ftrapv */
/* Narrow operands, constants and saved registers with -ftrapv.  */
struct s
{
  int a;
  long l;
  short h;
  unsigned char c;
  int f:9;
};

extern long el (long);

void
subtract_constants (struct s *p)
{
  p->a -= -32769;
  p->h -= 32768;
  p->l -= -32768;
  p->h -= -32767;
}

void
subtract_from_constants (struct s *p, int i)
{
  p->h = 65536 - i;
  p->c = 0x700 - i;
  p->f = 1024 - i;
  p->l = 0 - p->l;
}

/* The sum is not a multiply-add.  */
unsigned int
square_and_double (unsigned int i, int j)
{
  return i * i + (j + j);
}

/* The registers that hold 128 bits for the multiplication are saved
   whole.  */
long
products (long a, long b, int n)
{
  long s = 1;

  while (n--)
    s = el (s) * a - b * n;
  return s * a;
}
