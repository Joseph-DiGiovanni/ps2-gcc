/* FLAGS: -O2 -fdelay-postincrement -fgcse-libcall -frcsp -Wlongjmp-clobbers -fverbose-asm */
/* Options that do not change the code.  */
int f (int *p, int *q) { return *p++ + *q; }
