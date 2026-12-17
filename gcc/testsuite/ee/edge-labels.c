/* FLAGS: -O2 -G0 */
/* The labels of the critical edges that PRE splits: a loop top that a
   conditional jump falls into, and a block that several jumps reach, get
   new ones.  */
extern int g (int);
void f1 (int n){int i;for(i=0;i<n;i++)g(i);}
void f2 (int n){do g(n); while(--n);}
void f3 (int n){if (n) do g(n); while(--n);}
void f4 (int n){if (n) do g(n); while(--n); g(2);}
void f5 (int n){if (n) {g(1); do g(n); while(--n);} g(2);}
void f6 (int n){if (n) {g(1); do g(n); while(--n);}}
void f7 (int n){g(1); if (n) do g(n); while(--n); g(2);}
int f8 (int n){int i;for(i=0;i<n;i++)if(g(i))g(4);return 0;}
int f9 (int n){int i;for(i=0;i<n;i++)if(g(i))g(4); else g(5);return 0;}
int f10 (int n){int i,j;for(i=0;i<n;i++)for(j=0;j<n;j++)g(j);return 0;}
int f11 (int n){if(n)goto b; a: g(2); b: if(g(3)) goto a; return 0;}
int f12 (int n){if(n)goto c; if(g(1))goto c; a: g(2); if (g(4)) goto a; c: return 0;}
int f13 (int n){if(n)goto c; a: g(2); if (g(4)) goto a; if (g(5)) goto a; c: return 0;}
int f14 (int n){if(n)goto c; a: g(2); c: g(3); if (g(4)) goto a; if (g(5)) goto c; return 0;}
