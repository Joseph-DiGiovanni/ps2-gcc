/* FLAGS: -O2 -G0 -flive-range */
/* A loop whose exit test was moved out of the scope of the body gets no
   range.  */
struct S { long l; };
extern int ga[];
extern struct S gs;
int
f1 (unsigned n, char c)
{
  switch (c)
  case 3:
    {
      {
	int i;
	for (i = 0; i < 8; i++)
	  n = ((int) gs.l % 3);
      }
      n = (short) ga[(n << 29) & 31];
    }
  {
    int i;
    for (i = 0; i < n; i++)
      ;
  }
}
