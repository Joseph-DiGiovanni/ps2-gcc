/* FLAGS: -O3 -G0 */
/* A library call takes its arguments from registers that hold constants or
   that are copies of other registers, also when a jump comes between the
   insn that loads a register and the call.  */
extern double fabs (double);
typedef struct { double re, im; } complex;

static complex
make (double r, double i)
{
  complex z;

  z.re = fabs (r) < 1E-300 ? 0.0 : r;
  z.im = fabs (i) < 1E-300 ? 0.0 : i;
  return z;
}

complex
f1 (double x)
{
  return x >= 0 ? make (x + 1, 0) : make (0, -x);
}

void
f2 (double r, double i)
{
  complex z;

  z.re = r - 300 ? 0 : r;
  z.im = i - 300 ? 1 : i;
}
