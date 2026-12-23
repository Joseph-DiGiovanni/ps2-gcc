/* FLAGS: -O2 -fno-omit-frame-pointer */
/* The memory reference of a parameter loaded from the stack keeps its
   flags when its address is taken from the frame pointer.  */
struct p
{
  short x, y;
};

struct f
{
  long f:40, g:24;
};

struct n
{
  struct n *next, *prev;
  int k;
  float z;
  struct f f;
  struct p p[3];
};

extern struct n gn, sn, *gp;
extern long gl;

void
f (unsigned short a, unsigned int b, int c, unsigned char d, int e, int f1,
   char g, int h, int i)
{
  if (d != 0)
    {
      if (gn.prev->z)
	{
	  i--;
	  gn.p[1] = gp->p[0];
	}
      gn.f = gp->f;
    }
  else
    {
      sn.f.f = (int) (gl < 33);
      gp->next->k = i;
    }
}
