typedef char *char_ptr;
int f (int n, ...) { char_ptr ap; int s = 0; (void) __builtin_saveregs (); ap = (char_ptr) __builtin_next_arg (n); while (n--) s += *((int *) ap)++; return s; }
