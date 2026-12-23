/* Definitions of target machine for GNU compiler.
   MIPS R5900 (the PlayStation 2's Emotion Engine), little endian ELF.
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

/* Pointers are 32 bits although longs are 64.  */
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
			| MASK_MIPS5900 | MASK_EE_DIV_BUG)

#undef MIPS_ISA_DEFAULT
#define MIPS_ISA_DEFAULT 3

#undef CPP_PREDEFINES
#define CPP_PREDEFINES \
  "-Dmips -DMIPSEL -DR5900 -D_mips -D_MIPSEL -D_R5900 -D__ee__"

#include "mips/abi64.h"

/* Integer arithmetic is done in at most 64 bits: an operation on a
   128-bit integer other than a move is an error (`unsupported wide
   integer operation').  */
#define MAX_INTEGER_COMPUTATION_MODE DImode

/* In the unwind information a general register has a column for each half
   of its 128 bits, as only some registers are saved whole: its own number
   for the lower half and that number plus 90 for the upper one.  */
#define DWARF_FRAME_HIGH_FIRST 90
#define DWARF_FRAME_REGISTERS (DWARF_FRAME_HIGH_FIRST + 32)
#define DWARF_FRAME_HIGH_REGNUM(REG, MODE)				\
  (GP_REG_P (REG) && GET_MODE_SIZE (MODE) == 16				\
   ? (int) (REG) + DWARF_FRAME_HIGH_FIRST : -1)
#define DWARF_FRAME_REG_SIZE(I)						\
  (GP_REG_P (I) || (I) >= DWARF_FRAME_HIGH_FIRST ? 8			\
   : (I) >= FIRST_PSEUDO_REGISTER ? 0					\
   : GET_MODE_SIZE (reg_raw_mode[I]))

/* The compiler named by -version and in the output of -fverbose-asm, so that
   it does not depend on the one that builds this compiler.  */
#define BUILD_COMPILER_VERSION "2.9-gnupro-99r1"

/* The driver's specs: the EABI and single float macros for the
   preprocessor, size_t and ptrdiff_t of 32 bits, and the ABI for
   gas.  */
#undef SUBTARGET_CPP_SPEC
#define SUBTARGET_CPP_SPEC "\
%{!mips1:%{!mips2:-U__mips -D__mips=3 -D__mips64}}\
%{!mabi=32: %{!mabi=n32: %{!mabi=64: -D__mips_eabi}}}\
%{!msoft-float: %{!mdouble-float : -D__mips_single_float}}"

#undef SUBTARGET_CPP_SIZE_SPEC
#define SUBTARGET_CPP_SIZE_SPEC \
  "-D__SIZE_TYPE__=\\ unsigned\\ int -D__PTRDIFF_TYPE__=\\ int"

#undef ABI_GAS_ASM_SPEC
#define ABI_GAS_ASM_SPEC \
  "%{mabi=*} %{!mabi=*:-mabi=eabi}"

/* gas needs the ISA of the o32 ABI.  */
#undef GAS_ASM_SPEC
#define GAS_ASM_SPEC "%{mcpu=*} %{m4650} %{mmad:-m4650} %{m3900} %{m5400} \
%{m5900} %{v} %{mgp32} %{mgp64} %(abi_gas_asm_spec) \
%{mabi=32:%{!mips*:-mips2}}"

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

/* Alignment beyond that of ASM_OUTPUT_ALIGN is given with `.p2align',
   with the padding limit if there is one (`\t.p2align 3,,7').  */
#define ASM_OUTPUT_MAX_SKIP_ALIGN(STREAM, LOG, MAX_SKIP)		\
  do {									\
    if ((LOG) != 0)							\
      {									\
	if ((MAX_SKIP) == 0)						\
	  fprintf (STREAM, "\t.p2align %d\n", (LOG));			\
	else								\
	  fprintf (STREAM, "\t.p2align %d,,%d\n", (LOG), (MAX_SKIP));	\
      }									\
  } while (0)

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

/* Common symbols give their alignment in bytes (`.comm c,1,1').  */
#undef ASM_OUTPUT_ALIGNED_DECL_COMMON
#define ASM_OUTPUT_ALIGNED_DECL_COMMON(STREAM, DECL, NAME, SIZE, ALIGN) \
  do {									\
    /* If the target wants uninitialized const declarations in		\
       .rdata then don't put them in .comm */				\
    if (TARGET_EMBEDDED_DATA && TARGET_UNINIT_CONST_IN_RODATA		\
	&& TREE_CODE (DECL) == VAR_DECL && TREE_READONLY (DECL)		\
	&& (DECL_INITIAL (DECL) == 0					\
	    || DECL_INITIAL (DECL) == error_mark_node))			\
      {									\
	if (TREE_PUBLIC (DECL) && DECL_NAME (DECL))			\
	  ASM_GLOBALIZE_LABEL (STREAM, NAME);				\
									\
	READONLY_DATA_SECTION ();					\
	ASM_OUTPUT_ALIGN (STREAM, floor_log2 ((ALIGN) / BITS_PER_UNIT)); \
	mips_declare_object (STREAM, NAME, "", ":\n\t.space\t%u\n",	\
			     (SIZE));					\
      }									\
    else								\
      {									\
	mips_declare_object (STREAM, NAME, "\n\t.comm\t", ",%u,",	\
			     (SIZE));					\
	fprintf (STREAM, "%u\n", (ALIGN) / BITS_PER_UNIT);		\
      }									\
  } while (0)

/* The stack is aligned on 16 bytes, frames and alloca, but for the 32
   and o64 ABIs, which keep their 8.  A local array or structure is
   aligned on 16 bytes (__alignof__ of a local `int p[2]' is 16).  */
#undef BIGGEST_ALIGNMENT
#define BIGGEST_ALIGNMENT 128
#undef STACK_BOUNDARY
#define STACK_BOUNDARY \
  ((mips_abi == ABI_32 || mips_abi == ABI_O64) ? 64 : 128)
#undef MIPS_STACK_ALIGN
#define MIPS_STACK_ALIGN(LOC)						\
  ((mips_abi == ABI_32 || mips_abi == ABI_O64)				\
   ? ((LOC) + 7) & ~7							\
   : ((LOC) + 15) & ~15)

/* 128-bit integers are one .octa holding the low 64 bits in hex; the
   assembler extends them with zeros (-1 is .octa 0xffffffffffffffff).  */
#define ASM_OUTPUT_QUADRUPLE_INT(STREAM,VALUE)				\
  do {									\
    fprintf (STREAM, "\t.octa\t");					\
    if (GET_CODE (VALUE) == CONST_INT)					\
      print_operand (STREAM, VALUE, 'X');				\
    else								\
      output_addr_const (STREAM, VALUE);				\
    fprintf (STREAM, "\n");						\
  } while (0)

/* Two instructions issue each cycle, as on the R5900, for every
   -mcpu.  */
#define ISSUE_RATE 2

/* The R5900's floating point unit truncates every result and has
   neither infinities nor NaNs: the largest exponent is that of ordinary
   numbers.  Constants are computed the same way in both precisions; the
   numbers below half of the smallest normalized one are zero.  */
#define ROUND_TOWARDS_ZERO 1
#define FLUSH_DENORMALS_TO_ZERO 1
#define NO_INFINITIES_OR_NANS
#define LARGEST_EXPONENT_IS_NORMAL(SIZE) ((SIZE) == 32)

/* The R5900 issues two instructions a cycle: with -fschedule-insns,
   fold turns long chains of one integer operation into balanced trees,
   whose operations can issue together.  */
#define FOLD_REGROUP_CHAINS 1

/* -fpack-struct makes what pointers point to unaligned too, and an
   unaligned load into a hard register is given that register as the
   target of extract_bit_field.  */
#define PACK_STRUCT_POINTERS_UNALIGNED 1
#define UNALIGNED_LOAD_INTO_HARD_REG

/* Copy loop exit tests of up to 30 insns to the loop entry.  */
#define LOOP_EXIT_TEST_MAX_INSNS 30
