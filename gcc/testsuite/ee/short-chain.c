/* A sum of a pointer and a constant has the alignment of its own type,
   and a sum of masks without a common bit is an inclusive or.  */
struct s { int a; char s[31]; int z[8]; } *p;
extern char *strcpy (char *, const char *);
extern void *memcpy (void *, const void *, unsigned int);

void f1 (void) { strcpy (p->s, "a string of thirty characters."); }
void f2 (void) { memcpy (p->z + 1, "a string of thirty characters.", 31); }
void f3 (char *q) { strcpy (q + 4, "a string of thirty characters."); }
unsigned long f4 (unsigned long a, unsigned long b) { return (a & ~1) + (b & 1); }
