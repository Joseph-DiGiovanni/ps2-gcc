/* FLAGS: -O2 -G0 -mgp32 */
/* Without 64-bit registers a 128-bit integer is two words.  */
int x __attribute__ ((__mode__ (__TI__))) = 1;
