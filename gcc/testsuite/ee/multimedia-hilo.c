/* FLAGS: -O2 */
/* Those that use HI and LO. */
typedef int v8hi __attribute__((mode(V8HI))); typedef int v4si __attribute__((mode(V4SI))); typedef int v2di __attribute__((mode(V2DI)));
v4si f1(v8hi a,v8hi b){return __builtin_mips5900_phmadh(a,b);}
v2di f2(v4si a,v4si b){return __builtin_mips5900_pmaddw(a,b);}
void f3(v2di a){__builtin_mips5900_pmthi(a);}
void f4(v2di a){__builtin_mips5900_pmtlo(a);}
void f5(v4si a){__builtin_mips5900_pmthl_lw(a);}
v2di f6(v4si a,v4si b){__builtin_mips5900_pmultw(a,b); return __builtin_mips5900_pmfhi();}
v2di f7(v2di a,v2di b){__builtin_mips5900_pdivw(a,b); return __builtin_mips5900_pmfhi();}
int f8(v2di a,int b,int c){__builtin_mips5900_pmthi(a); return b*c+b/c;}
v2di f9(int a,int b){int x=a*b; v2di r=__builtin_mips5900_pmflo(); return x?r:r;}
