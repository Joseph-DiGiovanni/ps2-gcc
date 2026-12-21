/* Some copies of a live range are kept.  */
typedef unsigned char u8; typedef unsigned short u16; typedef unsigned int u32; typedef unsigned long u64; typedef long s64;
struct P{short x,y;}; struct V{float x,y,z;}; struct Q{float v[4];}; struct F{unsigned a:3,b:7,c:12; int d:9; unsigned e:1; u64 f:40,g:24;};
union U{int i;float f;u8 b[4];u16 h[2];}; struct N{struct N*next,*prev;int k;u8 t;short s;float w;s64 l;struct V v;union U u;struct F f;struct P p[3];char nm[10];int (*fn)(int,int);};
extern int gi,ga[]; extern u32 gu,gua[32]; extern float gf,gfa[8]; extern double gd; extern short gs; extern u8 gb,gba[]; extern s64 gl,gla[4]; extern u64 gul; extern struct N gn,*gp,gna[4]; extern char gstr[]; static int si; static float sf=1.5f; static struct N sn; static const int ctab[8]={1,5,9,22,-3,4,100,7}; static u16 sh[20];
extern int e0(void),e1(int),e2(int,int),e3(int,void*,float); extern float ef(float),eg(float,float); extern double ed(double); extern s64 el(s64); extern void ev(void*,...); extern struct V eV(struct V,float); extern struct N*eN(struct N*); extern u8 eb(u8); extern struct Q eQ(struct Q*);
short f9(u32 i0,int i1,struct N* p2,u32 i3,long long l4,float f5){int i6=0;float f7=0;double d8=0;int q1; e3((&gn)[ctab[i0&7]].k,p2,((i1>=i3?f5:f7)*-(f7)));for(q1=10-1;q1>=0;q1--){i0=((gi=(i3!=i1))&(p2->fn(i6,q1)*i6));i6=((i0&i0)|i0);(&gn)->next->k=((&sn)->fn((i3&i6),i0)-(gp->t-0x12345678));}i3=ctab[sn.t&7];gb=(e0()&(si<<2));(&gp->v.x)[si]+=-(f5);if(i6){(&sn)->u.f=(float)(l4);i3=q1;i0=i1;}return ((&gn)->fn(i3,i1)>>(0&31));}

