/* FLAGS: -O2 -Wlarger-than- */
struct s { char x[60]; };
extern struct s q;

struct s
f (struct s a, int b)
{
  char loc[70];

  loc[b] = a.x[b];
  return loc[3] ? q : a;
}
