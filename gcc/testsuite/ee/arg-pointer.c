/* FLAGS: -O1 */
/* The address of an argument on the stack takes one insn. */
char*g(); void k(char*);
int f1(int a,...){ char*p=__builtin_next_arg(a); return *(int*)p; }
int f2(int a,int b,int c,int d,int e,int f,int h,int i,int j,...){ char*p=__builtin_next_arg(j); k(p); return *(int*)p; }
int f3(int a,int b,int c,int d,int e,int f,int h,int i,int j){ k((char*)&j); return j; }
struct S{int a[9];}; int f4(struct S s){ k((char*)&s); return s.a[1]; }
int f5(int a,...){ char*p=(char*)__builtin_next_arg(a)-56; k(p); return *(int*)p; }
int f6(int a,...){ char*p=(char*)__builtin_next_arg(a)-56; char b[40000]; k(b); k(p); return *(int*)p; }
