/* FLAGS: -Os */
/* The accumulator of a madd must be a full register. */
typedef unsigned char u8; typedef unsigned short u16;
int k(); extern int g,h;
void a1(int a,int b,u16*p,int*q){int c=*p,d;do d=(u16)c+a*b,c=d;while(q[0]);*p=d;}
void a2(int a,int b,u16*p,int*q){u16 c=*p;int d;do d=c+a*b,c=d;while(q[0]);*p=d;}
void a3(int a,int b,u16*p,int*q){u16 c=*p;int d;do d=c+a*b,c=d;while(k());*p=d;}
void a4(int a,int b,int*p,int*q){int c=*p;int d;do d=c+a*b,c=d;while(q[0]);*p=d;}
void a5(int a,int b,int*p,int*q){int c=*p;int d;do d=c+a*b,c=d+1;while(q[0]);*p=d;}
void a6(int a,int b,int*p,int*q){int c=*p;int d;do d=c+a*b,c=d+1;while(q[0]);*p=c;}
void a7(int a,int b,u16*p,int*q){u16 c=*p;int d;do d=c+a*b,c=d+1;while(q[0]);*p=c;}
void a8(int a,int b,u16*p,int*q){u16 c=*p;int d;do d=c+a*b,c=d+1;while(q[0]);*p=d;}
void a9(int a,int b,u16 c,int*p,int*q){int d;if(k()) c=g; d=c+a*b,c=d;if(q[0])k(c);*p=d;}
void b1(int a,int b,u8 c,int*p,int*q){int d;if(k()) c=g; d=c+a*b,c=d;if(q[0])k(c);*p=d;}
void b2(int a,int b,int c,int*p,int*q){int d;if(k()) c=g; d=c+a*b;if(q[0])k(c);*p=d;}
void b3(int a,int*b,u16*p,int n){do *p+=a*b[1];while(b[0]);}
void b4(int a,int*b,u8*p,int n){do *p+=a*n;while(b[0]);}
void b5(int a,int*b,u16*p,int n){do *p+=a*n;while(b[0]);}
