/* A typedef may repeat an earlier one of the same type.  */
struct s;
typedef int i;
typedef int i;
typedef struct s *p;
typedef struct s *p;
typedef long d;
typedef int d __attribute__ ((mode (DI)));
typedef int t __attribute__ ((mode (TI)));
typedef int t __attribute__ ((mode (TI)));
typedef int f (int);
typedef int f ();
i a;
d b;
t c;
