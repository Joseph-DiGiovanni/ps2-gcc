/* FLAGS: -Os */
/* A loop after one that ends in another scope than it starts.  */
extern double x0, x1, x2, ya[];
extern unsigned long u1, u2;
extern int gi;
extern double ed (double);
extern long el (long);
double f(double d,long l,int n){int i=0;do{l=el(0x123456789l%u2);if(n&2){d=ed(d*1.5);}else{d=d*ya[1];}}while(gi++<9);do{l=el(0x123456789l*u1);d=ed(x1/ya[1]);if(n&2){d=ed(ya[1]/ya[1]);d=ed(d-ya[1]);d=ed(x2+ya[1]);}}while(gi++<9);d=ed(x1/x1);if(n&1){d=ed(x0-x0);}if(n&1){d=ed(ya[1]*ya[1]);while(--n>1){if(n&4){gi++;gi++;}else{l=el(u1%u1);}d=x0/x0;d=ed(x2/2.5);}do{d=ed(d+2.5);}while(gi++<9);}return d+l;}
