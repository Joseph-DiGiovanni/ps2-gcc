/* A loop that ends in another scope than it starts in has no live range.  */
#define COMMAND (*(volatile unsigned *) 0x10002000)
#define CONTROL (*(volatile unsigned *) 0x10002010)
static __inline__ void wait (void) { while ((int) CONTROL < 0) ; }
static __inline__ void command (unsigned v) { COMMAND = v; wait (); }
void one (void) { command (0); }
void reset (int x)
{
  CONTROL = 0x40000000;
  wait ();
  command (x);
  command (0x50000000);
}
