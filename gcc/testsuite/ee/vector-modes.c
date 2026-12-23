/* FLAGS: -O2 */
/* The moves, arguments, returns and saves of the vector modes and TImode. */
typedef int v0 __attribute__((mode(V16QI)));
v0 v0_id(v0 a){return a;}
v0 v0_2(v0 a,v0 b){return b;}
v0 v0_ld(v0*p){return p[1];}
void v0_st(v0*p,v0 a){p[1]=a;}
void v0_cp(v0*p,v0*q){p[1]=q[2];}
v0 v0_g;
v0 v0_lg(){return v0_g;}
void v0_sg(v0 a){v0_g=a;}
extern void v0_u();
int v0_call(int a,int b,int c,int d,int e,int f,int g,v0 h,v0 i){v0_u(1,h,2,i,a,b,c,d);return a;}
v0 v0_keep(v0 a,int n){v0 b=a;while(n--)v0_u();return b;}
int v0_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v0 v0_asm(v0 a,v0 b){v0 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv0{int x;v0 y;int z;};
int v0_sz=sizeof(struct sv0), v0_al=__alignof__(v0);
struct sv0 v0_cs(struct sv0*p){return *p;}
v0 v0_f(struct sv0*p,int i){return i?p[i].y:p->y;}
typedef int v1 __attribute__((mode(V8HI)));
v1 v1_id(v1 a){return a;}
v1 v1_2(v1 a,v1 b){return b;}
v1 v1_ld(v1*p){return p[1];}
void v1_st(v1*p,v1 a){p[1]=a;}
void v1_cp(v1*p,v1*q){p[1]=q[2];}
v1 v1_g;
v1 v1_lg(){return v1_g;}
void v1_sg(v1 a){v1_g=a;}
extern void v1_u();
int v1_call(int a,int b,int c,int d,int e,int f,int g,v1 h,v1 i){v1_u(1,h,2,i,a,b,c,d);return a;}
v1 v1_keep(v1 a,int n){v1 b=a;while(n--)v1_u();return b;}
int v1_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v1 v1_asm(v1 a,v1 b){v1 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv1{int x;v1 y;int z;};
int v1_sz=sizeof(struct sv1), v1_al=__alignof__(v1);
struct sv1 v1_cs(struct sv1*p){return *p;}
v1 v1_f(struct sv1*p,int i){return i?p[i].y:p->y;}
typedef int v2 __attribute__((mode(V4SI)));
v2 v2_id(v2 a){return a;}
v2 v2_2(v2 a,v2 b){return b;}
v2 v2_ld(v2*p){return p[1];}
void v2_st(v2*p,v2 a){p[1]=a;}
void v2_cp(v2*p,v2*q){p[1]=q[2];}
v2 v2_g;
v2 v2_lg(){return v2_g;}
void v2_sg(v2 a){v2_g=a;}
extern void v2_u();
int v2_call(int a,int b,int c,int d,int e,int f,int g,v2 h,v2 i){v2_u(1,h,2,i,a,b,c,d);return a;}
v2 v2_keep(v2 a,int n){v2 b=a;while(n--)v2_u();return b;}
int v2_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v2 v2_asm(v2 a,v2 b){v2 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv2{int x;v2 y;int z;};
int v2_sz=sizeof(struct sv2), v2_al=__alignof__(v2);
struct sv2 v2_cs(struct sv2*p){return *p;}
v2 v2_f(struct sv2*p,int i){return i?p[i].y:p->y;}
typedef int v3 __attribute__((mode(V2DI)));
v3 v3_id(v3 a){return a;}
v3 v3_2(v3 a,v3 b){return b;}
v3 v3_ld(v3*p){return p[1];}
void v3_st(v3*p,v3 a){p[1]=a;}
void v3_cp(v3*p,v3*q){p[1]=q[2];}
v3 v3_g;
v3 v3_lg(){return v3_g;}
void v3_sg(v3 a){v3_g=a;}
extern void v3_u();
int v3_call(int a,int b,int c,int d,int e,int f,int g,v3 h,v3 i){v3_u(1,h,2,i,a,b,c,d);return a;}
v3 v3_keep(v3 a,int n){v3 b=a;while(n--)v3_u();return b;}
int v3_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v3 v3_asm(v3 a,v3 b){v3 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv3{int x;v3 y;int z;};
int v3_sz=sizeof(struct sv3), v3_al=__alignof__(v3);
struct sv3 v3_cs(struct sv3*p){return *p;}
v3 v3_f(struct sv3*p,int i){return i?p[i].y:p->y;}
typedef int v4 __attribute__((mode(V2SI)));
v4 v4_id(v4 a){return a;}
v4 v4_2(v4 a,v4 b){return b;}
v4 v4_ld(v4*p){return p[1];}
void v4_st(v4*p,v4 a){p[1]=a;}
void v4_cp(v4*p,v4*q){p[1]=q[2];}
v4 v4_g;
v4 v4_lg(){return v4_g;}
void v4_sg(v4 a){v4_g=a;}
extern void v4_u();
int v4_call(int a,int b,int c,int d,int e,int f,int g,v4 h,v4 i){v4_u(1,h,2,i,a,b,c,d);return a;}
v4 v4_keep(v4 a,int n){v4 b=a;while(n--)v4_u();return b;}
int v4_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v4 v4_asm(v4 a,v4 b){v4 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv4{int x;v4 y;int z;};
int v4_sz=sizeof(struct sv4), v4_al=__alignof__(v4);
struct sv4 v4_cs(struct sv4*p){return *p;}
v4 v4_f(struct sv4*p,int i){return i?p[i].y:p->y;}
typedef int v5 __attribute__((mode(TI)));
v5 v5_id(v5 a){return a;}
v5 v5_2(v5 a,v5 b){return b;}
v5 v5_ld(v5*p){return p[1];}
void v5_st(v5*p,v5 a){p[1]=a;}
void v5_cp(v5*p,v5*q){p[1]=q[2];}
v5 v5_g;
v5 v5_lg(){return v5_g;}
void v5_sg(v5 a){v5_g=a;}
extern void v5_u();
int v5_call(int a,int b,int c,int d,int e,int f,int g,v5 h,v5 i){v5_u(1,h,2,i,a,b,c,d);return a;}
v5 v5_keep(v5 a,int n){v5 b=a;while(n--)v5_u();return b;}
int v5_va(int n,...){char*p=__builtin_next_arg(n);return *(int*)p;}
v5 v5_asm(v5 a,v5 b){v5 r;asm("paddw %0,%1,%2":"=r"(r):"r"(a),"r"(b));return r;}
struct sv5{int x;v5 y;int z;};
int v5_sz=sizeof(struct sv5), v5_al=__alignof__(v5);
struct sv5 v5_cs(struct sv5*p){return *p;}
v5 v5_f(struct sv5*p,int i){return i?p[i].y:p->y;}

extern v0 v0_a[],v0_b[100];
v0 v0_z1(int i){return v0_a[i];}
v0 v0_z2(int i){return v0_b[3];}
void v0_z3(int i,v0 x){ v0_b[3]=v0_a[i]; v0_b[i]=x;}
void v0_z4(int i,v0*x){ int k; for(k=0;k<i;k++) x[k]=v0_b[k];}
v0 v0_z5(float f,v0 a,double d,v0 b,int c,v0 e,v0 g,v0 h,int j,v0 k,v0 l){ v0_u(f,l); return k;}
v0 v0_z6(v0 a){ volatile v0 c=a; v0_u(&c); return c;}
v0 v0_z7(int n,...){ return *(v0*)__builtin_next_arg(n);}
v0 v0_z8(v0 a,v0 b,int c){ return c?a:b;}
v0 v0_z9(v0*p,int c){ v0 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v0_u(t); return v0_z8(t,p[2],c);}
union uv0{v0 y;int i[4];long l[2];};
int v0_y1(v0 a){union uv0 u;u.y=a;return u.i[1];}
long v0_y2(v0 a){union uv0 u;u.y=a;return u.l[1];}
v0 v0_y3(long a,long b){union uv0 u;u.l[0]=a;u.l[1]=b;return u.y;}
v0 v0_y4(int n){v0 a[20];v0_u(a);return a[n];}
v0 v0_y5(v0 a,v0 b,v0 c,v0 d){v0_u();v0_u(a,b);v0_u(c,d);v0_u(b,d);return a;}

extern v1 v1_a[],v1_b[100];
v1 v1_z1(int i){return v1_a[i];}
v1 v1_z2(int i){return v1_b[3];}
void v1_z3(int i,v1 x){ v1_b[3]=v1_a[i]; v1_b[i]=x;}
void v1_z4(int i,v1*x){ int k; for(k=0;k<i;k++) x[k]=v1_b[k];}
v1 v1_z5(float f,v1 a,double d,v1 b,int c,v1 e,v1 g,v1 h,int j,v1 k,v1 l){ v1_u(f,l); return k;}
v1 v1_z6(v1 a){ volatile v1 c=a; v1_u(&c); return c;}
v1 v1_z7(int n,...){ return *(v1*)__builtin_next_arg(n);}
v1 v1_z8(v1 a,v1 b,int c){ return c?a:b;}
v1 v1_z9(v1*p,int c){ v1 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v1_u(t); return v1_z8(t,p[2],c);}
union uv1{v1 y;int i[4];long l[2];};
int v1_y1(v1 a){union uv1 u;u.y=a;return u.i[1];}
long v1_y2(v1 a){union uv1 u;u.y=a;return u.l[1];}
v1 v1_y3(long a,long b){union uv1 u;u.l[0]=a;u.l[1]=b;return u.y;}
v1 v1_y4(int n){v1 a[20];v1_u(a);return a[n];}
v1 v1_y5(v1 a,v1 b,v1 c,v1 d){v1_u();v1_u(a,b);v1_u(c,d);v1_u(b,d);return a;}

extern v2 v2_a[],v2_b[100];
v2 v2_z1(int i){return v2_a[i];}
v2 v2_z2(int i){return v2_b[3];}
void v2_z3(int i,v2 x){ v2_b[3]=v2_a[i]; v2_b[i]=x;}
void v2_z4(int i,v2*x){ int k; for(k=0;k<i;k++) x[k]=v2_b[k];}
v2 v2_z5(float f,v2 a,double d,v2 b,int c,v2 e,v2 g,v2 h,int j,v2 k,v2 l){ v2_u(f,l); return k;}
v2 v2_z6(v2 a){ volatile v2 c=a; v2_u(&c); return c;}
v2 v2_z7(int n,...){ return *(v2*)__builtin_next_arg(n);}
v2 v2_z8(v2 a,v2 b,int c){ return c?a:b;}
v2 v2_z9(v2*p,int c){ v2 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v2_u(t); return v2_z8(t,p[2],c);}
union uv2{v2 y;int i[4];long l[2];};
int v2_y1(v2 a){union uv2 u;u.y=a;return u.i[1];}
long v2_y2(v2 a){union uv2 u;u.y=a;return u.l[1];}
v2 v2_y3(long a,long b){union uv2 u;u.l[0]=a;u.l[1]=b;return u.y;}
v2 v2_y4(int n){v2 a[20];v2_u(a);return a[n];}
v2 v2_y5(v2 a,v2 b,v2 c,v2 d){v2_u();v2_u(a,b);v2_u(c,d);v2_u(b,d);return a;}

extern v3 v3_a[],v3_b[100];
v3 v3_z1(int i){return v3_a[i];}
v3 v3_z2(int i){return v3_b[3];}
void v3_z3(int i,v3 x){ v3_b[3]=v3_a[i]; v3_b[i]=x;}
void v3_z4(int i,v3*x){ int k; for(k=0;k<i;k++) x[k]=v3_b[k];}
v3 v3_z5(float f,v3 a,double d,v3 b,int c,v3 e,v3 g,v3 h,int j,v3 k,v3 l){ v3_u(f,l); return k;}
v3 v3_z6(v3 a){ volatile v3 c=a; v3_u(&c); return c;}
v3 v3_z7(int n,...){ return *(v3*)__builtin_next_arg(n);}
v3 v3_z8(v3 a,v3 b,int c){ return c?a:b;}
v3 v3_z9(v3*p,int c){ v3 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v3_u(t); return v3_z8(t,p[2],c);}
union uv3{v3 y;int i[4];long l[2];};
int v3_y1(v3 a){union uv3 u;u.y=a;return u.i[1];}
long v3_y2(v3 a){union uv3 u;u.y=a;return u.l[1];}
v3 v3_y3(long a,long b){union uv3 u;u.l[0]=a;u.l[1]=b;return u.y;}
v3 v3_y4(int n){v3 a[20];v3_u(a);return a[n];}
v3 v3_y5(v3 a,v3 b,v3 c,v3 d){v3_u();v3_u(a,b);v3_u(c,d);v3_u(b,d);return a;}

extern v4 v4_a[],v4_b[100];
v4 v4_z1(int i){return v4_a[i];}
v4 v4_z2(int i){return v4_b[3];}
void v4_z3(int i,v4 x){ v4_b[3]=v4_a[i]; v4_b[i]=x;}
void v4_z4(int i,v4*x){ int k; for(k=0;k<i;k++) x[k]=v4_b[k];}
v4 v4_z5(float f,v4 a,double d,v4 b,int c,v4 e,v4 g,v4 h,int j,v4 k,v4 l){ v4_u(f,l); return k;}
v4 v4_z6(v4 a){ volatile v4 c=a; v4_u(&c); return c;}
v4 v4_z7(int n,...){ return *(v4*)__builtin_next_arg(n);}
v4 v4_z8(v4 a,v4 b,int c){ return c?a:b;}
v4 v4_z9(v4*p,int c){ v4 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v4_u(t); return v4_z8(t,p[2],c);}
union uv4{v4 y;int i[4];long l[2];};
int v4_y1(v4 a){union uv4 u;u.y=a;return u.i[1];}
long v4_y2(v4 a){union uv4 u;u.y=a;return u.l[1];}
v4 v4_y3(long a,long b){union uv4 u;u.l[0]=a;u.l[1]=b;return u.y;}
v4 v4_y4(int n){v4 a[20];v4_u(a);return a[n];}
v4 v4_y5(v4 a,v4 b,v4 c,v4 d){v4_u();v4_u(a,b);v4_u(c,d);v4_u(b,d);return a;}

extern v5 v5_a[],v5_b[100];
v5 v5_z1(int i){return v5_a[i];}
v5 v5_z2(int i){return v5_b[3];}
void v5_z3(int i,v5 x){ v5_b[3]=v5_a[i]; v5_b[i]=x;}
void v5_z4(int i,v5*x){ int k; for(k=0;k<i;k++) x[k]=v5_b[k];}
v5 v5_z5(float f,v5 a,double d,v5 b,int c,v5 e,v5 g,v5 h,int j,v5 k,v5 l){ v5_u(f,l); return k;}
v5 v5_z6(v5 a){ volatile v5 c=a; v5_u(&c); return c;}
v5 v5_z7(int n,...){ return *(v5*)__builtin_next_arg(n);}
v5 v5_z8(v5 a,v5 b,int c){ return c?a:b;}
v5 v5_z9(v5*p,int c){ v5 t=p[0]; p[0]=p[1]; p[1]=t; if(c) v5_u(t); return v5_z8(t,p[2],c);}
union uv5{v5 y;int i[4];long l[2];};
int v5_y1(v5 a){union uv5 u;u.y=a;return u.i[1];}
long v5_y2(v5 a){union uv5 u;u.y=a;return u.l[1];}
v5 v5_y3(long a,long b){union uv5 u;u.l[0]=a;u.l[1]=b;return u.y;}
v5 v5_y4(int n){v5 a[20];v5_u(a);return a[n];}
v5 v5_y5(v5 a,v5 b,v5 c,v5 d){v5_u();v5_u(a,b);v5_u(c,d);v5_u(b,d);return a;}
