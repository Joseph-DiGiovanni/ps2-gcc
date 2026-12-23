/* FLAGS: -O2 -fno-delay-postincrement */
/* The old value is saved before the increment. */
int g(int);
int a1(int*p){int x=*p++; return x+g(*p);}
int *a2(int*p){int*q=p++; g(*q); return p;}
int a3(int i){int j=i++; return j*i;}
int a4(int*p,int n){int s=0; while(n--) s+=*p++; return s;}
void a5(char*d,char*s){while((*d++=*s++));}
int a6(int*p){return g(*p++)+*p;}
int a7(int i){return g(i++)+i;}
int a8(int*p){ if(*p++==3) return *p; return 0;}
int a9(int**p){ return *(*p)++;}
struct S{int a;int*q;}; int b1(struct S*s){ return *s->q++ + s->a++;}
int b2(int i,int*a){ a[i++]=i; return i;}
int b3(int i,int*a){ a[i--]=5; return i;}
int b4(short i,int*a){ a[i++]=i; return i;}
void b5(int*p,int n){for(;n--;)*p++=0;}
int b6(int*p){ return (*p++,*p);}
