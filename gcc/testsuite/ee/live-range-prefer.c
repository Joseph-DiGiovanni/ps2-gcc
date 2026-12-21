/* The registers of the copies of a live range.  */
struct V{float x,y,z;}; struct I{int p[4];float a[4];short q[8];}; struct B{char pad[40];int c;struct I in;struct V v[5];int t[6];}; extern int g(); extern struct B gb; extern int gt[];
int f8(int n,int k,float f,struct B*bp){struct B lb;struct B la[3];int m[9];int w[4][5];int i=0,j=1,a=0;g(&lb,la,m,w);for(j=0;j<k;j++){a=g(a,i,39,m);}for(j=0;j<k;j++){a=g(&lb,8,la[1].t[i],8,w,w);i=i&3;}a+=m[k+4];la[j].t[i*2]=n;a+=bp->t[i+1];w[i][i&3]=(int)f; return a+w[j][i&3];}

