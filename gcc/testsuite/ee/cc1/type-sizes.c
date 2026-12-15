/* long and long long have 64 bits; arithmetic on 128 bits is an error.  */

typedef unsigned int u128 __attribute__ ((mode (TI)));

int sizes[] = { sizeof (long), sizeof (long long), sizeof (u128),
		__alignof__ (long long) };
u128 a, b;

void
copy (void)
{
  a = b;
}

void
add (void)
{
  a += b;
}
