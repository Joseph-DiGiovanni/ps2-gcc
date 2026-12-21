/* Sums that move into the arms of a conditional.  */
extern int g ();
unsigned f0(int i1,unsigned i3,int x){return (x-i1)+(i3?i3-i1:0);}
unsigned gu;void f1(int i1,unsigned i3,int x){gu=(x-i1)+(i3?i3-i1:0);}
int f2(int i1,unsigned i3,int x){return (x-i1)+(i3?i3-i1:0);}
int f3(int i1,unsigned i3,unsigned x){return (x-i1)+(i3?i3-i1:0);}
unsigned f4(int i1,int i3,int x){return (x-i1)+(i3?i3-i1:0);}
unsigned f5(int i1,int i3,unsigned x){return x+(i3?i3-i1:0);}
unsigned f6(int i1,int i3,int x){return x+(i3?i3-i1:0);}
unsigned f7(int i1,unsigned i3,int x){return x+(i3?i3-i1:0);}
int f8(int i1,unsigned i3,int x){return i3?i3-i1+x:x;}
int f9(int i1,unsigned i3,int x){return i3?x+i3:x;}
int f10(int i1,unsigned i3,int x){return i3?(int)(x+i3):x;}
int f11(int i1,unsigned i3,int x){int r;if(i3)r=x+i3;else r=x;return r;}
int f12(int i1,unsigned i3,int x){return i3?(unsigned)(x*i1)+i1:x*i1;}
int f13(int i1,unsigned i3,int x){return i3?(unsigned)(x*i1)*3:x*i1;}
int f14(int i1,unsigned i3,int x){return i3?-(unsigned)(x*i1):x*i1;}
int f15(int i1,unsigned i3,int x){return i3?x*i1:(unsigned)(x*i1)^i3;}
int f16(int i1,unsigned i3,int x){return ((unsigned)(x*i1))-(x*i1);}
int f17(int i1,unsigned i3,int x){return ((unsigned)(x*i1))==(x*i1);}
int f18(int i1,unsigned i3,int x){return i3?(int)((unsigned)(x*i1)+i1):x*i1;}
long f19(int i1,unsigned i3,int x){return i3?(int)((unsigned)(x*i1)+i1):x*i1;}
