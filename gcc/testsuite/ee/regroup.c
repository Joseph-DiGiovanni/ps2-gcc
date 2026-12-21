/* Chains of associative operations are balanced for the two pipelines.  */
int f (int *p) { return p[0] + p[1] + p[2] + p[3] + p[4]; }
unsigned g (unsigned char *p)
{
  return p[0] | p[1] << 8 | p[2] << 16 | p[3] << 24;
}
int h (int a, int b, int c, int d) { return a ^ b ^ c ^ d; }
