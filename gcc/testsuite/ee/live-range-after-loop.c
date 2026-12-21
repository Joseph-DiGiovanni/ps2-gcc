/* FLAGS: -O2 */
/* Loops after the end of an outer loop and of a loop without a jump. */
struct N{struct N*next;int k;short s;struct N*q;}; extern int gi,gj,ga[],e1(int),e2(int,int); extern struct N*gp,*eN(struct N*); extern volatile int vv; extern void en(void);
int f1(struct N*p,int i,int j){struct N*q=gp;gi=j;do{switch(i){case 0:while(p==0);break;default:{gi=j;j^=i;}}}while(q!=0);for(j=0;j<6;j){j=i+2;i=p->k;q=eN(p);}}
int f2(struct N*p,int i,int j){struct N*q=gp;int k=gi;l0:en();if(k){}else{for(;q;i--){if(!p){for(;i>2&&!p;i){break;}do{i=e2(j,k);}while(q!=0);}while((short)i);q=p->next;}}}
