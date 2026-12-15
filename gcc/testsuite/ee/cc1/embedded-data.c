/* With -membedded-data a load or store of a small-data symbol counts as
   two instructions and stays out of delay slots.
   ARGS: -quiet -O2 -G8 -membedded-data  */
extern int gi;
extern unsigned short gh;
int f1 (void) { return gh; }
void f2 (int a) { gi = a; }
int f3 (int a) { if (a > 3) return gi; return 0; }
