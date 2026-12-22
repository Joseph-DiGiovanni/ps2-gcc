/* Definitions of target machine for GNU compiler.
   I/O processor of the PlayStation 2 (R3000A, little endian).

This file is part of GNU CC.

GNU CC is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 2, or (at your option)
any later version.

GNU CC is distributed in the hope that it will be useful,
but WITHOUT ANY WARRANTY; without even the implied warranty of
MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
GNU General Public License for more details.

You should have received a copy of the GNU General Public License
along with GNU CC; see the file COPYING.  If not, write to
the Free Software Foundation, 59 Temple Place - Suite 330,
Boston, MA 02111-1307, USA.  */

#include "mips/elfl.h"

/* The software floating-point functions have the names of libgcc, not
   those of the GOFAST library.  */
#undef INIT_TARGET_OPTABS

/* Compute in 32 bits on every host, constants in the compiler as well as
   #if expressions in cpp, which would otherwise take the largest integer
   type of the host.  */
#define HOST_BITS_PER_WIDE_INT 32
#define HOST_WIDE_INT int
#define unsigned_HOST_WIDE_INT unsigned int
