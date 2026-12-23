/* FLAGS: -O2 */
/* Loads from jump tables. */
extern int gi, ga[];
extern int e (int);
int f1 (int i) { switch (i) { case 0: return 3; case 1: return ga[2]; case 2: i = e (i); break; case 3: return 8; case 4: i++; break; case 5: return ga[i]; } return i; }
int f2 (int i, int j) { do { switch (j) { case 2: i++; break; case 3: i = e (i); break; case 4: gi = i; break; case 5: i -= 3; break; case 7: j = 2; break; case 8: return 1; } } while (e (j)); return i; }
unsigned f3 (unsigned char c) { switch (c) { case 'a': return 1; case 'b': return 20; case 'c': return e (3); case 'd': return gi; case 'e': return 7; case 'f': return c; case 'h': return 30; } return 0; }
