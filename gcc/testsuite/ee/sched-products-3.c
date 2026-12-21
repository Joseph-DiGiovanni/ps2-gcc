/* No third 64-bit product is computed before the two others are used.  */
extern int g();extern long gl;extern int gi[];
long f0(int*p,int*q,long*l,int a,int b,int c,float f){long x=0,y=0,s=0;int z=0,i=a;f=(p[8]|q[i+1]);z=(p[i]*p[i]);f=(q[i+1]*(int)f);s=((long)a*a);x=(((long)q[i+1]*q[2])^(p[i]*b));q[i]=((long)b*q[i+1]);return x+y+s+z+(int)f;}
