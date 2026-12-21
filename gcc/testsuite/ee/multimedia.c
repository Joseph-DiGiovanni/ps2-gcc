/* Each multimedia built-in function.  Those that read HI and LO are in
   multimedia-hilo.c.  */
typedef char v16qi __attribute__ ((mode (V16QI)));
typedef short v8hi __attribute__ ((mode (V8HI)));
typedef int v4si __attribute__ ((mode (V4SI)));
typedef long v2di __attribute__ ((mode (V2DI)));
typedef float v4sf __attribute__ ((mode (V4SF)));
typedef int ti __attribute__ ((mode (TI)));

v8hi t_pabsh (v8hi a) { return __builtin_mips5900_pabsh (a); }
v4si t_pabsw (v4si a) { return __builtin_mips5900_pabsw (a); }
v16qi t_paddb (v16qi a, v16qi b) { return __builtin_mips5900_paddb (a, b); }
v8hi t_paddh (v8hi a, v8hi b) { return __builtin_mips5900_paddh (a, b); }
v16qi t_paddsb (v16qi a, v16qi b) { return __builtin_mips5900_paddsb (a, b); }
v8hi t_paddsh (v8hi a, v8hi b) { return __builtin_mips5900_paddsh (a, b); }
v4si t_paddsw (v4si a, v4si b) { return __builtin_mips5900_paddsw (a, b); }
v16qi t_paddub (v16qi a, v16qi b) { return __builtin_mips5900_paddub (a, b); }
v8hi t_padduh (v8hi a, v8hi b) { return __builtin_mips5900_padduh (a, b); }
v4si t_padduw (v4si a, v4si b) { return __builtin_mips5900_padduw (a, b); }
v4si t_paddw (v4si a, v4si b) { return __builtin_mips5900_paddw (a, b); }
v8hi t_padsbh (v8hi a, v8hi b) { return __builtin_mips5900_padsbh (a, b); }
v2di t_pand (v2di a, v2di b) { return __builtin_mips5900_pand (a, b); }
v16qi t_pceqb (v16qi a, v16qi b) { return __builtin_mips5900_pceqb (a, b); }
v8hi t_pceqh (v8hi a, v8hi b) { return __builtin_mips5900_pceqh (a, b); }
v4si t_pceqw (v4si a, v4si b) { return __builtin_mips5900_pceqw (a, b); }
v16qi t_pcgtb (v16qi a, v16qi b) { return __builtin_mips5900_pcgtb (a, b); }
v8hi t_pcgth (v8hi a, v8hi b) { return __builtin_mips5900_pcgth (a, b); }
v4si t_pcgtw (v4si a, v4si b) { return __builtin_mips5900_pcgtw (a, b); }
v8hi t_pcpyh (v8hi a) { return __builtin_mips5900_pcpyh (a); }
v2di t_pcpyld (v2di a, v2di b) { return __builtin_mips5900_pcpyld (a, b); }
v2di t_pcpyud (v2di a, v2di b) { return __builtin_mips5900_pcpyud (a, b); }
void t_pdivbw (v4si a, v8hi b) { __builtin_mips5900_pdivbw (a, b); }
void t_pdivuw (v2di a, v2di b) { __builtin_mips5900_pdivuw (a, b); }
void t_pdivw (v2di a, v2di b) { __builtin_mips5900_pdivw (a, b); }
v8hi t_pexch (v8hi a) { return __builtin_mips5900_pexch (a); }
v4si t_pexcw (v4si a) { return __builtin_mips5900_pexcw (a); }
v8hi t_pexeh (v8hi a) { return __builtin_mips5900_pexeh (a); }
v4si t_pexew (v4si a) { return __builtin_mips5900_pexew (a); }
v4si t_pext5 (v8hi a) { return __builtin_mips5900_pext5 (a); }
v16qi t_pextlb (v16qi a, v16qi b) { return __builtin_mips5900_pextlb (a, b); }
v8hi t_pextlh (v8hi a, v8hi b) { return __builtin_mips5900_pextlh (a, b); }
v4si t_pextlw (v4si a, v4si b) { return __builtin_mips5900_pextlw (a, b); }
v16qi t_pextub (v16qi a, v16qi b) { return __builtin_mips5900_pextub (a, b); }
v8hi t_pextuh (v8hi a, v8hi b) { return __builtin_mips5900_pextuh (a, b); }
v4si t_pextuw (v4si a, v4si b) { return __builtin_mips5900_pextuw (a, b); }
v4si t_phmadh (v8hi a, v8hi b) { return __builtin_mips5900_phmadh (a, b); }
v4si t_phmsbh (v8hi a, v8hi b) { return __builtin_mips5900_phmsbh (a, b); }
v8hi t_pinteh (v8hi a, v8hi b) { return __builtin_mips5900_pinteh (a, b); }
v8hi t_pinth (v8hi a, v8hi b) { return __builtin_mips5900_pinth (a, b); }
v4si t_plzcw (v4si a) { return __builtin_mips5900_plzcw (a); }
v8hi t_pmaxh (v8hi a, v8hi b) { return __builtin_mips5900_pmaxh (a, b); }
v4si t_pmaxw (v4si a, v4si b) { return __builtin_mips5900_pmaxw (a, b); }
v8hi t_pminh (v8hi a, v8hi b) { return __builtin_mips5900_pminh (a, b); }
v4si t_pminw (v4si a, v4si b) { return __builtin_mips5900_pminw (a, b); }
void t_pmthi (v2di a) { __builtin_mips5900_pmthi (a); }
void t_pmthl_lw (v4si a) { __builtin_mips5900_pmthl_lw (a); }
void t_pmtlo (v2di a) { __builtin_mips5900_pmtlo (a); }
v4si t_pmulth (v8hi a, v8hi b) { return __builtin_mips5900_pmulth (a, b); }
v2di t_pmultuw (v4si a, v4si b) { return __builtin_mips5900_pmultuw (a, b); }
v2di t_pmultw (v4si a, v4si b) { return __builtin_mips5900_pmultw (a, b); }
v2di t_pnor (v2di a, v2di b) { return __builtin_mips5900_pnor (a, b); }
v2di t_por (v2di a, v2di b) { return __builtin_mips5900_por (a, b); }
v8hi t_ppac5 (v4si a) { return __builtin_mips5900_ppac5 (a); }
v16qi t_ppacb (v16qi a, v16qi b) { return __builtin_mips5900_ppacb (a, b); }
v8hi t_ppach (v8hi a, v8hi b) { return __builtin_mips5900_ppach (a, b); }
v4si t_ppacw (v4si a, v4si b) { return __builtin_mips5900_ppacw (a, b); }
v8hi t_prevh (v8hi a) { return __builtin_mips5900_prevh (a); }
v4si t_prot3w (v4si a) { return __builtin_mips5900_prot3w (a); }
v8hi t_psllh (v8hi a) { return __builtin_mips5900_psllh (a, 5); }
v2di t_psllvw (v2di a, v2di b) { return __builtin_mips5900_psllvw (a, b); }
v4si t_psllw (v4si a) { return __builtin_mips5900_psllw (a, 5); }
v8hi t_psrah (v8hi a) { return __builtin_mips5900_psrah (a, 5); }
v2di t_psravw (v2di a, v2di b) { return __builtin_mips5900_psravw (a, b); }
v4si t_psraw (v4si a) { return __builtin_mips5900_psraw (a, 5); }
v8hi t_psrlh (v8hi a) { return __builtin_mips5900_psrlh (a, 5); }
v2di t_psrlvw (v2di a, v2di b) { return __builtin_mips5900_psrlvw (a, b); }
v4si t_psrlw (v4si a) { return __builtin_mips5900_psrlw (a, 5); }
v16qi t_psubb (v16qi a, v16qi b) { return __builtin_mips5900_psubb (a, b); }
v8hi t_psubh (v8hi a, v8hi b) { return __builtin_mips5900_psubh (a, b); }
v16qi t_psubsb (v16qi a, v16qi b) { return __builtin_mips5900_psubsb (a, b); }
v8hi t_psubsh (v8hi a, v8hi b) { return __builtin_mips5900_psubsh (a, b); }
v4si t_psubsw (v4si a, v4si b) { return __builtin_mips5900_psubsw (a, b); }
v16qi t_psubub (v16qi a, v16qi b) { return __builtin_mips5900_psubub (a, b); }
v8hi t_psubuh (v8hi a, v8hi b) { return __builtin_mips5900_psubuh (a, b); }
v4si t_psubuw (v4si a, v4si b) { return __builtin_mips5900_psubuw (a, b); }
v4si t_psubw (v4si a, v4si b) { return __builtin_mips5900_psubw (a, b); }
v2di t_pxor (v2di a, v2di b) { return __builtin_mips5900_pxor (a, b); }
long t_mfsa (void) { return __builtin_mips5900_mfsa (); }
void t_mtsa (long a) { __builtin_mips5900_mtsa (a); }
void t_mtsab (int a, int b) { __builtin_mips5900_mtsab (a, b); }
void t_mtsah (int a, int b) { __builtin_mips5900_mtsah (a, b); }
ti t_qfsrv (ti a, ti b) { return __builtin_mips5900_qfsrv (a, b); }
