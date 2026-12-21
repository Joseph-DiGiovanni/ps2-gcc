/* Operations with a variable that is zero.  */
/* FLAGS: -O1 */
extern int g ();
long f0(int n){long a=0,b=0;while(n)n=g();return a&b;}
long f1(int n){long a=0,b=0;while(n)n=g();return a|b;}
long f2(int n){long a=0,b=5;while(n)n=g();return a|b;}
int f3(int n){int a=0,b=5;while(n)n=g();return a|b;}
int f4(int n){int a=0,b=5;while(n)n=g();return a-b;}
long f5(int n){long a=0,b=5;while(n)n=g();return a-b;}
long f6(int n){long a=0,b=5;while(n)n=g();return a+b;}
int f7(int n){int a=0,b=5;while(n)n=g();return a+b;}
int f8(int n){int a=0,b=5;while(n)n=g();return b-a;}
int f9(int n){int a=0,b=5;while(n)n=g();return a*b;}
int f10(int n){int a=0,b=5;while(n)n=g();return a/b;}
int f11(int n){int a=0,b=5;while(n)n=g();return a<<b;}
int f12(int n){int a=0,b=5;while(n)n=g();return a>>b;}
int f13(int n){int a=0,b=5;while(n)n=g();return b>>a;}
int f14(int n){int a=0,b=5;while(n)n=g();return a<b;}
int f15(int n){int a=0,b=5;while(n)n=g();return b<a;}
int f16(int n){int a=0,b=5;while(n)n=g();return b==a;}
int f17(int n){int a=0,b=5;while(n)n=g();return ~a;}
int f18(int n){int a=0,b=5;while(n)n=g();return -a;}
long f19(int n){int a=0,b=5;while(n)n=g();return (long)a*b;}
long f20(int n){long a=0,b=5;while(n)n=g();return a*b;}
long f21(int n){long a=0,b=5;while(n)n=g();return a<b;}
int f22(int n){int a=0,b=5;while(n)n=g();return a<b?n:a;}
int f23(int n){int a=0,b=5;while(n)n=g();return ~(a|n);}
