/* The comments of floating constants: numbers of up to 20 digits before
   the point, and numbers halfway between two decimal ones of 17 digits.  */

double large[] = { 1e15, 1e16, 1e17, 1e18, 1e19, 1e20, 1e21, 123456789e10 };
double halfway[] = { 202.201995849609375, 1024.0009765625001, 0.5,
		     3.0000000000000004, 98765432.109375, 0.000030517578125,
		     67108864.0000000149 };
float single[] = { 1e10f, 3.3f, 16777216.0f, 1e-5f, 8388607.5f };
