/* Array types with elements that only differ in alignment.  */
typedef int wide __attribute__ ((aligned (16)));
typedef char vector[16] __attribute__ ((aligned (16)));

struct s1 { int a; int b[4]; };
struct s2 { int a; wide b[4]; };
struct s3 { char a; char b[16]; };
struct s4 { char a; vector b; };

int sizes[] = { sizeof (struct s1), sizeof (struct s2), sizeof (struct s3),
		sizeof (struct s4) };
extern vector v1;
char v2[16];
void f1 (struct s4 *p) { p->b[1] = 1; }
void f2 (struct s2 *p) { p->b[1] = 1; }
int f3 (int n, char m[1][n]);
int f3 (int n, char m[1][n]) { return m[0][1]; }
