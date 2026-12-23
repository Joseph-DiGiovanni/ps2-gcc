/* FLAGS: -O1 */
/* A product that an insn before its use must not take over. */
extern int gi; extern void g(long); extern void gg(int); extern long gl; typedef unsigned long ul;extern double gd; extern float gf;
double a1(double d,int n){long l;l=-3l*n;gi++;return d+l;}
void a2(int n){long l;l=-3l*n;gi++;g(l);}
void a3(int n){long l;l=-3l*n;g(l);}
void a4(int n,int m){long l;l=(long)m*n;gi++;g(l);}
void a5(int n,int m){long l;l=(ul)(unsigned)m*(unsigned)n;gi++;g(l);}
void a6(int n,int m){int l;l=m*n;gi++;gg(l);}
long a7(int n,int m){long l;l=(long)m*n;gi++;return l;}
double a8(int n,int m){long l;l=(long)m*n;gi++;return l;}
float a9(int n,int m){long l;l=(long)m*n;gi++;return l;}
double b1(int n,int m){int l;l=m/n;gi++;return gd/l;}
double b2(double x,int n,int m){long l;l=(long)m*n;gi++;return x*l;}
double b3(double x,int n,int m){long l;l=(ul)(unsigned)m*(unsigned)n;gi++;return x*l;}
double b4(double x,int n,int m){long l;l=(long)m+n;gi++;return x*l;}
double b5(double x,long n,long m){long l;l=m+n;gi++;return x*l;}
double b6(double x,long n,long m){long l;l=(long)m*n;return x*l;}
double b7(double x,int n,int m){long l;l=(long)m*n;return x*l;}
double b8(int n,int m){return (double)((long)m*n);}
long b9(int n,int m,long x){return ((long)m*n)/x;}
long c1(int n,int m,long x){return ((long)m*n)*x;}
long c2(int n,int m,long x){long l=(long)m*n;gi++;return l%x;}
