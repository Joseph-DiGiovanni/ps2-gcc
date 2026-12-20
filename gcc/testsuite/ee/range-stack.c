/* FLAGS: -O3 -G0 -g -flive-range */
/* A variable whose copy for a loop gets a stack slot from reload is
   described by a stab with the address of the slot.  */
struct point { float x, y, z; };
struct shade { char pad[4]; unsigned char kind, flag; };
struct part { int n; struct shade *shade; float (*pos)[4]; unsigned short *normal; };
struct weight { unsigned short a, b; unsigned char c; };
struct wset { int n; struct weight *w; };
struct skin { int n; struct wset *set; int *map; };
struct list { int kind : 8, count : 8, flags : 8; float max; };
extern int known (void *, int);
extern int last;

void
load (void **owner, struct list *l, int fog, int m, struct skin *skin)
{
  int k;

  if (l->flags & 1)
    if (known (*owner, 49) && ! (l->flags & 4)
	&& (unsigned char) (l->kind - 7) >= 2 && l->max == 2.5f && last == 0)
      last = 1;

  for (k = 0; k < m; k++)
    {
      int n, i, j, t, nv;
      struct part *parts;
      struct point *points;
      char *pairs, *p, *end;
      unsigned char *index;

      if (l->count == 0 && ! (l->flags & 1) && fog == -1)
	for (i = n - 1; i >= 0; i--)
	  {
	    struct part *q = &parts[i];

	    for (j = q->n - 1; j >= 0; j--)
	      ;
	  }
      for (i = 0; i < n; i++)
	{
	  struct part *q = &parts[i];

	  for (t = 0; t < 3; t++)
	    {
	      int kind = q->shade->kind;

	      if (kind != 1 && kind != 7)
		for (j = 0; j < q->n; j++)
		  ;
	    }
	  for (j = 0; j < q->n; j++)
	    {
	      int at = index[j];

	      if (l->count == 0)
		{
		  struct weight *w;

		  *(struct point *) q->pos[j] = points[at];
		  w = &skin->set[skin->map[k]].w[at];
		  q->normal[j] = w->a;
		}
	    }
	}
      if (pairs != 0)
	{
	  end = pairs + nv;
	  for (p = pairs; p < end; p++)
	    ;
	}
      for (i = 0; i < m; i++)
	;
    }
}
