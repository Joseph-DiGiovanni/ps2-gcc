/* -Wno-promote-doubles acts like -Wpromote-doubles.
   ARGS: -quiet -O2 -G0 -Wno-promote-doubles */

float
f (float x)
{
  return x * 2.5;
}
