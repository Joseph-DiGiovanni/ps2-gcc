/* FLAGS: -O2 */
/* A copy leaves the register that another pseudo prefers. */
struct N{struct N*next;int k;short s;struct N*q;}; extern int gi,gj,ga[],e1(int),e2(int,int); extern struct N*gp,*eN(struct N*); extern volatile int vv; extern void en(void);
int f(struct N*p,int i,int j){struct N*q=p->next;int k=0;if(e1(j)){k=ga[j];j=e1(i);if(p==0){while(gi){}}else{j=i+3;for(j=0;j<7;j){{switch(j){case 0:j=e1(i);k=ga[j];}}if(q==0){do{k=ga[j];en();j=i+3;}while(q!=0);}}}}l1:return j+k;}
