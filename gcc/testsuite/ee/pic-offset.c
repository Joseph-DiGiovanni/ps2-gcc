/* Large offsets in position independent code.  */
/* FLAGS: -O2 -fPIC */
extern int a[];int f0(void){return a[40000];}
extern int a[];int*f1(void){return &a[40000];}
extern int a[];int f2(int i){return a[i+40000];}
extern int a[];void f3(int i){a[40001]=i;a[40000]=3;}
extern long a[];void f4(int i){a[40001]=i;}
extern float a[];float f5(int i){return a[-40001];}
extern char a[];int f6(int i){return a[40001];}
extern struct{char c[100000];int x,y;}s;int f7(int i){g(&s.x);return s.x+s.y;}
extern int a[];int f8(void){return a[4];}
static int a[90000];int f9(void){return a[80000]+g(a);}
