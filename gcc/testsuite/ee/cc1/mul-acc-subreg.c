/* A product is not merged with an addend narrower than a word.  */

short a, b;
int c;
char d;

int
f (void)
{
  return (a || b) + d * c;
}

int
g (int x, int y, int z)
{
  return x + y * z;
}
