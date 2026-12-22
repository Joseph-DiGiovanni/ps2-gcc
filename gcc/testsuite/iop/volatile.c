volatile int *port = (int *) 0xbf801070; int ack (void) { int v = *port; *port = ~v; return *port & 0x7ff; } void sb (void) { *(volatile char *) 0x1f801040 = 1; }
