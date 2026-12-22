int f (int x) { switch (x) { case 1: return 5; case 2: return 17; case 3: return 9; case 4: return x * 3;
  case 5: return -1; case 6: return x & 3; case 9: return 77; default: return 0; } }
int g (int x) { switch (x) { case 1: return 5; case 1000: return 4; case -70000: return 3; } return x; }
