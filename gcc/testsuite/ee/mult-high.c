/* FLAGS: -O2 */
/* High parts and truncated products. */
extern int gi;extern long gl;
int a1(int a,int b){return ((long)a*b)>>32;}
int a2(int a,int b){long l=(long)a*b;gi++;return l>>32;}
unsigned a3(unsigned a,unsigned b){return ((unsigned long)a*b)>>32;}
int a4(int a){return ((long)a*0x55555556l)>>32;}
int a5(int a,int b){return ((long)a*b)>>33;}
long a6(int a,int b){return ((long)a*b)>>32;}
int a7(int a,int b){return (int)(((long)a*b)>>32)+(int)((long)a*b);}
int a8(int a){return a/3+a%3;}
short a9(int a,int b){return a*b;}
long b1(int a,int b){return a*b;}
long b2(int a,int b,long c){return a*b+c;}
unsigned char b3(int a,int b){return a*b>>3;}
