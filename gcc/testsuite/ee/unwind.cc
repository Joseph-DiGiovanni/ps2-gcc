// Unwind tables of saved registers, and landing pads.
struct D { ~D (); };
void g (int);
int f (int n) { D d; g (n); return n + 1; }
int c (int n) { try { g (n); } catch (int e) { return e; } return 0; }
