/* FLAGS: -Os */
/* A register does not follow its copy from HI to HI1.  */
struct s { long m; };
struct t { short m[34]; };

int
f (int a, int q)
{
  struct t v[5];
  struct s w[5];
  int i = q, j = 0;

  for (; w[i].m;)
    for (; v[a].m[j]; j++)
      v[a].m[j * 3] = 1;
  return v[a].m[j];
}
