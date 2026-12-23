/* FLAGS: -O2 */
/* The load of ap[0] must not leave the loop that stores into ap. */
struct XP{int a; struct SO*r[2]; struct XP*n;}; struct OX{struct XP*p; struct OX*n;}; struct SO{int x; struct OX*f; struct SO*t;};
void g(struct SO*,int);
void f1(struct SO*b){ struct SO*ap[16];int c=0,i;struct OX*q;struct XP*p;
 for(q=b->f;q;q=q->n) for(p=q->p;p;p=p->n){ int ns=p->r[0]!=b; struct SO*s=p->r[1-ns];
  for(i=0;i<c;i++) if(s==ap[i]) break;
  if(i<c) continue;
  ap[c++]=s; if((unsigned)c>=16) goto done; }
done: for(i=0;i<c;i++){b->t=ap[i];g(b,5);} }
