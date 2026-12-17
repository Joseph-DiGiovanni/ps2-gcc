// FLAGS: -O2 -G0
// Ordered comparisons, no min.s and max.s, and the conversion to an
// integer by a library call.
float mn (float a, float b) { return a <? b; }
float mx (float a, float b) { return a >? b; }
int lt (float a, float b) { return a < b; }
int le (float a, float b) { return a <= b; }
int gt (float a, float b) { return a > b; }
int ge (float a, float b) { return a >= b; }
int eq (float a, float b) { return a == b; }
int tr (float a) { return (int) a; }
unsigned tu (float a) { return (unsigned) a; }
float fl (int a) { return a; }
