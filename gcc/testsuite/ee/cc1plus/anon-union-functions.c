/* An anonymous union cannot have functions.  */

struct S
{
  union
  {
    int i;
    float f;
    int get () { return i; }
    void set (int);
  };
};

int
f (S *s)
{
  return s->i;
}
