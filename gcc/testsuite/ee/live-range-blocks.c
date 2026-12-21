/* FLAGS: -Os */
/* Live ranges whose copies make a new basic block.  */
typedef unsigned char u8; typedef unsigned short u16; typedef unsigned int u32; typedef unsigned long u64; typedef long s64;
struct P{short x,y;}; struct V{float x,y,z;}; struct Q{float v[4];}; struct F{unsigned a:3,b:7,c:12; int d:9; unsigned e:1; u64 f:40,g:24;};
union U{int i;float f;u8 b[4];u16 h[2];}; struct N{struct N*next,*prev;int k;u8 t;short s;float w;s64 l;struct V v;union U u;struct F f;struct P p[3];char nm[10];int (*fn)(int,int);};
extern int gi,ga[]; extern u32 gu,gua[32]; extern float gf,gfa[8]; extern double gd; extern short gs; extern u8 gb,gba[]; extern s64 gl,gla[4]; extern u64 gul; extern struct N gn,*gp,gna[4]; extern char gstr[]; static int si; static float sf=1.5f; static struct N sn; static const int ctab[8]={1,5,9,22,-3,4,100,7}; static u16 sh[20];
extern int e0(void),e1(int),e2(int,int),e3(int,void*,float); extern float ef(float),eg(float,float); extern double ed(double); extern s64 el(s64); extern void ev(const void*,...); extern struct V eV(struct V,float); extern struct N*eN(struct N*); extern u8 eb(u8); extern struct Q eQ(struct Q*);
float f7(long long l0,float f1){int q1;int q2; gp->w+=(f1+f1);q1=10;while(q1--){f1=eg((q1<=q1?gfa[q1&7]:gp->u.f),255.0f);l0=(gla[(q1/4)]+l0);}f1=(float)(((q1+q1)+q1));if((q1&q1)<=(signed char)(q1)){q1=(7^1);q1=(q1<<31);q1=eb(gn.f.a);}gp->u.h[1]+=1;for(q2=q2-1;q2>=0;q2--){*(int*)((&sn))=(eb(q1)+*(int*)(gp));q1=(q2?0xff000000:gu);}return f1;}
