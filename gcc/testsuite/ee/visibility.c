int vj __attribute__ ((visibility ("hidden")));
int vk __attribute__ ((visibility ("internal"))) = 3;
struct a { char a[64]; };
struct a vm __attribute__ ((visibility ("hidden"), section (".sbss")));
int w __attribute__ ((weak, visibility ("hidden")));
extern int f3 (void) __attribute__ ((weak, visibility ("protected")));

__attribute__ ((visibility ("protected"))) int f1 (void) { return vj + vk; }
int f2 (void) { return f3 () + w + vm.a[3]; }
static int s __attribute__ ((visibility ("hidden")));
int f4 (void) { return s++; }
