/* FLAGS: -O2 -G0 -fpic */
/* The edges from a jump table to the block after the switch are split
   before PRE in position-independent code as well.  */
struct entry { char *name, *path; };
extern int cmp (char *, char *);

void
f1 (char *p, char *q)
{
  while (*p)
    {
      switch (*p)
	{
	case '.':
	  break;
	case '"': case ',': case ';': case '>':
	default:
	  *q++ = *p;
	}
      p++;
    }
}

int
f2 (struct entry **a, struct entry **b)
{
  int r = cmp (a[0]->name, b[0]->name);

  if (r == 0)
    r = cmp (a[0]->path, b[0]->path);
  if (r == 0)
    r = cmp (a[1]->path, b[0]->path);
  return r;
}
