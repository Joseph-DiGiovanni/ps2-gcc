/* FLAGS: -O2 */
/* The built-in functions for the multimedia instructions. */
typedef int v16qi __attribute__((mode(V16QI)));
typedef int v8hi __attribute__((mode(V8HI)));
typedef int v4si __attribute__((mode(V4SI)));
typedef int v2di __attribute__((mode(V2DI)));
typedef int ti __attribute__((mode(TI)));
typedef int v2si __attribute__((mode(V2SI)));
v8hi f0(v8hi a0){return __builtin_mips5900_pabsh(a0);}
v4si f1(v4si a0){return __builtin_mips5900_pabsw(a0);}
v16qi f2(v16qi a0,v16qi a1){return __builtin_mips5900_paddb(a0,a1);}
v8hi f3(v8hi a0,v8hi a1){return __builtin_mips5900_paddh(a0,a1);}
v16qi f4(v16qi a0,v16qi a1){return __builtin_mips5900_paddsb(a0,a1);}
v8hi f5(v8hi a0,v8hi a1){return __builtin_mips5900_paddsh(a0,a1);}
v4si f6(v4si a0,v4si a1){return __builtin_mips5900_paddsw(a0,a1);}
v16qi f7(v16qi a0,v16qi a1){return __builtin_mips5900_paddub(a0,a1);}
v8hi f8(v8hi a0,v8hi a1){return __builtin_mips5900_padduh(a0,a1);}
v4si f9(v4si a0,v4si a1){return __builtin_mips5900_padduw(a0,a1);}
v4si f10(v4si a0,v4si a1){return __builtin_mips5900_paddw(a0,a1);}
v8hi f11(v8hi a0,v8hi a1){return __builtin_mips5900_padsbh(a0,a1);}
v2di f12(v2di a0,v2di a1){return __builtin_mips5900_pand(a0,a1);}
v16qi f13(v16qi a0,v16qi a1){return __builtin_mips5900_pceqb(a0,a1);}
v8hi f14(v8hi a0,v8hi a1){return __builtin_mips5900_pceqh(a0,a1);}
v4si f15(v4si a0,v4si a1){return __builtin_mips5900_pceqw(a0,a1);}
v16qi f16(v16qi a0,v16qi a1){return __builtin_mips5900_pcgtb(a0,a1);}
v8hi f17(v8hi a0,v8hi a1){return __builtin_mips5900_pcgth(a0,a1);}
v4si f18(v4si a0,v4si a1){return __builtin_mips5900_pcgtw(a0,a1);}
v8hi f19(v8hi a0){return __builtin_mips5900_pcpyh(a0);}
v2di f20(v2di a0,v2di a1){return __builtin_mips5900_pcpyld(a0,a1);}
v2di f21(v2di a0,v2di a1){return __builtin_mips5900_pcpyud(a0,a1);}
void f22(v4si a0,v8hi a1){__builtin_mips5900_pdivbw(a0,a1);}
void f23(v2di a0,v2di a1){__builtin_mips5900_pdivuw(a0,a1);}
void f24(v2di a0,v2di a1){__builtin_mips5900_pdivw(a0,a1);}
v8hi f25(v8hi a0){return __builtin_mips5900_pexch(a0);}
v4si f26(v4si a0){return __builtin_mips5900_pexcw(a0);}
v8hi f27(v8hi a0){return __builtin_mips5900_pexeh(a0);}
v4si f28(v4si a0){return __builtin_mips5900_pexew(a0);}
void f29(v8hi a0){(void)__builtin_mips5900_pext5(a0);}
v16qi f30(v16qi a0,v16qi a1){return __builtin_mips5900_pextlb(a0,a1);}
v8hi f31(v8hi a0,v8hi a1){return __builtin_mips5900_pextlh(a0,a1);}
v4si f32(v4si a0,v4si a1){return __builtin_mips5900_pextlw(a0,a1);}
v16qi f33(v16qi a0,v16qi a1){return __builtin_mips5900_pextub(a0,a1);}
v8hi f34(v8hi a0,v8hi a1){return __builtin_mips5900_pextuh(a0,a1);}
v4si f35(v4si a0,v4si a1){return __builtin_mips5900_pextuw(a0,a1);}
v4si f36(v8hi a0,v8hi a1){return __builtin_mips5900_phmadh(a0,a1);}
v4si f37(v8hi a0,v8hi a1){return __builtin_mips5900_phmsbh(a0,a1);}
v8hi f38(v8hi a0,v8hi a1){return __builtin_mips5900_pinteh(a0,a1);}
v8hi f39(v8hi a0,v8hi a1){return __builtin_mips5900_pinth(a0,a1);}
v2si f40(v2si a0){return __builtin_mips5900_plzcw(a0);}
v4si f41(v8hi a0,v8hi a1){return __builtin_mips5900_pmaddh(a0,a1);}
v2di f42(v4si a0,v4si a1){return __builtin_mips5900_pmadduw(a0,a1);}
v2di f43(v4si a0,v4si a1){return __builtin_mips5900_pmaddw(a0,a1);}
v8hi f44(v8hi a0,v8hi a1){return __builtin_mips5900_pmaxh(a0,a1);}
v4si f45(v4si a0,v4si a1){return __builtin_mips5900_pmaxw(a0,a1);}
v2di f46(void){return __builtin_mips5900_pmfhi();}
v8hi f47(void){return __builtin_mips5900_pmfhl_lh();}
v4si f48(void){return __builtin_mips5900_pmfhl_lw();}
v8hi f49(void){return __builtin_mips5900_pmfhl_sh();}
v2di f50(void){return __builtin_mips5900_pmfhl_slw();}
v4si f51(void){return __builtin_mips5900_pmfhl_uw();}
v2di f52(void){return __builtin_mips5900_pmflo();}
v8hi f53(v8hi a0,v8hi a1){return __builtin_mips5900_pminh(a0,a1);}
v4si f54(v4si a0,v4si a1){return __builtin_mips5900_pminw(a0,a1);}
v4si f55(v8hi a0,v8hi a1){return __builtin_mips5900_pmsubh(a0,a1);}
v2di f56(v4si a0,v4si a1){return __builtin_mips5900_pmsubw(a0,a1);}
void f57(v2di a0){__builtin_mips5900_pmthi(a0);}
void f58(v4si a0){__builtin_mips5900_pmthl_lw(a0);}
void f59(v2di a0){__builtin_mips5900_pmtlo(a0);}
v4si f60(v8hi a0,v8hi a1){return __builtin_mips5900_pmulth(a0,a1);}
v2di f61(v4si a0,v4si a1){return __builtin_mips5900_pmultuw(a0,a1);}
v2di f62(v4si a0,v4si a1){return __builtin_mips5900_pmultw(a0,a1);}
v2di f63(v2di a0,v2di a1){return __builtin_mips5900_pnor(a0,a1);}
v2di f64(v2di a0,v2di a1){return __builtin_mips5900_por(a0,a1);}
void f65(v4si a0){(void)__builtin_mips5900_ppac5(a0);}
v16qi f66(v16qi a0,v16qi a1){return __builtin_mips5900_ppacb(a0,a1);}
v8hi f67(v8hi a0,v8hi a1){return __builtin_mips5900_ppach(a0,a1);}
v4si f68(v4si a0,v4si a1){return __builtin_mips5900_ppacw(a0,a1);}
v8hi f69(v8hi a0){return __builtin_mips5900_prevh(a0);}
v4si f70(v4si a0){return __builtin_mips5900_prot3w(a0);}
v8hi f71(v8hi a0){return __builtin_mips5900_psllh(a0,5);}
v2di f72(v2di a0,v2di a1){return __builtin_mips5900_psllvw(a0,a1);}
v4si f73(v4si a0){return __builtin_mips5900_psllw(a0,5);}
v8hi f74(v8hi a0){return __builtin_mips5900_psrah(a0,5);}
v2di f75(v2di a0,v2di a1){return __builtin_mips5900_psravw(a0,a1);}
v4si f76(v4si a0){return __builtin_mips5900_psraw(a0,5);}
v8hi f77(v8hi a0){return __builtin_mips5900_psrlh(a0,5);}
v2di f78(v2di a0,v2di a1){return __builtin_mips5900_psrlvw(a0,a1);}
v4si f79(v4si a0){return __builtin_mips5900_psrlw(a0,5);}
v16qi f80(v16qi a0,v16qi a1){return __builtin_mips5900_psubb(a0,a1);}
v8hi f81(v8hi a0,v8hi a1){return __builtin_mips5900_psubh(a0,a1);}
v16qi f82(v16qi a0,v16qi a1){return __builtin_mips5900_psubsb(a0,a1);}
v8hi f83(v8hi a0,v8hi a1){return __builtin_mips5900_psubsh(a0,a1);}
v4si f84(v4si a0,v4si a1){return __builtin_mips5900_psubsw(a0,a1);}
v16qi f85(v16qi a0,v16qi a1){return __builtin_mips5900_psubub(a0,a1);}
v8hi f86(v8hi a0,v8hi a1){return __builtin_mips5900_psubuh(a0,a1);}
v4si f87(v4si a0,v4si a1){return __builtin_mips5900_psubuw(a0,a1);}
v4si f88(v4si a0,v4si a1){return __builtin_mips5900_psubw(a0,a1);}
v2di f89(v2di a0,v2di a1){return __builtin_mips5900_pxor(a0,a1);}
long f90(void){return __builtin_mips5900_mfsa();}
void f91(long a0){__builtin_mips5900_mtsa(a0);}
void f92(int a0,int a1){__builtin_mips5900_mtsab(a0,5);}
void f93(int a0,int a1){__builtin_mips5900_mtsah(a0,3);}
ti f94(ti a0,ti a1){return __builtin_mips5900_qfsrv(a0,a1);}
