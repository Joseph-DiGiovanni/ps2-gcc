/* FLAGS: -O2 */
/* Words are divided with div also by a constant. */
int f1 (int a) { return a / 5; }
unsigned f2 (unsigned a) { return a / 5; }
int f3 (int a) { return a % 7; }
int f4 (int a) { return a / 8; }
long f5 (long a) { return a / 5; }
unsigned long f6 (unsigned long a) { return a / 10; }
int f7 (int a) { return a / 3 + a % 3; }
short f8 (short a) { return a / 10; }
