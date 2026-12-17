/* FLAGS: -O2 -G0 -flive-range */
/* Where a live range starts and ends: after a loop that has inner loops,
   after a label that is gone, and before a jump table.  */
struct s { struct s *next; int l; short h; };
extern int gi, ga[], e1 (int);
extern volatile int v;
extern void en (void);

int
f1 (struct s *p, int i, int j)
{
  struct s *q = 0;
  int k = 0;

  for (j = 0; j < 7; j++)
    {
      i = 5;
      gi = j;
      do
	{
	l0:
	  q = p->next;
	  do
	    {
	      j = i + 3;
	      i = p->l;
	    }
	  while (i & 16);
	}
      while (p == 0);
    }
  j ^= i;
  return q->h + j;
}

void
f2 (struct s *p, int i, int j)
{
  if (i < j || e1 (j))
    switch (j)
      {
      case 0:
	for (j = 0; j < 6; j++)
	  switch (j)
	    {
	    case 0:
	      while (e1 (j))
		;
	    }
	do
	  j = e1 (i);
	while (p->l > i);
      }
}

void
f3 (struct s *p, int i, int j)
{
  struct s *q = p->next;

  switch (i)
    {
    case 5:
      if (p == 0)
	{
	l0:
	  en ();
	}
    case 9:
      while (p)
	q->l = i;
    default:
      switch (j)
	{
	case 11:
	  en ();
	}
    }
}

void
f4 (struct s *p, int i, int j)
{
  struct s *q = 0;
  int k = gi;

  if (q != 0)
    {
    l0:
    }
  else
    while (p == 0)
      ;
  do
    {
      en ();
      do
	{
	  if (p == 0 && k != j)
	    v = i;
	}
      while (q == 0 || q != 0);
    }
  while (e1 (j));
}
