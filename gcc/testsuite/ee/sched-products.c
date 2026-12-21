/* Multiplies with a result in HI and LO.  */
void g(int);int f0(int*p,int a,int b,int c){return a*b+b*c+a*c+a*a;}
void f1(int*p,int a,int b,int c){p[0]=a*b;p[1]=b*c;p[2]=a*c;p[3]=a*a;p[4]=b*b;p[5]=c*c;}
void f2(int*p,int a,int b,int c){p[0]=a*b;p[1]=b*c;p[2]=a*c;p[3]=a+a;p[4]=b+4;p[5]=c+5;}
void f3(int*p,int a,int b,int c){p[0]=a*b;p[1]=b*c;p[2]=a+c;p[3]=a^a;p[4]=b*b;p[5]=c+5;}
void f4(int*p,int a,int b,int c){p[0]=a/b;p[1]=b*c;p[2]=a+c;p[3]=a^a;p[4]=b*b;p[5]=c+5;}
void f5(int*p,int a,int b,int c){p[0]=a/b;p[1]=b/c;p[2]=a+c;p[3]=a^a;p[4]=b*b;p[5]=c+5;}
void f6(long*p,int a,int b,int c){p[0]=(long)a*b;p[1]=(long)b*c;p[2]=a+c;p[3]=(long)c*c;p[4]=b*b;p[5]=c+5;}
void f7(int*p,int a,int b,int c){p[0]=a*b;p[1]=a*7;p[2]=p[7]*c;p[3]=p[8]*a;p[4]=b*p[9];p[5]=c*p[10]+p[11];p[6]=a+3;}
int f8(int*p,int*q,int n){int s=0;while(n--)s+=p[n]*q[n]+p[n+1]*q[n+1]+p[n+2]*q[n+3]+p[4]*q[7];return s;}
void f9(int*p,int a,int b,int c){p[0]=a*b+1;p[1]=b*c+2;p[2]=a*c+3;p[3]=(a+b)*c;p[4]=(b+c)*a+4;p[5]=c*c+b;}
void f10(long*p,int a,int b,int c){p[0]=(long)a*b;p[1]=(long)b*c;p[2]=(long)a*c;p[3]=(long)c*c;p[4]=(long)b*b;p[5]=(long)a*a;}
void f11(long*p,int a,int b,int c){p[0]=(long)a*b;p[1]=(long)b*c;p[2]=a*c;p[3]=c*c;p[4]=b*b;p[5]=a*a;}
void f12(long*p,int a,int b,int c){p[0]=(long)a*b;p[1]=b*c;p[2]=a*c;p[3]=c*c;p[4]=b*b;p[5]=a*a;}
void f13(long*p,int a,int b,int c){p[0]=(long)a*b;p[1]=a^b;p[2]=a*c;p[3]=c+c;p[4]=b*b;p[5]=a+a;}
long f14(int*p,int*q,int n){long s=0;while(n--)s+=(long)p[n]*q[n]+p[n+1]*q[n+1]+(long)p[n+2]*q[n+3]+p[4]*q[7];return s;}
long f15(int a,int b,int c,int d){return (long)a*b+(long)c*d+(long)a*d;}
int f16(int a,int b,int c,int d){return a/12+b/7+c/10+d/100;}
int f17(int*p){return p[0]/12+p[1]/7+p[2]/10+p[3]/100+p[4]*p[5]+p[6]*p[7];}
int f18(int*p){return p[0]%12+p[1]/7+p[2]%10+p[3]*p[4];}
int f19(unsigned*p){return p[0]%12+p[1]/7+p[2]%10+p[3]*p[4];}
int f20(unsigned*p){return p[0]*3+p[1]/7*p[6]+p[2]*p[3]*p[4]+p[5]%3;}
long f21(long*p,int a,int b,int c,int d){p[0]=(long)a*b;p[1]=(long)b*c;p[2]=a/d;p[3]=(long)c*d;return 1;}
long f22(long*p,int a,int b,int c,int d){p[0]=(long)a*b;p[1]=(long)b*c;p[2]=a/d;p[3]=c/d;return 1;}
long f23(long*p,int a,int b,int c,int d){p[0]=(long)a*b+c;p[1]=(long)b*c+d;p[2]=(long)a*c+7;p[3]=a*b;p[4]=a/b;p[5]=c/d;return 1;}
long f24(long*p,int a,int b,int c,int d){long x=(long)a*b,y=(long)b*c,z=(long)a*c;p[0]=x;p[1]=y;p[2]=x+4;p[3]=y+5;p[4]=z;p[5]=x+a;return 1;}
long f25(int*p,int*q,int n){long s=0,u=0;while(n--){s+=((long)p[n]*q[n]+p[n+1]*q[n+1])^((long)p[n+2]*q[n+3]+p[n+4]*q[n+7]);u-=((long)p[n+9]*q[n+9]+p[n+5]*q[n+5])^((long)p[n+6]*q[n+6]+p[n+7]*q[n+8]);}return s^u;}
long f26(int*p,int a,int b,int c,int d){long x=(long)a*b,y=(long)b*c;int z=a*c,w=c*d,v=a*d;p[0]=(x+z)^(y-w);p[1]=v;return 1;}
long f27(int*p,int a,int b,int c,int d){long x=(long)a*b,y=(long)b*c;int z=p[a]*c;p[0]=(x+z)^(y-z);return 1;}
