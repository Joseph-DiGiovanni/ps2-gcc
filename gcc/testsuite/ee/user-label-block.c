/* A block that starts with a user label moves after its predecessor.  */
extern int next (int *), fail (const char *);

int
scan (int *p, int skip)
{
  int *top = p;

  for (;;)
    {
      if (*top & 4)
	{
	  fail ("bad");
	  goto error;
	}
      top--;
      if ((top[1] & 1) && !(top[0] & 4))
	next (top);
    }
error:
  if (top != p)
    return 0;
  return skip;
}
