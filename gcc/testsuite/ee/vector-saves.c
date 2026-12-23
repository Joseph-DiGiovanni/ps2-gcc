/* FLAGS: -O2 */
/* A register saved whole is saved in the mode in which it is first set. */
typedef int v4 __attribute__((mode(V4SI))); typedef int v8 __attribute__((mode(V8HI))); typedef int ti __attribute__((mode(TI)));
void k();
void a1(ti*p,v4*q){ {register ti a asm("$16")=p[0]; asm("#%0"::"r"(a));} k(); {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} k();}
void a2(ti*p,v4*q){ {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} k();{register ti a asm("$16")=p[0]; asm("#%0"::"r"(a));} k(); }
void a3(v8*p,v4*q){ {register v8 a asm("$16")=p[0]; asm("#%0"::"r"(a));} k(); {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} k();}
void a4(v8*p,v4*q){ {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} k();{register v8 a asm("$16")=p[0]; asm("#%0"::"r"(a));} k(); }
void a5(v8*p,v4*q){ {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} k();{register v8 a asm("$17")=p[0]; asm("#%0"::"r"(a));} k(); }
void a6(v8*p,v4*q){ asm("#":::"$16");k();}
void a7(v8*p,v4*q){ {register v4 b asm("$16")=q[0]; asm("#%0"::"r"(b));} asm("#":::"$17");k();}
