/* The functions of an anonymous union are listed after the error.  */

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
