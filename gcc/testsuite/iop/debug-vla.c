/* FLAGS: -O2 -G0 -g */
int f (int n) { { char unused[n]; } { int other[n + 1]; } return n; }
