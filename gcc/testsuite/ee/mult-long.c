/* FLAGS: -O2 */
/* Doubleword multiplications. */
extern long gl,gm;
long f1(){return gl*gm;}
long f2(long a){return gl*a;}
long f3(long a){return a*gl;}
long f4(long a,long b){return a*b;}
long f5(long a){return a*a;}
long f6(int a,long b){return a*b;}
long f7(int a,long b){return b*a;}
long f8(long a){return a*12345;}
long f9(long a){return (a+1)*gl;}
long g1(long a){return (a+1)*(a+2);}
long g2(int a){return a*0x123456789l;}
long g3(){return gl*gl;}
long g4(int a){return a*gl;}
long g5(int *a){return a[0]*gl;}
long g6(int *a){return a[0]*(long)a[1];}
long g7(){return gl/gm;}
int g8(long a,int b){return a*b;}
