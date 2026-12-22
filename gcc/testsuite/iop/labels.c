int f (int i) { static void *tab[] = { &&a, &&b, &&c }; goto *tab[i]; a: return 1; b: return 20; c: return i; }
