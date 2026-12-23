/* FLAGS: -O2 -G0 -frcsp */
/* Life information is computed again before scheduling, which can change
   the order in which registers are allocated.  */
struct list { int size; };
extern int put (int, int);

int
choose (struct list *l, int a, int b, int c, int d)
{
  return put (a ? 1 : l->size, b ? d : c);
}

struct table { int pad[8]; int count; int *entry; };

int
search (struct table *t, unsigned char key)
{
  int high = t->count - 1;
  int low = 0;

  while (low <= high)
    {
      int middle = (high + low) / 2;
      int difference = key - t->entry[middle];

      if (difference == 0)
	return middle + 1;
      if (difference > 0)
	low = middle + 1;
      else
	high = middle - 1;
    }
  return 0;
}

double
change (double value, int up, double by)
{
  if (up)
    return value + by;
  else
    return value - by;
}
