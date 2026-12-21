/* FLAGS: -Os */
/* A register that is only set in the loop is not split.  */
#define STATUS (*(volatile unsigned long *) 0x12001000)
void vsync (void)
{
  STATUS |= 8;
  while (! (STATUS & 8))
    ;
  STATUS &= ~8;
}
