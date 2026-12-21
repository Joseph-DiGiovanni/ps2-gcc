/* Reloads of operands that may be eliminable registers.  */
struct V{float x,y,z;}; struct I{int p[4];float a[4];short q[8];}; struct B{char pad[40];int c;struct I in;struct V v[5];int t[6];}; extern int g(); extern struct B gb; extern int gt[];
int f11(int n,int k,float f,struct B*bp){struct B lb;struct B la[3];int m[9];int w[4][5];int i=0,j=1,a=0;g(&lb,la,m,w);do{gb.t[3]=f;a+=lb.t[i&3]; i++;}while(i<n);if(i<k){a=g(w,i,i,&lb);la[i+1].t[k+4]=n;}for(j=0;j<k;j++){la[i+1].t[j-2]=m[i+1];a=g(39,&la[1],bp->t[i&3],&la[1],&lb.t[n-i]);}gb.t[i&3]=f;a=g(&w[3][k+4],&lb,39,m,&lb.in.q[i+1]); return a+lb.in.p[3];}

