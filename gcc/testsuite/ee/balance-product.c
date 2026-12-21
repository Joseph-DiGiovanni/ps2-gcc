/* FLAGS: -O2 */
/* The operands of a regrouped chain are folded again if they have its
   type.  */
int f1 (int a, int b, int c, int d, int e, int f) { return ((a * b) * (c * d) + (e * f + a)) + b; }
int f2 (int a, int b, int c, int d, int e, int f) { return (((a * b) * (c * d) + e) + f) + a; }
int f3 (int a, int b, int c, int d, int e, int f) { return (((a + b) + (c + d)) * (e * f)) * (c * d); }
int f4 (int a, int b, int c, int d, int e) { return (((a ^ b) ^ (c ^ d)) & e) & (a & b); }
int f5 (int a, int b, int c, int d, int e, unsigned u, unsigned v) { return ((a * b) * (c * d)) * (u * (e * v)); }
int f6 (int a, int b, int c, int d, unsigned u) { return (a * b) * (c * d) + ((u + a) + (b + c)); }
int f7 (int a, int b, int c, int d, int e, int f) { return (unsigned) -1 * (a * b) + ((c + d) + e * f); }
