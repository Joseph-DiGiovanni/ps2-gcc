/* FLAGS: -O2 */
/* Two stores to a volatile object stay two. */
extern volatile int vv; extern int gi,gj,ga[];
void f1(int*p,int i){vv=i;if(p){vv=i;}gi=2;}
void f2(int*p,int i){gi=i;if(p){gi=i;}gj=2;}
void f3(int*p,int i){vv=i;if(p){vv=3;}gi=2;}
void f4(int*p,int i){if(p){vv=3;}else{vv=3;}gi=2;}
void f5(int*p,int i){if(p){vv=i;}gi=2;}
int f6(int*p,int i){i=vv;if(p){i=vv;}return i;}
void f7(volatile int*p,int i){*p=i;if(i){*p=i;}gi=2;}
