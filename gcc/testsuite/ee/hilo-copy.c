/* A register copied from HI is copied from LO, which holds the value
   longer.  */
int ga[], gc[];
struct s { int a; } gt[];

f0 (int p3, int q, int p2, int p0, char *c, struct s *t)
{
  int v0, v1, v2, v3, v5, v8, v11, v13;
  int w[100];

  v1 = g ();
  v8 = g;
  v13 = c[v5];
  for (v0 = v5; ga;)
    {
      if (v2)
	{
	  for (v5 = 0; ga[v1];)
	    {
	      gc[p0] = ga - (ga[v5] & (p3 < v11));
	      if (q)
		break;
	    }
	  ga[v2] = p3;
	}
      t->a = c;
      for (; v3 < 100;)
	{
	  ga[v2] = v13;
	  if (v0)
	    if (gt[p2].a)
	      {
		if (v5)
		  w[v11] = v8;
	      }
	}
    }
}
