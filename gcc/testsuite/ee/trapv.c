/* FLAGS: -O2 -ftrapv */
int f1 (int a,int b){return a+b;}
int f2 (int a,int b){return a-b;}
int f3 (int a,int b){return a*b;}
int f4 (int a){return -a;}
int f5 (int a){return a<0?-a:a;}
int f6 (int a){return __builtin_abs(a);}
int f7 (int a){return a+1;}
int f8 (int a){return a-1;}
int f9 (int a){return a+100000;}
int f10 (int a){return a-100000;}
int f11 (int a){return a*4;}
int f12 (int a){return a*7;}
int f13 (int a){return a/7;}
int f14 (int a){return a%4;}
int f15 (int a){return a++;}
int f16 (int *a){return ++*a;}
int f17 (int *a,int i){return a[i];}
int f18 (int *a,int i){return a[i+1];}
int f19 (int *a){a[3]+=5; return a[4]-=6;}
long f20 (long a,long b){return a+b;}
long f21 (long a,long b){return a-b;}
long f22 (long a,long b){return a*b;}
long f23 (long a){return -a;}
long f24 (long a){return a<0?-a:a;}
long f25 (long a){return __builtin_labs(a);}
long f26 (long a){return a+1;}
long f27 (long a){return a+100000;}
long f28 (long a){return a-100000;}
short f29 (short a,short b){return a+b;}
char f30 (char a,char b){return a-b;}
