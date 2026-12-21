/* Fields of structures in memory.  */
typedef unsigned char u8; typedef unsigned short u16; typedef unsigned int u32; typedef unsigned long u64; typedef long s64;
struct P{short x,y;}; struct V{float x,y,z;}; struct Q{float v[4];}; struct F{unsigned a:3,b:7,c:12; int d:9; unsigned e:1; u64 f:40,g:24;};
union U{int i;float f;u8 b[4];u16 h[2];}; struct N{struct N*next,*prev;int k;u8 t;short s;float w;s64 l;struct V v;union U u;struct F f;struct P p[3];char nm[10];int (*fn)(int,int);};
extern int gi,ga[]; extern u32 gu,gua[32]; extern float gf,gfa[8]; extern double gd; extern short gs; extern u8 gb,gba[]; extern s64 gl,gla[4]; extern u64 gul; extern struct N gn,*gp,gna[4]; extern char gstr[]; static int si; static float sf=1.5f; static struct N sn; static const int ctab[8]={1,5,9,22,-3,4,100,7}; static u16 sh[20];
extern int e0(void),e1(int),e2(int,int),e3(int,void*,float); extern float ef(float),eg(float,float); extern double ed(double); extern s64 el(s64); extern void ev(void*,...); extern struct V eV(struct V,float); extern struct N*eN(struct N*); extern u8 eb(u8); extern struct Q eQ(struct Q*);
u32 f4(char i0,struct N* p1,struct N* p2){signed char i3=0;float f4=0;int q1;int q2;int q3; q1=4;while(q1--){if((i0-q1)){gb=-((i0%2));i3=((i0!=q1)||(q1>=i0));q1=(u8)((q1&(q1&q1)));}else{p1->p[1]=(&gn)->p[0];i3=0x8000;}gn.k=i0;}for(q2=0;q2<4;q2+=2){gl=(&sn)->l;gn.f.b=e1((i0+(q1|i3)));i0=((gl+gl)<=gl?(i0==i0):(-(i0)/16));}gb=i0;q3=0;do{p2->prev->v.z=gfa[p2->fn(p2->fn(q2,q3),(short)(f4))&7];i3=ctab[q3&7];q3++;}while(q3<4);return gi;}

