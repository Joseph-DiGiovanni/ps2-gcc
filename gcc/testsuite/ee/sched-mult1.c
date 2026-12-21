/* FLAGS: -O3 */
/* Multiplies in both units.  */
struct s { int a[7]; } t[4][4];
int f (int i, int j, int k, int l) { return t[i][j].a[2] + t[k][l].a[3]; }
long g (int i, int j, int k, int l) { return (long) i * j + (long) k * l; }
