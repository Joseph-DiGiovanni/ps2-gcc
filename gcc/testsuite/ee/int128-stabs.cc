// FLAGS: -O2 -g
// __int128_t and __uint128_t are built-in types 10 and 11.
typedef int s128 __attribute__((mode(TI))); typedef unsigned int u128 __attribute__((mode(TI)));
s128 a; u128 b;
