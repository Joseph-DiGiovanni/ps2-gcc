/* FLAGS: -O2 */
/* Doubleword products of loop counters. */
extern long gl; extern int gi;
void f1(int n){while(--n){gl=(7l)*n;}}
void f2(int n){do{gl=(n/5l)*-3l;}while(gi);}
void f3(int n){while(--n){gl=(70000l)*n;}}
void f4(int n){while(--n){gi=7*n;}}
void f5(long n){while(--n){gl=(7l)*n;}}
void f6(long n){while(--n){gl=(-3l)*n;}}
