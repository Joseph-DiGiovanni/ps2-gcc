/* Insns after a scheduling barrier.  */
typedef unsigned char u8; typedef unsigned short u16; typedef unsigned int u32; typedef unsigned long u64; typedef long s64;
struct P{short x,y;}; struct V{float x,y,z;}; struct Q{float v[4];}; struct F{unsigned a:3,b:7,c:12; int d:9; unsigned e:1; u64 f:40,g:24;};
union U{int i;float f;u8 b[4];u16 h[2];}; struct N{struct N*next,*prev;int k;u8 t;short s;float w;s64 l;struct V v;union U u;struct F f;struct P p[3];char nm[10];int (*fn)(int,int);};
extern int gi,ga[]; extern u32 gu,gua[32]; extern float gf,gfa[8]; extern double gd; extern short gs; extern u8 gb,gba[]; extern s64 gl,gla[4]; extern u64 gul; extern struct N gn,*gp,gna[4]; extern char gstr[]; static int si; static float sf=1.5f; static struct N sn; static const int ctab[8]={1,5,9,22,-3,4,100,7}; static u16 sh[20];
extern int e0(void),e1(int),e2(int,int),e3(int,void*,float); extern float ef(float),eg(float,float); extern double ed(double); extern s64 el(s64); extern void ev(void*,...); extern struct V eV(struct V,float); extern struct N*eN(struct N*); extern u8 eb(u8); extern struct Q eQ(struct Q*);
float f9(int i0,struct N* p1,struct N* p2,u8 i3,float f4,double d5,signed char i6,u16 i7,int i8){int i9=0;char i10=0;float f11=0;struct N* p12=0;u64 l13=0;int q1; p12->v=(&gn)->v;while(p12){i6=i7;i10=i7;p12=p12->next;}l13=(u64)(u32)(--i7);q1=0;do{i0=--i7;l13=((!(i6<=i8)?0xffL:(l13&l13))|++i6);(&(&gn)->v.x)[*(int*)(p12)]/=f4;q1++;}while(q1<100);return gfa[(int)l13&7];}

