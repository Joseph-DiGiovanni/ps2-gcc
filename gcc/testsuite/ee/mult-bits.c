/* FLAGS: -O2 */
/* Operands of word products that are simplified for the bits in use. */
typedef unsigned long u64;
int a1(int x,int a){ return (-x*a)&1; }
int a2(int x,int a){ return (-x+a)&1; }
int a3(int x,int a){ return (-x)&1; }
int a4(int x,int a){ return (x*(a|2))&1; }
long a5(int x,int a){ return (long)((-x*a)&1)<<32; }
long a6(int x,int a){ return (long)(((long)(x*(short)a))&0xffff)<<32; }
struct S{ long p; unsigned lo; int b:1; int c:3; unsigned d:1; } ;
void b1(struct S*s,int x,int a){ s->b=-x*a; }
void b2(struct S*s,int x,int a){ s->c=-x*a; }
void b3(struct S*s,int x,int a){ s->d=-x*a; }
void b4(struct S*s,int x,int a){ s->b=-x+a; }
void b5(struct S*s,int x,int a){ s->b=-x; }
void b6(struct S*s,int x,int a){ s->b=x*(a|2); }
void b7(struct S*s,int x,int a){ s->c=x*(short)a; }
void b8(struct S*s,int x,int a){ s->c=x*(a|0x80); }
void b9(struct S*s,int x,int a){ s->b=(x*a)*3; }
int c1(int x,int a){ return x*(short)a & 0xff; }
int c2(int x,int a){ return x*(a|0x100) & 0xff; }
int c3(int x,int a){ return x*(a&0xff) & 0xff; }
unsigned char c4(int x,int a){ return x*(short)a; }
int c5(int x,int a){ return (x*a)<<24; }
