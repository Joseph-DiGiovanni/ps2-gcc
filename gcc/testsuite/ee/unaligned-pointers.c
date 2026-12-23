/* FLAGS: -O2 -funaligned-pointers */
/* A dereferenced pointer may be unaligned.  A member of what a pointer
   points to is aligned, unless it is used as an address itself.  */
struct s { char c; short h; int i; struct s *next; int a[4]; };

int load (int *p) { return *p; }
short load_short (short *p) { return *p; }
float load_float (float *p) { return *p; }
long long load_long (long long *p) { return *p; }
void store (int *p, int v) { *p = v; }
void copy (int *p, int *q) { *p = *q; }
int element (int *p, int i) { return p[i]; }
int member (struct s *p) { return p->i; }
void set_member (struct s *p, int v) { p->i = v; }
int member_array (struct s *p, int i) { return p->a[i]; }
int next_member (struct s *p) { return p->next->i; }
