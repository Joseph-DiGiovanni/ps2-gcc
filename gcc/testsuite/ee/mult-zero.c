/* FLAGS: -O1 -ffixed-16 -ffixed-17 -ffixed-18 -ffixed-19 -ffixed-20 -ffixed-21 -ffixed-22 -ffixed-23 -ffixed-30 */
/* Zero as an operand in case of a lack of registers. */
extern long gl,gla[];extern int gi,gj;extern unsigned gu;extern double gd;extern int e(int);
int f1(int n,int m){int i=0;while(n){if(n&4)gl=(long)i*m;n=e(n);}return i;}
int f2(int n,int m){int i=0;while(n){if(n&4)gl=(long)m*i;n=e(n);}return i;}
int f3(int n,int m){int i=0;while(n){if(n&4)gj=i*m;n=e(n);}return i;}
int f4(int n,int m){int i=0;while(n){if(n&4)gj=m*i;n=e(n);}return i;}
int f5(int n,int m){int i=0;while(n){if(n&4)gj=i/m;n=e(n);}return i;}
int f6(int n,int m){int i=0;while(n){if(n&4)gj=m/i;n=e(n);}return i;}
int f7(int n,int m){unsigned i=0;while(n){if(n&4)gl=(unsigned long)i*(unsigned)m;n=e(n);}return i;}
int f8(int n,int m){int i=0;while(n){if(n&4)gj=gi+m*i;n=e(n);}return i;}
int f9(int n,int m){int i=0;while(n){if(n&4)gl=gl+(long)m*i;n=e(n);}return i;}
int g1(int n,unsigned m){unsigned i=0;while(n){if(n&4)gu=i%m;n=e(n);}return i;}
int g2(int n,int m){int i=0;while(n){if(n&4)gl=-3l*i;n=e(n);}return i;}
int g3(int n,int m){int i=0;while(n){if(n&4)gl=(long)i*i;n=e(n);}return i;}
int g4(int n,int m){int i=0;while(n){if(n&4)gj=i*-3+gi;n=e(n);}return i;}
int g5(int n,int m){int i=0;while(n){if(n&4)gj=i+gi;n=e(n);}return i;}
int g6(int n,int m){int i=0;while(n){if(n&4)gj=m-i;n=e(n);}return i;}
int g7(int n,int m){int i=0;while(n){if(n&4)gj=m^i;n=e(n);}return i;}
int g8(int n,int m){int i=0;while(n){if(n&4)gj=i<<m;n=e(n);}return i;}
int g9(int n,int m){int i=0;while(n){if(n&4)gj=i<m;n=e(n);}return i;}
int h1(int n,int m){int i=0;while(n){if(n&4)gj=m<i;n=e(n);}return i;}
int h2(int n,int m){long i=0;while(n){if(n&4)gl=i-gl;n=e(n);}return i;}
int h3(int n,int m){long i=0;while(n){if(n&4)gl=i&gl;n=e(n);}return i;}
