/* FLAGS: -O2 -G8 -mno-gpopt */
int small; static int local = 5; extern int ext; extern char big[]; char eight[8], nine[9];
const int ro = 3; const char *str = "string";
int f (int i) { small = local + ext + big[i] + eight[i] + nine[i] + ro; return *str; }
