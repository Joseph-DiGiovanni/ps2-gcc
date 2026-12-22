/* FLAGS: -O0 -G0 -gstabs+ */
typedef struct node { struct node *next; int key; unsigned bits : 5, more : 11; union { float f; char c[4]; } u; } node;
enum color { red, green = 5, blue }; static node *head; int count = 3; const double pi = 3.5;
static int walk (node *n, int key, enum color c) { register int i = 0; { int inner = key + c; while (n) { if (n->key == inner) break; n = n->next; i++; } } return i; }
int find (int key) { static int calls; calls++; return walk (head, key, blue); }
