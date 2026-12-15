/* The first line note comes between .ent and the label, with -g1 too.
   ARGS: -quiet -O2 -G0 -g1 */

int
f (int x)
{
  while (x > 9)
    x /= 3;
  return x;
}
