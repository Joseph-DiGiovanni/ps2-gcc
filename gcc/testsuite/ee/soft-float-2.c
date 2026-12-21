/* Values of type float in general registers.  */
/* FLAGS: -O2 -msoft-float */
float f0(void){return 0.45f;}
float f1(void){return 1.0f;}
void f2(float *p){*p=0.45f;}
float f3(float x){return x*0.45f;}
float f4(float x){return x*2.0f+0.45f;}
double f5(double x){return x*0.45;}
int g();float f6(float x){g(0.45f);return 0.45f;}
float f7(float x,int n){float s=0;while(n--)s+=x*0.45f;return s;}
float f8(float x){return x<0.45f?x:0.45f;}
float f9(float x){return -x;}
float f10(float x){return x<0?-x:x;}
float f11(int x){return x;}
int f12(float x){return x;}
double f13(float x){return x;}
float f14(float *x,float y){return x[0]*y+x[1]*y;}
