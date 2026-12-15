/* With 32-bit registers a 128-bit integer is the two words of its low
   half.
   ARGS: -quiet -O2 -G0 -mgp32 */

typedef int ti __attribute__ ((mode (TI)));

ti a = 1;
ti b = -1;
ti c = 0x1234567890LL;
struct { int x; ti y; } s = { 1, 2 };
