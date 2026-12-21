/* FLAGS: -O2 */
/* A product added to a conditional value. */
extern int gi;
int f1(int q,int i,int k){return (q<5?i:0)+k*k;}
int f2(int q,int i,int k){return (q>=5?0:i)+k*k;}
int f3(int q,int i,int k){return (q<5?i:0)+k;}
int f4(int q,int i,int k){return (q<5?i:0)+(q>k?q:i);}
int f5(int q,int i,int k){int t=k*k;gi=t;return (q<5?i:0)+t;}
int f6(int q,int i,int k){return (q<5)*i+k*k;}
int f7(int q,int i,int k){return k*k+(q>=5?0:i);}
int f8(int q,int i,int k){return k*k-(q>=5?0:i);}
int f9(int q,int i,int k){if(q>=5)i=0;return k*k+i;}
int g1(int q,int i,int k){q=(q>=5?0:i)+k*k;gi=q;return q;}
int h1(int a,int b,int c,int d){return a*b+c*d;}
int h2(int a,int b,int c,int d){return a*b-c*d;}
int h3(int a,int b,int c,int d,int e){return a*b+c*d+e;}
int h4(int a,int b,int c,int d,int e){return a*b+c+d*e;}
long h5(int a,int b,int c,int d){return (long)a*b+(long)c*d;}
long h6(int q,int i,int k){return (q<5?(long)i:0l)+(long)k*k;}
long h7(int q,int i,int k){return (q<5)*(long)i+(long)k*k;}
float h8(int q,float i,float k){return (q<5?i:0.0f)+k*k;}
int h9(int q,int i,int k){return (q<5?i:0)+k*k+q*i;}
int i1(int q,int i,int k){return (q?i:0)+k*k;}
int i2(int q,int i,int k){return (q==3?i:0)+k*7;}
int i3(int q,int i,int k){return (q<5?i+k*k:k*k);}
int i4(int q,int i,int k){return (q<5?i-k*k:-(k*k));}
unsigned i5(unsigned q,unsigned i,unsigned k){return (q<5?i:0)+k*k;}
int i6(int q,int i,int k){return (q<5?i:0)-k*k;}
