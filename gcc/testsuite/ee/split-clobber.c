/* A multiply-add that the combiner splits.  */
/* FLAGS: -O1 */
float f0(float a,short w){return (w+2.0f)*a;}
float f1(float a,int*w){return (*w+2.0f)*a;}
float f2(float a,int w){return (w+1.0f)*a;}
float f3(float a,int w,float b){return (w+b)*a;}
float f4(float a,int w,float b){return w*b+a;}
float f5(float a,int w,float b){float z=w;return (z+2.0f)*a+z;}
float f6(float a,int w,float b){return (a+2.0f)*w;}
float f7(float a,int w,float b){return (g()+2.0f)*w;}
float f8(float a,int w,float b){return (w+2.0f)*(w+2.0f);}
float h();float f9(float a,int w,float b){return (h()+2.0f)*a;}
float f10(float a,float*w){return (*w+2.0f)*a;}
float f11(float a,float*w){return (*w*w[1]+2.0f)*a;}
float f12(float a,float*w){return (w[1]*a+2.0f)*a;}
float __builtin_fabsf(float);float f13(float a,float w){return (__builtin_fabsf(w)+2.0f)*a;}
