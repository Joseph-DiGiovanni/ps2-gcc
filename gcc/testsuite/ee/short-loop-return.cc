/* FLAGS: -O2 -G0 -freorder-blocks */
/* The way back to the end of the function can look like a short loop, with
   the return in it.  */
extern int find (void);
extern int first;

int
find_or_first (void)
{
  int i = find ();

  if (i == 0)
    i = first;
  return i;
}
