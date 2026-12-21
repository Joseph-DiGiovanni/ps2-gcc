/* FLAGS: -Os */
extern int g ();
void f1 (int a, int b)
{
  while ((2 + b ^ 4 + b ^ 6 + b ^ 8 + b ^ 10 + b ^ 12 + b ^ 14 + b ^ 16 + b
	  ^ 18 + b ^ a) < 7)
    g (), a++;
}
void f2 (int a, int b)
{
  while ((2 + b ^ 4 + b ^ 6 + b ^ 8 + b ^ 10 + b ^ 12 + b ^ 14 + b ^ 16 + b
	  ^ 18 + b ^ 20 + a) < 7)
    g (), a++;
}
