/* FLAGS: -O2 -funroll-loops */
/* A comparison that is known in each copy of the loop: the jump on it is
   only simplified in the copies whose registers fit into the map.  */
extern int gi;

int
f1 (unsigned short i1, int *p, int i3)
{
  int q;
  unsigned i5 = 0;

  for (q = 0; q < 8; q += 2)
    {
      if (i1 >= i5 || (i1 & 1))
	gi = 2;
      else
	i1 = *p;
      i1 = i3;
      if (i1)
	return i3;
    }
  return 1;
}
