/* Definitions of target machine for GNU compiler.
   MIPS R5900 (the Emotion Engine's CPU), little endian ELF.
   Copyright (C) 1999 Free Software Foundation, Inc.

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

/* The R5900 is a MIPS III CPU with 64-bit general registers (128 bits
   for its multimedia instructions), a single-precision FPU and a VU0
   coprocessor.  The compiler uses the EABI with 64-bit longs but 32-bit
   pointers.  */

#define MIPS_ABI_DEFAULT ABI_EABI
#define MIPS_CPU_STRING_DEFAULT "R5900"

/* Pointers are 32 bits, longs are 64.  */
#define Pmode SImode
#define POINTER_SIZE 32

/* Compute in a 64-bit HOST_WIDE_INT on every host, so that the
   constants in the output do not depend on the host.  */
#define HOST_BITS_PER_WIDE_INT 64
#define HOST_WIDE_INT long long

#include "mips/elfl64.h"

#undef TARGET_DEFAULT
#define TARGET_DEFAULT (MASK_GAS | MASK_SPLIT_ADDR		\
			| MASK_FLOAT64 | MASK_64BIT | MASK_SINGLE_FLOAT	\
			| MASK_MIPS5900)

#undef MIPS_ISA_DEFAULT
#define MIPS_ISA_DEFAULT 3

#undef CPP_PREDEFINES
#define CPP_PREDEFINES "-Dmips -DMIPSEL -DR5900 -D_mips -D_MIPSEL -D_R5900"

#include "mips/abi64.h"

/* The ee target words some of its option messages and help text itself, and
   takes -fident and -fno-ident as C options.  */
#define COMPAT_OPTION_TEXT

/* The driver's specs: the EABI and single float macros for the preprocessor,
   size_t and ptrdiff_t of 32 bits, and the ABI for gas.  */
#undef SUBTARGET_CPP_SPEC
#define SUBTARGET_CPP_SPEC "\
%{!mips1:%{!mips2:-U__mips -D__mips=3 -D__mips64}}\
%{!mabi=32: %{!mabi=n32: %{!mabi=64: -D__mips_eabi}}}\
%{!msoft-float: %{!mdouble-float : -D__mips_single_float}}"

#undef SUBTARGET_CPP_SIZE_SPEC
#define SUBTARGET_CPP_SIZE_SPEC \
  "-D__SIZE_TYPE__=\\ unsigned\\ int -D__PTRDIFF_TYPE__=\\ int"

#undef ABI_GAS_ASM_SPEC
#define ABI_GAS_ASM_SPEC "%{mabi=*} %{!mabi=*:-mabi=eabi}"

/* With the EABI, values in BLKmode wider than a word are returned in
   memory (structs of 12 or 16 bytes too), and other values wider than
   two words: a struct of one TImode field and the complex modes come
   back in registers but with -mgp32.  The other ABIs return values as
   abi64.h has it.  */
#undef RETURN_IN_MEMORY
#define RETURN_IN_MEMORY(TYPE)						\
  ((mips_abi == ABI_32 || mips_abi == ABI_O64)				\
   ? TYPE_MODE (TYPE) == BLKmode					\
   : mips_abi != ABI_EABI						\
   ? int_size_in_bytes (TYPE) > 16					\
   : TYPE_MODE (TYPE) == BLKmode					\
   ? int_size_in_bytes (TYPE) > UNITS_PER_WORD				\
   : int_size_in_bytes (TYPE) > 2 * UNITS_PER_WORD)

/* Uninitialized statics go to .bss (.sbss within -G): a label, then the
   alignment and the size, between .section and .previous.  */
#define ASM_OUTPUT_ALIGNED_LOCAL(STREAM, NAME, SIZE, ALIGN)		\
  do {									\
    fprintf (STREAM, "\t.section\t%s\n",				\
	     ((SIZE) > 0 && (SIZE) <= mips_section_threshold		\
	      ? ".sbss" : ".bss"));					\
    mips_declare_object (STREAM, NAME, "", ":\n", 0);			\
    ASM_OUTPUT_ALIGN (STREAM, floor_log2 ((ALIGN) / BITS_PER_UNIT));	\
    ASM_OUTPUT_SKIP (STREAM, (SIZE));					\
    fputs ("\t.previous\n", STREAM);					\
  } while (0)

/* Global constructors and destructors are public functions that the
   linker finds by name (collect2's way): no .ctors or .dtors sections.  */
#undef ASM_OUTPUT_CONSTRUCTOR
#undef ASM_OUTPUT_DESTRUCTOR

/* No one-only sections: template instances and vtables are weak
   symbols in the ordinary sections (.text, .rdata).  */
#undef MAKE_DECL_ONE_ONLY
#undef UNIQUE_SECTION_P

/* The extended profile header counts ten words.  */
#define PROFILE_EXTENDED_WORDS 10
