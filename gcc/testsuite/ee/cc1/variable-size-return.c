/* A structure of variable size is not returned in memory.  */
char *q;

int
f (int size)
{
  typedef struct { char val[size]; } block;
  extern int g (block *);
  block h (block *x) { return *x; }

  return g ((block *) q);
}
