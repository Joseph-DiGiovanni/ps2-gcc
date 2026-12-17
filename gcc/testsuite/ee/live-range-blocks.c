/* FLAGS: -O2 -G0 -flive-range */
/* The blocks are tidied after the copies are made: if there are not as
   many as before, no register counts as set any more.  */
struct S { long l; };
extern int gi;
extern struct S gs;
extern int h (int, int);
int
f1 (int p, char c)
{
  short v = 32768 ^ c;
  int w = p;

  while (gi-- > v)
    ;
  return (int) gs.l * h (v, w);
}
