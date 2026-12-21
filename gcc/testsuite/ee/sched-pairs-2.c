/* Pairs with a multiply.  */
struct V{float x,y,z;}; struct I{int p[4];float a[4];short q[8];}; struct B{char pad[40];int c;struct I in;struct V v[5];int t[6];}; extern int g(); extern struct B gb; extern int gt[];
int f7(int n,int k,float f,struct B*bp){struct B lb;struct B la[3];int m[9];int w[4][5];int i=0,j=1,a=0;g(&lb,la,m,w);for(j=0;j<k;j++){la[i&3].t[3]=gt[i];i=n-i;i=k;}if(a){a+=lb.in.q[i*2];lb.in.p[i+1]=(int)f;}do{a=g(w,39,&bp->in.a[j-2],&la[1],&m[i*2],m);bp[n-i].c=f; i++;}while(i<n);do{a=g(i,w,w,&la[1],&lb);i=i&3; i++;}while(i<n); return a+la[1].t[i];}

