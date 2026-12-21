/* FLAGS: -O2 -msoft-float */
/* Single precision in software.  */
float add (float a, float b) { return a + b; }
int cmp (float a, float b) { return a < b; }
