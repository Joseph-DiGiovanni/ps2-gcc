// FLAGS: -O2
// The upper halves of registers saved whole have unwind columns.
typedef int ti __attribute__((mode(TI)));
extern void k(float); extern ti kt(ti);extern int ki(int);
float f1(float a,float b){k(a);k(b);return a+b;}
ti f2(ti a,ti b,int c){a=kt(a);if(c)kt(b);return a;}
int f3(int a,int b,int c){a=ki(a);if(c)ki(b);return a;}
ti f4(ti a,ti b,int c,float d){a=kt(a);if(c)kt(b);k(d);return a;}
ti f5(ti a,ti b,int c,float d,int e){asm("#":::"$16","$17","$18","$19");a=kt(a);if(c)kt(b);k(d);return a;}
