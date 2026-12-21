/* FLAGS: -O2 -G8 */
/* Objects of up to 8 bytes are in the small data sections.  */
int a, b[2], c[10];
extern int d;
static int e;
const int k = 5;
int f (void) { return a + b[1] + c[3] + d + e++ + k; }
