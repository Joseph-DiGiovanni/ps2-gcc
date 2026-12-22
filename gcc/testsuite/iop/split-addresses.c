/* FLAGS: -O2 -G0 -msplit-addresses */
/* The assembler expands la and lw of a symbol.  */
extern int x, tab[]; extern char s[];
int *p (void) { return &x; }
int load (int i) { return x + tab[i] + tab[3] + s[i]; }
void store (int i, int v) { x = v; tab[i] = v; s[2] = v; }
