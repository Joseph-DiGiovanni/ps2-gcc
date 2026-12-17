/* The blocks that a deleted null pointer check leaves behind merge, moving,
   and in the same pass as the others: the jumps that the moves add stay.  */
extern int gi, gj, e1 (int), e2 (int, int);

int
f1 (int *p, int i)
{
  int r = 1;

  *p = 3;
  if (i > 0 || p == 0)
    {
      r = e1 (i);
      gi = 2;
    }
  else
    {
      r = e2 (i, 3);
      gi = 4;
    }
  return r + i;
}

int
f2 (int *p, int i)
{
  int r = *p;

  do
    {
      if (i > 3 || p == 0)
	r += e1 (i);
      else
	{
	  r -= e2 (i, 3);
	  if (r == 4)
	    goto out;
	}
    }
  while (i--);
 out:
  gi = 3;
  return r + i;
}

int
f3 (int *p, int i, int k)
{
  int r = 1;

  *p = 3;
  switch (i)
    {
    case 0:
      r = k;
      break;
    case 10:
      gj = ++k;
      break;
    default:
      if (p != 0)
	{
	  gi = k;
	  r = e1 (k);
	  k = 3;
	}
    }
  if (e1 (3) != k)
    r += 2;
  while (k--)
    r += e2 (r, k);
  return r + i;
}

int
f4 (int *p, int i, int k)
{
  int r = *p;

  switch (i)
    {
    case 1:
      if (p)
	goto a;
      r = 4;
      break;
    case 2:
    a:
      r = e1 (5);
      break;
    case 9:
      if (!p || k)
	goto b;
      r = 9;
      break;
    default:
    b:
      gi = e1 (r);
    }
  return r + gi;
}
