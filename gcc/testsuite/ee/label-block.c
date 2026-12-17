/* Blocks that move although they are only a label or a loop note, and a
   label that the jump table of a deleted switch still refers to.  */
extern int gi, ga[], e1 (int);

void
f1 (int i, int n, int k)
{
  if (k > 3)
    {
      ga[i & 7] = n;
      e1 (k * n);
    }
  else
    {
      do
	{
	  do
	    {
	      ga[i & 7] = n;
	      gi++;
	      gi = k > k;
	    }
	  while (gi++ < 9);
	  ga[1] = 5 * i % 3;
	}
      while (gi++ < 9);
    }
  do
    {
      ga[2] = k + i;
      if (gi == 1)
	gi = 2 > k;
    }
  while (gi++ < 9);
}

int
f2 (int *p, int i, int j)
{
  int k = 0;

  if (i < j)
    {
      if (p == 0)
	{
	  switch (k)
	    {
	    case 4:
	    l1:
	      i = *p;
	      break;
	    case 7:
	      i++;
	      break;
	    case 9:
	      j = i + 2;
	      break;
	    case 11:
	      j ^= i;
	    }
	}
      p += e1 (i);
      if (e1 (j))
	goto l1;
      gi = j;
    }
  return i + j;
}

int
f3 (int *p, int i, int j)
{
  int k = 0;

  switch (j)
    {
    case 0:
      p++;
      break;
    default:
      while (p == 0)
	{
	  for (; k == 0; i--)
	    p = ga + i;
	  break;
	}
      break;
    case 10:
      do
	{
	  gi = j;
	  if (j == 1 && *p > i)
	    return i;
	  for (; *p > i || gi; i--)
	    k = e1 (k);
	}
      while (i < j);
    }
  return k;
}
