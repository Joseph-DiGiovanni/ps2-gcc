/* FLAGS: -Os */
/* A copy of a split register that prefers two hard registers.  */
typedef u8;
typedef u16;
typedef s64;
struct P{short x};
struct V{float z};struct{float v[4]};
struct F{unsigned a};union U{int f;u8 b[4];u16 h[2]};
struct N{struct N*next,*prev;struct V;union U u;struct F;struct P p[3];char nm[10];int(fn)};gu,gua[];struct N*gp,gna[];sf=.5f;f1(s64 f1,struct N*p2){short i3=0;u16 i4=0;struct N*p5=0;int q1;while(p2){(gna[3]);i4=(gp->nm[i4]=e2(i3,i4));p2->next;}gu=(32768);for(;q1;){p5->prev=p5->u.f;i3=i4;}while(p2){((i4));p2->next;}return((i3?:i4));}
