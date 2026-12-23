/* FLAGS: -O2 */
/* Loops of a few insns are padded with nops. */
extern int e, a[]; int g(); extern float fa[];
int f0(int *p, int n, int m, int *q) { int i = 0, s = 0; while (*q != m) { if (p[3]) continue; s += i; } return s + i; }
int f1(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (m == e) return s; } while (i); return s; }
int f2(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { p++; } return i; }
int f3(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { if (m != 0) return s; } return s + i; }
int f4(int *p, int n, int m, int *q) { int i = 0, s = 0; do { p++; } while (m); return i; }
int f5(int *p, int n, int m, int *q) { int i = 0, s = 0; do { q += 2; p[1] = s; p++; } while (n); return i; }
int f6(int *p, int n, int m, int *q) { int i = 0, s = 0; for (;; i++) { if (e < 0) { if (e) break; } if (e) continue; q += 2; } return e; }
int f7(int *p, int n, int m, int *q) { int i = 0, s = 0; do { { int j; for (j = 0; j < n; j++) { if (e) break; } } if (*q == 0) return i; } while (*q); return 0; }
int f8(int *p, int n, int m, int *q) { int i = 0, s = 0; do { s ^= n; } while (s); return s; }
int f9(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (n) break; *q++ = s; } while (s); return 0; }
int f10(int *p, int n, int m, int *q) { int i = 0, s = 0; do { s += *q; i++; e = s; } while (*q); return 0; }
int f11(int *p, int n, int m, int *q) { int i = 0, s = 0; while (n != m) { if (i > n) { if (p[1] < 0) return s; } { int j; for (j = 0; j < 4; j++) { if (p[0]) break; } } } return s + i; }
int f12(int *p, int n, int m, int *q) { int i = 0, s = 0; while (s != m) { n = p[3]; if (i < m) return 0; } return 0; }
int f13(int *p, int n, int m, int *q) { int i = 0, s = 0; while (e != m) { q += 2; if (s < m) return 0; } return 0; }
int f14(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { if (m) break; } return e; }
int f15(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { q += 2; } return 0; }
int f16(int *p, int n, int m, int *q) { int i = 0, s = 0; while (e != m) { if (i == p[3]) return 0; p[1] = p[2]; } return s + i; }
int f17(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { *q++ = i; s ^= n; if (m != 0) return i; } return 0; }
int f18(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { e = s; } return i; }
int f19(int *p, int n, int m, int *q) { int i = 0, s = 0; do { p[2] = *q; n = e; if (p[1] > i) { s ^= n; } } while (n); return s + i; }
int f20(int *p, int n, int m, int *q) { int i = 0, s = 0; for (;; i++) { if (m) break; if (e) break; e = s; } return i; }
int f21(int *p, int n, int m, int *q) { int i = 0, s = 0; do { s ^= n; } while (p[0]); return e; }
int f22(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { i++; } return i; }
int f23(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { if (p[0] > m) { if (s == 0) return s; } if (p[0] > 0) { if (m == 0) return 0; } } return i; }
int f24(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { p[1] = s; if (i) continue; if (p[0] != i) return i; } return s + i; }
int f25(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { if (n) continue; { int j; for (j = 0; j < n; j++) { if (e) break; } } } return s; }
int f26(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { if (i > m) { n = n; } p[3] = n; if (*q == i) { if (e) break; } } return 0; }
int f27(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (m == 3) return 1; if (n == 0) { if (*q) continue; } if (s == 0) { if (m == *q) { e = s; } } } while (*q); return s; }
int f28(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (n) continue; } while (e); return 0; }
int f29(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { e = s; if (p[2]) break; if (*q) { if (i == i) return s; } else { p[3] = e; } } return 0; }
int f30(int *p, int n, int m, int *q) { int i = 0, s = 0; while (i != m) { if (*q > 0) { s ^= n; } if (*q == 0) { if (e < m) { if (*q) break; } } if (n < 0) return 1; } return s + i; }
int f31(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (n != 0) return 0; } while (s); return s; }
int f32(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { if (m > 0) { if (m) continue; } } return e; }
int f33(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { p[1] = s; { int j; for (j = 0; j < 4; j++) { p++; } } n = s; } return e; }
int f34(int *p, int n, int m, int *q) { int i = 0, s = 0; for (;; i++) { i++; p++; n = n; } return s + i; }
int f35(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { p++; if (s) continue; p++; } return 0; }
int f36(int *p, int n, int m, int *q) { int i = 0, s = 0; do { *q++ = s; *q++ = e; } while (n); return s; }
int f37(int *p, int n, int m, int *q) { int i = 0, s = 0; while (m != m) { if (s) break; if (*q) { if (*q < m) { i++; } } else { if (e) break; } if (*q < 0) return 0; } return s + i; }
int f38(int *p, int n, int m, int *q) { int i = 0, s = 0; do { i++; e = s; q += 2; } while (p[3]); return s; }
int f39(int *p, int n, int m, int *q) { int i = 0, s = 0; while (s != m) { s += n; } return s; }
int f40(int *p, int n, int m, int *q) { int i = 0, s = 0; for (;; i++) { if (n < 3) return s; if (p[1] > *q) { if (n != 3) return n; } } return s; }
int f41(int *p, int n, int m, int *q) { int i = 0, s = 0; do { n = *q; if (i) break; } while (s); return e; }
int f42(int *p, int n, int m, int *q) { int i = 0, s = 0; while (*q != m) { p++; p[1] = n; if (e == m) { p[0] = e; } } return s; }
int f43(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { p++; } return 0; }
int f44(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { if (n < 0) return p[1]; p[3] = m; } return i; }
int f45(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { p[0] = i; if (e > 0) { s += n; } } return e; }
int f46(int *p, int n, int m, int *q) { int i = 0, s = 0; while (*q != m) { p++; } return e; }
int f47(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { *q++ = e; if (p[0]) break; } return 0; }
int f48(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < 8; i++) { n = s; s += i; { int j; for (j = 0; j < 4; j++) { if (m) break; } } } return s; }
int f49(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { p++; } return s + i; }
int f50(int *p, int n, int m, int *q) { int i = 0, s = 0; while (m != m) { if (s == m) { n = n; } *q++ = e; } return e; }
int f51(int *p, int n, int m, int *q) { int i = 0, s = 0; while (p[0] != m) { if (n == m) { if (s != 3) return s; } } return s + i; }
int f52(int *p, int n, int m, int *q) { int i = 0, s = 0; for (;; i++) { s += e; { int j; for (j = 0; j < n; j++) { if (*q) break; } } } return 0; }
int f53(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (i > s) { p++; } i++; if (p[3] < 0) return s; } while (e); return s; }
int f54(int *p, int n, int m, int *q) { int i = 0, s = 0; while (e != m) { n = i; } return s + i; }
int f55(int *p, int n, int m, int *q) { int i = 0, s = 0; do { if (n) { if (e) { *q++ = m; } else { if (s) { q += 2; } else { if (n == m) return m; } } } else { s += m; } } while (*q); return i; }
int f56(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { p[1] = m; if (p[1]) { if (p[1]) continue; } else { if (i > m) { if (p[1] > 0) { s ^= n; } } } if (p[2] != 3) return e; } return s + i; }
int f57(int *p, int n, int m, int *q) { int i = 0, s = 0; for (i = 0; i < n; i++) { s += n; } return s + i; }
int f58(int *p, int n, int m, int *q) { int i = 0, s = 0; do { *q++ = i; i++; q += 2; } while (i); return i; }
