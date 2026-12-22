/* Definitions of target machine for GNU compiler.
   MIPS R5900 (the PlayStation 2's Emotion Engine) version, little endian
   ELF.
   Copyright (C) 1989, 90-98, 1999, 2000, 2001, 2002
   Free Software Foundation, Inc.
   Derived from the MIPS port, contributed by A. Lichnewsky
   (lich@inria.inria.fr), changed by Michael Meissner (meissner@osf.org).
   64 bit r4000 support by Ian Lance Taylor (ian@cygnus.com) and Brendan
   Eich (brendan@microunity.com).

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

/* The R5900 is a little endian MIPS III CPU with 64-bit general
   registers, 128 bits wide for its multimedia instructions, a second
   multiply/divide pipeline, a single-precision FPU and the VU0
   coprocessor.  This port generates code for it alone, for the EABI with
   64-bit longs and 32-bit pointers and for GNU as.  */

/* MIPS external variables defined in mips5900.c.  */

/* comparison type */
enum cmp_type {
  CMP_SI,				/* compare four byte integers */
  CMP_DI,				/* compare eight byte integers */
  CMP_SF,				/* compare single precision floats */
  CMP_DF,				/* compare double precision floats */
  CMP_MAX				/* max comparison type */
};

/* Which processor to schedule for.  */
enum processor_type {
  PROCESSOR_DEFAULT,
  PROCESSOR_R5900
};

/* Masks for the halves of a 32-bit constant.  */
#define BITMASK_HIGH	(((unsigned long)1) << 31)	/* 0x80000000 */
#define BITMASK_UPPER16	((unsigned long)0xffff << 16)	/* 0xffff0000 */
#define BITMASK_LOWER16	((unsigned long)0xffff)		/* 0x0000ffff */

/* Which type of block move to do (whether or not the last store is
   split out so it can fill a branch delay slot).  */

enum block_move_type {
  BLOCK_MOVE_NORMAL,			/* generate complete block move */
  BLOCK_MOVE_NOT_LAST,			/* generate all but last store */
  BLOCK_MOVE_LAST			/* generate just the last store */
};

extern char mips_reg_names[][8];	/* register names (a0 vs. $4).  */
extern char mips_print_operand_punct[256]; /* print_operand punctuation chars */
extern int num_source_filenames;	/* current .file # */
extern int inside_function;		/* != 0 if inside of a function */
extern int ignore_line_number;		/* != 0 if we are to ignore next .loc */
extern int file_in_function_warning;	/* warning given about .file in func */
extern int sdb_label_count;		/* block start/end next label # */
extern int sdb_begin_function_line;     /* Starting Line of current function */
extern int mips_section_threshold;	/* # bytes of data/sdata cutoff */
extern int sym_lineno;			/* sgi next label # for each stmt */
extern int set_noreorder;		/* # of nested .set noreorder's  */
extern int set_nomacro;			/* # of nested .set nomacro's  */
extern int set_noat;			/* # of nested .set noat's  */
extern int set_volatile;		/* # of nested .set volatile's  */
extern int mips_branch_likely;		/* emit 'l' after br (branch likely) */
extern int mips_dbx_regno[];		/* Map register # to debug register # */
extern struct rtx_def *branch_cmp[2];	/* operands for compare */
extern enum cmp_type branch_type;	/* what type of branch to use */
extern enum processor_type mips_arch;   /* which cpu to codegen for */
extern enum processor_type mips_tune;   /* which cpu to schedule for */
extern int mips_isa;			/* architectural level */
extern const char *mips_cpu_string;	/* for -mcpu=<xxx> */
extern const char *mips_arch_string;    /* for -march=<xxx> */
extern const char *mips_tune_string;    /* for -mtune=<xxx> */
extern const char *mips_isa_string;	/* for -mips{1,2,3,4} */
extern const char *mips_explicit_type_size_string; /* for -mexplicit-type-size */
extern const char *mips_vu0_string;	/* for -mvu0-use-vf<n>-vf<m> */
extern const char *mips_profile_function_string; /* for -mprofile-function */
extern int mips_split_addresses;	/* perform high/lo_sum support */
extern int dslots_load_total;		/* total # load related delay slots */
extern int dslots_load_filled;		/* # filled load delay slots */
extern int dslots_jump_filled;		/* # filled jump delay slots */
extern int num_refs[3];			/* # 1/2/3 word references */
extern const char *mips_cache_flush_func; /* for -mflush-func= and -mno-flush-func */

/* Functions to change what output section we are using.  */
extern void		rdata_section PARAMS ((void));
extern void		sdata_section PARAMS ((void));

/* Run-time compilation parameters selecting different hardware subsets.  */

extern int target_flags;

/* Macros used in the machine description to test the flags.  */

					/* Bits for real switches */
#define MASK_INT64	   0x00000001	/* ints are 64 bits */
#define MASK_LONG64	   0x00000002	/* longs are 64 bits */
#define MASK_SPLIT_ADDR	   0x00000004	/* Address splitting is enabled.  */
#define MASK_GPOPT	   0x00000008	/* Optimize for global pointer */
#define MASK_STATS	   0x00000010	/* print statistics to stderr */
#define MASK_MEMCPY	   0x00000020	/* call memcpy instead of inline code*/
#define MASK_SOFT_FLOAT	   0x00000040	/* software floating point */
#define MASK_LONG_CALLS	   0x00000080	/* Always call through a register */
#define MASK_NO_CHECK_ZERO_DIV \
			   0x00000100	/* divide by zero checking */
#define MASK_CHECK_RANGE_DIV \
			   0x00000200	/* divide result range checking */
#define MASK_NAME_REGS	   0x00000400	/* Use MIPS s/w reg name convention */
#define MASK_DIV_BUG	   0x00000800	/* Keep divides out of delay slots */

					/* Debug switches, not documented */
#define MASK_DEBUG	0		/* unused */

					/* Dummy switches used only in specs */
#define MASK_MIPS_TFILE	0		/* flag for mips-tfile usage */

					/* sizes of the integer types */
#define TARGET_INT64		(target_flags & MASK_INT64)
#define TARGET_LONG64		(target_flags & MASK_LONG64)

					/* Mips vs. GNU linker */
#define TARGET_SPLIT_ADDRESSES	(target_flags & MASK_SPLIT_ADDR)

					/* Reg. Naming in .s ($21 vs. $a0) */
#define TARGET_NAME_REGS	(target_flags & MASK_NAME_REGS)

					/* Optimize for Sdata/Sbss */
#define TARGET_GP_OPT		(target_flags & MASK_GPOPT)

					/* print program statistics */
#define TARGET_STATS		(target_flags & MASK_STATS)

					/* call memcpy instead of inline code */
#define TARGET_MEMCPY		(target_flags & MASK_MEMCPY)

					/* software floating point */
#define TARGET_SOFT_FLOAT	(target_flags & MASK_SOFT_FLOAT)
#define TARGET_HARD_FLOAT	(! TARGET_SOFT_FLOAT)

					/* always call through a register */
#define TARGET_LONG_CALLS	(target_flags & MASK_LONG_CALLS)

#define TARGET_NO_CHECK_ZERO_DIV (target_flags & MASK_NO_CHECK_ZERO_DIV)
#define TARGET_CHECK_RANGE_DIV  (target_flags & MASK_CHECK_RANGE_DIV)

					/* put two nops before div.s, sqrt.s
					   and rsqrt.s and keep them out of
					   delay slots */
#define TARGET_DIV_BUG		(target_flags & MASK_DIV_BUG)

/* Macro to define tables used to set the flags.
   This is a list in braces of pairs in braces,
   each pair being { "NAME", VALUE }
   where VALUE is the bits to set or minus the bits to clear.
   An empty string NAME is used to identify the default VALUE.  */

#define TARGET_SWITCHES							\
{									\
  {"no-crt0",          0,                                               \
     N_("No default crt0.o") },					 	\
  {"int64",		  MASK_INT64 | MASK_LONG64,			\
     N_("Use 64-bit int type")},					\
  {"long64",		  MASK_LONG64,					\
     N_("Use 64-bit long type")},					\
  {"long32",		 -(MASK_LONG64 | MASK_INT64),			\
     N_("Use 32-bit long type")},					\
  {"split-addresses",	  MASK_SPLIT_ADDR,				\
     N_("Optimize lui/addiu address loads")},				\
  {"no-split-addresses", -MASK_SPLIT_ADDR,				\
     N_("Don't optimize lui/addiu address loads")},			\
  {"rnames",		  MASK_NAME_REGS,				\
     N_("Use symbolic register names")},				\
  {"no-rnames",		 -MASK_NAME_REGS,				\
     N_("Don't use symbolic register names")},				\
  {"gpOPT",		  MASK_GPOPT,					\
     N_("Use GP relative sdata/sbss sections")},			\
  {"gpopt",		  MASK_GPOPT,					\
     N_("Use GP relative sdata/sbss sections")},			\
  {"no-gpOPT",		 -MASK_GPOPT,					\
     N_("Don't use GP relative sdata/sbss sections")},			\
  {"no-gpopt",		 -MASK_GPOPT,					\
     N_("Don't use GP relative sdata/sbss sections")},			\
  {"stats",		  MASK_STATS,					\
     N_("Output compiler statistics")},					\
  {"no-stats",		 -MASK_STATS,					\
     N_("Don't output compiler statistics")},				\
  {"memcpy",		  MASK_MEMCPY,					\
     N_("Don't optimize block moves")},					\
  {"no-memcpy",		 -MASK_MEMCPY,					\
     N_("Optimize block moves")},					\
  {"mips-tfile",	  MASK_MIPS_TFILE,				\
     N_("Use mips-tfile asm postpass")},				\
  {"no-mips-tfile",	 -MASK_MIPS_TFILE,				\
     N_("Don't use mips-tfile asm postpass")},				\
  {"soft-float",	  MASK_SOFT_FLOAT,				\
     N_("Use software floating point")},				\
  {"hard-float",	 -MASK_SOFT_FLOAT,				\
     N_("Use hardware floating point")},				\
  {"long-calls",	  MASK_LONG_CALLS,				\
     N_("Use indirect calls")},						\
  {"no-long-calls",	 -MASK_LONG_CALLS,				\
     N_("Don't use indirect calls")},					\
  {"check-zero-division",-MASK_NO_CHECK_ZERO_DIV,			\
     N_("Trap on integer divide by zero")},				\
  {"no-check-zero-division", MASK_NO_CHECK_ZERO_DIV,			\
     N_("Don't trap on integer divide by zero")},			\
  {"check-range-division",MASK_CHECK_RANGE_DIV,				\
     N_("Trap on integer divide overflow")},				\
  {"no-check-range-division",-MASK_CHECK_RANGE_DIV,			\
     N_("Don't trap on integer divide overflow")},			\
  {"handle-ee-div-pipeline-bug", MASK_DIV_BUG,				\
     N_("Don't put divide insns in branch delay slot")},		\
  {"no-handle-ee-div-pipeline-bug", -MASK_DIV_BUG,			\
     N_("Put divide insns in branch delay slot")},			\
  {"debug",		  MASK_DEBUG,					\
     NULL},								\
  {"debuga",		  MASK_DEBUG,					\
     NULL},								\
  {"debugb",		  MASK_DEBUG,					\
     NULL},								\
  {"debugc",		  MASK_DEBUG,					\
     NULL},								\
  {"debugd",		  MASK_DEBUG,					\
     NULL},								\
  {"debuge",		  MASK_DEBUG,					\
     NULL},								\
  {"debugf",		  MASK_DEBUG,					\
     NULL},								\
  {"debugg",		  MASK_DEBUG,					\
     NULL},								\
  {"debugh",		  MASK_DEBUG,					\
     NULL},								\
  {"debugi",		  MASK_DEBUG,					\
     NULL},								\
  {"",			  TARGET_DEFAULT,				\
     NULL},								\
}

/* Default target_flags if no switches are specified  */

#ifndef TARGET_DEFAULT
#define TARGET_DEFAULT (MASK_SPLIT_ADDR | MASK_DIV_BUG)
#endif

#define MIPS_ISA_DEFAULT 3

#define MULTILIB_DEFAULTS { "EL", "mips3" }

/* We must pass -EL to the linker by default for little endian embedded
   targets using linker scripts with a OUTPUT_FORMAT line.  Otherwise, the
   linker will default to using big-endian output files.  The OUTPUT_FORMAT
   line must be in the linker script, otherwise -EB/-EL will not work.  */

#define ENDIAN_SPEC "%{!EB:%{!meb:-EL}} %{EB|meb:-EB}"

#define TARGET_OPTIONS							\
{									\
  { "vu0-use-",	&mips_vu0_string,					\
      N_("vu0-use-REG1-REG2; use only vu0 registers between REG1 and REG2, inclusive")}, \
  { "cpu=",	&mips_cpu_string,					\
      N_("Specify CPU for scheduling purposes")},			\
  { "tune=",    &mips_tune_string,					\
      N_("Specify CPU for scheduling purposes")},                       \
  { "arch=",    &mips_arch_string,                                      \
      N_("Specify CPU for code generation purposes")},                  \
  { "ips",	&mips_isa_string,					\
      N_("Specify a Standard MIPS ISA")},				\
  { "explicit-type-size", &mips_explicit_type_size_string,		\
      NULL},								\
  { "no-flush-func", &mips_cache_flush_func,				\
      N_("Don't call any cache flush functions")},			\
  { "flush-func=", &mips_cache_flush_func,				\
      N_("Specify cache flush function")},				\
  { "profile-function", &mips_profile_function_string,			\
      N_("Specify a function names for profiling")},			\
}

/* Switch  Recognition by gcc.c.  Add -G xx support */

#undef  SWITCH_TAKES_ARG
#define SWITCH_TAKES_ARG(CHAR)						\
  (DEFAULT_SWITCH_TAKES_ARG (CHAR) || (CHAR) == 'G')

/* Handle -G, and set up all of the tables referenced in the other
   macros.  */

#define OVERRIDE_OPTIONS override_options ()

/* Forget the registers that the built-in functions use across insns.  */

#define INIT_EXPANDERS mips_init_expanders ()

/* Without an FPU its registers are not used.  The VU0 registers are used
   as far as -mvu0-use- says.  */

#define CONDITIONAL_REGISTER_USAGE mips_conditional_register_usage ()

/* Show we can debug even without a frame pointer.  */
#define CAN_DEBUG_WITHOUT_FP

/* Tell collect what flags to pass to nm.  */
#ifndef NM_FLAGS
#define NM_FLAGS "-Bn"
#endif

/* Names to predefine in the preprocessor for this target machine.  */

#define CPP_PREDEFINES \
  "-Dmips -DMIPSEL -DR5900 -D_mips -D_MIPSEL -D_R5900 -D__ee__"

/* Assembler specs.  */

/* MIPS_AS_ASM_SPEC is passed when using the MIPS assembler rather
   than gas.  */

#define MIPS_AS_ASM_SPEC "\
%{!.s:-nocpp} %{.s: %{cpp} %{nocpp}} \
%{pipe: %e-pipe is not supported} \
%{K} %(subtarget_mips_as_asm_spec)"

/* SUBTARGET_MIPS_AS_ASM_SPEC is passed when using the MIPS assembler
   rather than gas.  */

#define SUBTARGET_MIPS_AS_ASM_SPEC "%{v}"

/* GAS_ASM_SPEC is passed when using gas, rather than the MIPS
   assembler.  */

#define GAS_ASM_SPEC "%{march=*} %{mtune=*} %{mcpu=*} %{m5900}  %{v} %{mgp32} %{mgp64} %(abi_gas_asm_spec)"

#define ABI_GAS_ASM_SPEC ""

/* TARGET_ASM_SPEC is used to select either MIPS_AS_ASM_SPEC or
   GAS_ASM_SPEC.  */

#define TARGET_ASM_SPEC "\
%{mmips-as: %(mips_as_asm_spec)} \
%{!mmips-as: %(gas_asm_spec)}"

/* SUBTARGET_ASM_OPTIMIZING_SPEC handles passing optimization options
   to the assembler.  */
#define SUBTARGET_ASM_OPTIMIZING_SPEC "\
%{noasmopt:-O0} \
%{!noasmopt:%{O:-O2} %{O1:-O2} %{O2:-O2} %{O3:-O3}}"

/* SUBTARGET_ASM_DEBUGGING_SPEC handles passing debugging options to
   the assembler.  */
#define SUBTARGET_ASM_DEBUGGING_SPEC "\
%{g} %{g0} %{g1} %{g2} %{g3} \
%{ggdb:-g} %{ggdb0:-g0} %{ggdb1:-g1} %{ggdb2:-g2} %{ggdb3:-g3} \
%{gstabs:-g} %{gstabs0:-g0} %{gstabs1:-g1} %{gstabs2:-g2} %{gstabs3:-g3} \
%{gstabs+:-g} %{gstabs+0:-g0} %{gstabs+1:-g1} %{gstabs+2:-g2} %{gstabs+3:-g3} \
%{gcoff:-g} %{gcoff0:-g0} %{gcoff1:-g1} %{gcoff2:-g2} %{gcoff3:-g3} \
%{gdwarf-2:-g} %{gdwarf-20:-g0} %{gdwarf-21:-g1} %{gdwarf-22:-g2} %{gdwarf-23:-g3} \
%{!gdwarf*:-mdebug} %{gdwarf*:-no-mdebug}"

/* SUBTARGET_ASM_SPEC is always passed to the assembler.  */

#define SUBTARGET_ASM_SPEC ""

/* ASM_SPEC is the set of arguments to pass to the assembler.  */

#undef ASM_SPEC
#define ASM_SPEC "\
%{G*} %{EB} %{EL} %{mips1} %{mips2} %{mips3} %{mips4} %{mips32} %{mips64}\
%(subtarget_asm_optimizing_spec) \
%(subtarget_asm_debugging_spec) \
%{membedded-pic} \
%{mabi=32:-32}%{mabi=o32:-32}%{mabi=n32:-n32}%{mabi=64:-64}%{mabi=n64:-64} \
%(target_asm_spec) \
%(subtarget_asm_spec)"

/* Run mips-tfile after the MIPS assembler to stuff the debug information
   into the object file.  */

#define ASM_FINAL_SPEC "\
%{mmips-as: %{!mno-mips-tfile: \
	\n mips-tfile %{v*: -v} \
		%{K: -I %b.o~} \
		%{!K: %{save-temps: -I %b.o~}} \
		%{c:%W{o*}%{!o*:-o %b.o}}%{!c:-o %U.o} \
		%{.s:%i} %{!.s:%g.s}}}"

/* Don't set the target flags, this is done by the linker script */
#define LIB_SPEC ""

/* Extra switches sometimes passed to the linker.  */
/* ??? The bestGnum will never be passed to the linker, because the gcc driver
  will interpret it as a -b option.  */

#define LINK_SPEC "\
%(endian_spec) \
%{G*} %{mips1} %{mips2} %{mips3} %{mips4} %{mips32} %{mips64} \
%{bestGnum} %{shared} %{non_shared}"

#define STARTFILE_SPEC "crti%O%s crtbegin%O%s %{!mno-crt0:crt0%O%s}"
#define ENDFILE_SPEC "crtend%O%s crtn%O%s"

/* Specs for the compiler proper */

#define SUBTARGET_CC1_SPEC ""

/* Deal with historic options.  */
#define CC1_CPU_SPEC "\
%{!mcpu*: \
%{m3900:-march=r3900 -mips1 -mfp32 -mgp32 \
%n`-m3900' is deprecated. Use `-march=r3900' instead.\n} \
%{m5900:-march=r5900 -msingle-float -mhandle-ee-div-pipeline-bug \
%n`-m5900' is deprecated. Use `-march=r5900' instead.\n} \
%{m5400:-march=r5400 \
%n`-m5400' is deprecated. Use `-march=r5400' instead.\n} \
%{m4650:-march=r4650 -mmad -msingle-float \
%n`-m4650' is deprecated. Use `-march=r4650' instead.\n}}"

/* CC1_SPEC is the set of arguments to pass to the compiler proper.  */

#define CC1_SPEC "\
%{gline:%{!g:%{!g0:%{!g1:%{!g2: -g1}}}}} \
%{mips1:-mfp32 -mgp32} %{mips2:-mfp32 -mgp32}\
%{mips3:%{!msingle-float:%{!m4650:-mfp64}} -mgp64} \
%{mips4:%{!msingle-float:%{!m4650:-mfp64}} -mgp64} \
%{mips32:-mfp32 -mgp32} \
%{mips64:%{!msingle-float:%{!m4650:-mfp64}} -mgp64} \
%{mfp64:%{msingle-float:%emay not use both -mfp64 and -msingle-float}} \
%{mfp64:%{m4650:%emay not use both -mfp64 and -m4650}} \
%{mint64|mlong64|mlong32:-mexplicit-type-size }\
%{mgp32: %{mfp64:%emay not use both -mgp32 and -mfp64} %{!mfp32: -mfp32}} \
%{G*} %{EB:-meb} %{EL:-mel} %{EB:%{EL:%emay not use both -EB and -EL}} \
%{pic-none:   -mno-half-pic} \
%{pic-lib:    -mhalf-pic} \
%{pic-extern: -mhalf-pic} \
%{pic-calls:  -mhalf-pic} \
%{save-temps: } \
%(subtarget_cc1_spec) \
%(cc1_cpu_spec)"

/* Preprocessor specs.  */

/* Size_t and ptrdiff_t have 32 bits.  */

#define SUBTARGET_CPP_SIZE_SPEC \
  "-D__SIZE_TYPE__=\\ unsigned\\ int -D__PTRDIFF_TYPE__=\\ int"

#define LONG_MAX_SPEC "\
%{mlong64:-D__LONG_MAX__=9223372036854775807L}\
%{!mlong64:\
 %{mabi=eabi|!mabi=*:\
  %{!mips1:%{!mips2:%{!mips32:%{!mgp32:%{!mlong32: \
    -D__LONG_MAX__=9223372036854775807L}}}}}}}\
"

/* I would rather put this in CPP_PREDEFINES, but the gcc driver
   doesn't handle -U options in CPP_PREDEFINES.  */
#define SUBTARGET_CPP_SPEC "\
%{!mips1:%{!mips2:-U__mips -D__mips=3 -D__mips64}}\
%{!mabi=32: %{!mabi=n32: %{!mabi=64: -D__mips_eabi}}}\
%{!msoft-float: %{!mdouble-float : -D__mips_single_float}}"

#define CPP_FPR_SPEC "-D__mips_fpr=32"

/* For C++ we need to ensure that _LANGUAGE_C_PLUS_PLUS is defined independent
   of the source file extension.  */
#undef CPLUSPLUS_CPP_SPEC
#define CPLUSPLUS_CPP_SPEC "\
-D__LANGUAGE_C_PLUS_PLUS -D_LANGUAGE_C_PLUS_PLUS \
%(cpp) \
"

/* CPP_SPEC is the set of arguments to pass to the preprocessor.  */

#define CPP_SPEC "\
%{.m:	-D__LANGUAGE_OBJECTIVE_C -D_LANGUAGE_OBJECTIVE_C -D__LANGUAGE_C -D_LANGUAGE_C} \
%{.S|.s: -D__LANGUAGE_ASSEMBLY -D_LANGUAGE_ASSEMBLY %{!ansi:-DLANGUAGE_ASSEMBLY}} \
%{!.S: %{!.s: %{!.cc: %{!.cxx: %{!.cpp: %{!.cp: %{!.c++: %{!.C: %{!.m: -D__LANGUAGE_C -D_LANGUAGE_C %{!ansi:-DLANGUAGE_C}}}}}}}}}} \
%(subtarget_cpp_size_spec) \
%{mips3:-U__mips -D__mips=3 -D__mips64} \
%{mips4:-U__mips -D__mips=4 -D__mips64} \
%{mips32:-U__mips -D__mips=32} \
%{mips64:-U__mips -D__mips=64 -D__mips64} \
%{mgp32:-U__mips64} %{mgp64:-D__mips64} \
%{mfp32:-D__mips_fpr=32} %{mfp64:-D__mips_fpr=64} %{!mfp32: %{!mfp64: %{mgp32:-D__mips_fpr=32} %{!mgp32: %(cpp_fpr_spec)}}} \
%{msingle-float:%{!msoft-float:-D__mips_single_float}} \
%{m4650:%{!msoft-float:-D__mips_single_float}} \
%{msoft-float:-D__mips_soft_float} \
%{mabi=eabi:-D__mips_eabi} \
%{EB:-UMIPSEL -U_MIPSEL -U__MIPSEL -U__MIPSEL__ -D_MIPSEB -D__MIPSEB -D__MIPSEB__ %{!ansi:-DMIPSEB}} \
%{EL:-UMIPSEB -U_MIPSEB -U__MIPSEB -U__MIPSEB__ -D_MIPSEL -D__MIPSEL -D__MIPSEL__ %{!ansi:-DMIPSEL}} \
%(long_max_spec) \
%(subtarget_cpp_spec) "

/* This macro defines names of additional specifications to put in the specs
   that can be used in various specifications like CC1_SPEC.  */

#define EXTRA_SPECS							\
  { "subtarget_cc1_spec", SUBTARGET_CC1_SPEC },				\
  { "cc1_cpu_spec", CC1_CPU_SPEC},                                      \
  { "subtarget_cpp_spec", SUBTARGET_CPP_SPEC },				\
  { "subtarget_cpp_size_spec", SUBTARGET_CPP_SIZE_SPEC },		\
  { "long_max_spec", LONG_MAX_SPEC },					\
  { "cpp_fpr_spec", CPP_FPR_SPEC },					\
  { "mips_as_asm_spec", MIPS_AS_ASM_SPEC },				\
  { "gas_asm_spec", GAS_ASM_SPEC },					\
  { "abi_gas_asm_spec", ABI_GAS_ASM_SPEC },                             \
  { "target_asm_spec", TARGET_ASM_SPEC },				\
  { "subtarget_mips_as_asm_spec", SUBTARGET_MIPS_AS_ASM_SPEC }, 	\
  { "subtarget_asm_optimizing_spec", SUBTARGET_ASM_OPTIMIZING_SPEC },	\
  { "subtarget_asm_debugging_spec", SUBTARGET_ASM_DEBUGGING_SPEC },	\
  { "subtarget_asm_spec", SUBTARGET_ASM_SPEC },				\
  { "endian_spec", ENDIAN_SPEC },

/* All headers of the target are in $(tooldir)/include, none in
   $(tooldir)/sys-include.  */

#undef CROSS_INCLUDE_DIR

/* Print subsidiary information on the compiler version in use.  */

#define MIPS_VERSION "[AL 1.1, MM 40]"

#define MACHINE_TYPE "BSD Mips"

/* The compiler named by -version and in the output of -fverbose-asm, so that
   it does not depend on the one that builds this compiler.  */
#define BUILD_COMPILER_VERSION "3.2.2 20030222 (Red Hat Linux 3.2.2-5)"

#define TARGET_VERSION \
  fprintf (stderr, " %s %s", MIPS_VERSION, MACHINE_TYPE)

/* Debugging information.  */

#define SDB_DEBUGGING_INFO		/* generate info for mips-tfile */
#define DBX_DEBUGGING_INFO		/* generate stabs */
#define MIPS_DEBUGGING_INFO		/* MIPS specific debugging info */
#define DWARF2_DEBUGGING_INFO 1
#define PREFERRED_DEBUGGING_TYPE DBX_DEBUG

/* By default, turn on GDB extensions.  */
#define DEFAULT_GDB_EXTENSIONS 1

/* The assembler is GNU as: it takes .uleb128 and .sleb128, and builds the
   line number table from .file and .loc directives.  */
#undef HAVE_AS_LEB128
#define HAVE_AS_LEB128 1
#undef HAVE_AS_DWARF2_DEBUG_LINE
#define HAVE_AS_DWARF2_DEBUG_LINE 1
#undef HAVE_GAS_SHF_MERGE
#define HAVE_GAS_SHF_MERGE 1

#define ASM_STABS_OP	"\t.stabs\t"
#define ASM_STABN_OP	"\t.stabn\t"
#define ASM_STABD_OP	"\t.stabd\t"

#define LOCAL_LABEL_PREFIX	"$"

#undef USER_LABEL_PREFIX
#define USER_LABEL_PREFIX	""

/* Forward references to tags are allowed.  */
#define SDB_ALLOW_FORWARD_REFERENCES

/* Unknown tags are also allowed.  */
#define SDB_ALLOW_UNKNOWN_REFERENCES

/* On Sun 4, this limit is 2048.  We use 1500 to be safe,
   since the length can run past this up to a continuation point.  */
#undef DBX_CONTIN_LENGTH
#define DBX_CONTIN_LENGTH 1500

/* How to renumber registers for dbx and gdb. */
#define DBX_REGISTER_NUMBER(REGNO)					\
  ((REGNO) < FIRST_PSEUDO_REGISTER ? mips_dbx_regno[ (REGNO) ] : 0)

/* The mapping from gcc register number to DWARF 2 CFA column number.
   This mapping does not allow for tracking register 0, since SGI's broken
   dwarf reader thinks column 0 is used for the frame address, but since
   register 0 is fixed this is not a problem.  */
#define DWARF_FRAME_REGNUM(REG) (REG)

/* The DWARF 2 CFA column which tracks the return address.  */
#define DWARF_FRAME_RETURN_COLUMN (GP_REG_FIRST + 31)

/* Before the prologue, RA lives in r31.  */
#define INCOMING_RETURN_ADDR_RTX  gen_rtx_REG (VOIDmode, GP_REG_FIRST + 31)

/* Describe how we implement __builtin_eh_return.  */
#define EH_RETURN_DATA_REGNO(N) ((N) < 4 ? (N) + GP_ARG_FIRST : INVALID_REGNUM)
#define EH_RETURN_STACKADJ_RTX  gen_rtx_REG (Pmode, GP_REG_FIRST + 3)

/* Offsets recorded in opcodes are a multiple of this alignment factor. */
#define DWARF_CIE_DATA_ALIGNMENT 4

/* Overrides for the COFF debug format.  */
#define PUT_SDB_SCL(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.scl\t%d;", (a));	\
} while (0)

#define PUT_SDB_INT_VAL(a)				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.val\t");		\
  fprintf (asm_out_text_file, HOST_WIDE_INT_PRINT_DEC, (HOST_WIDE_INT)(a)); \
  fprintf (asm_out_text_file, ";");			\
} while (0)

#define PUT_SDB_VAL(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fputs ("\t.val\t", asm_out_text_file);		\
  output_addr_const (asm_out_text_file, (a));		\
  fputc (';', asm_out_text_file);			\
} while (0)

#define PUT_SDB_DEF(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.def\t");		\
  ASM_OUTPUT_LABELREF (asm_out_text_file, a); 		\
  fputc (';', asm_out_text_file);			\
} while (0)

#define PUT_SDB_PLAIN_DEF(a)				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.def\t.%s;", (a));	\
} while (0)

#define PUT_SDB_ENDEF					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.endef\n");		\
} while (0)

/* We need to use .esize and .etype instead of .size and .type to
   avoid conflicting with ELF directives.  */
#define PUT_SDB_TYPE(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.etype\t0x%x;", (a));	\
} while (0)

#define PUT_SDB_SIZE(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.esize\t");		\
  fprintf (asm_out_text_file, HOST_WIDE_INT_PRINT_DEC, (HOST_WIDE_INT) (a)); \
  fprintf (asm_out_text_file, ";");		       	\
} while (0)

#define PUT_SDB_DIM(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.dim\t%d;", (a));	\
} while (0)

#define PUT_SDB_START_DIM				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.dim\t");		\
} while (0)

#define PUT_SDB_NEXT_DIM(a)				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "%d,", a);		\
} while (0)

#define PUT_SDB_LAST_DIM(a)				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "%d;", a);		\
} while (0)

#define PUT_SDB_TAG(a)					\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file, "\t.tag\t");		\
  ASM_OUTPUT_LABELREF (asm_out_text_file, a); 		\
  fputc (';', asm_out_text_file);			\
} while (0)

/* For block start and end, we create labels, so that
   later we can figure out where the correct offset is.
   The normal .ent/.end serve well enough for functions,
   so those are just commented out.  */

#define PUT_SDB_BLOCK_START(LINE)			\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file,				\
	   "%sLb%d:\n\t.begin\t%sLb%d\t%d\n",		\
	   LOCAL_LABEL_PREFIX,				\
	   sdb_label_count,				\
	   LOCAL_LABEL_PREFIX,				\
	   sdb_label_count,				\
	   (LINE));					\
  sdb_label_count++;					\
} while (0)

#define PUT_SDB_BLOCK_END(LINE)				\
do {							\
  extern FILE *asm_out_text_file;			\
  fprintf (asm_out_text_file,				\
	   "%sLe%d:\n\t.bend\t%sLe%d\t%d\n",		\
	   LOCAL_LABEL_PREFIX,				\
	   sdb_label_count,				\
	   LOCAL_LABEL_PREFIX,				\
	   sdb_label_count,				\
	   (LINE));					\
  sdb_label_count++;					\
} while (0)

#define PUT_SDB_FUNCTION_START(LINE)

#define PUT_SDB_FUNCTION_END(LINE)            		\
do {                                                  	\
  extern FILE *asm_out_text_file;             		\
  ASM_OUTPUT_SOURCE_LINE (asm_out_text_file, LINE + sdb_begin_function_line); \
} while (0)

#define PUT_SDB_EPILOGUE_END(NAME)

#define PUT_SDB_SRC_FILE(FILENAME) 			\
do {							\
  extern FILE *asm_out_text_file;			\
  output_file_directive (asm_out_text_file, (FILENAME)); \
} while (0)

#define SDB_GENERATE_FAKE(BUFFER, NUMBER) \
  sprintf ((BUFFER), ".%dfake", (NUMBER));

/* Correct the offset of automatic variables and arguments.  Note that
   the MIPS debug format wants all automatic variables and arguments
   to be in terms of the virtual frame pointer (stack pointer before
   any adjustment in the function), while the MIPS 3.0 linker wants
   the frame pointer to be the stack pointer after the initial
   adjustment.  */

#define DEBUGGER_AUTO_OFFSET(X)				\
  mips_debugger_offset (X, (HOST_WIDE_INT) 0)
#define DEBUGGER_ARG_OFFSET(OFFSET, X)			\
  mips_debugger_offset (X, (HOST_WIDE_INT) OFFSET)

/* Tell collect that the object format is ECOFF */
#define OBJECT_FORMAT_ELF
#define OBJECT_FORMAT_COFF	/* Object file looks like COFF */
#define EXTENDED_COFF		/* ECOFF, not normal coff */

/* Target machine storage layout */

#define BITS_BIG_ENDIAN 0
#define BYTES_BIG_ENDIAN 0
#define WORDS_BIG_ENDIAN 0
#define LIBGCC2_WORDS_BIG_ENDIAN 0

/* A general register is a word of 64 bits to most of the compiler; one
   register holds a 128-bit value whole.  */
#define MAX_BITS_PER_WORD 64
#define UNITS_PER_WORD 8

/* The vector modes of the 128-bit registers.  */
#define VECTOR_MODE_SUPPORTED_P(MODE)					\
  ((MODE) == V16QImode || (MODE) == V8HImode || (MODE) == V4SImode	\
   || (MODE) == V2DImode || (MODE) == V4SFmode)

/* There is no arithmetic on 128-bit integers.  */
#define MAX_INTEGER_COMPUTATION_MODE DImode
#define MIN_UNITS_PER_WORD 4

/* The floating point registers are 32 bits wide.  */
#define UNITS_PER_FPREG 4

/* A C expression for the size in bits of the type `int' on the
   target machine.  */
#define INT_TYPE_SIZE (TARGET_INT64 ? 64 : 32)

/* Tell the preprocessor the maximum size of wchar_t.  */
#define MAX_WCHAR_TYPE_SIZE 64

#define SHORT_TYPE_SIZE 16
#define LONG_TYPE_SIZE (TARGET_LONG64 ? 64 : 32)
#define MAX_LONG_TYPE_SIZE 64
#define LONG_LONG_TYPE_SIZE 64
#define FLOAT_TYPE_SIZE 32
#define DOUBLE_TYPE_SIZE 64
#define LONG_DOUBLE_TYPE_SIZE 64

/* Width in bits of a pointer.  */
#define POINTER_SIZE 32

/* Allocation boundary (in *bits*) for storing pointers in memory.  */
#define POINTER_BOUNDARY 32

/* Allocation boundary (in *bits*) for storing arguments in argument list.  */
#define PARM_BOUNDARY 64

/* Allocation boundary (in *bits*) for the code of a function.  */
#define FUNCTION_BOUNDARY 32

/* Pointers to member functions have the bit for a virtual function in the
   adjustment of `this', not in the address.  */
#define TARGET_PTRMEMFUNC_VBIT_LOCATION ptrmemfunc_vbit_in_delta

/* Alignment of field after `int : 0' in a structure.  */
#define EMPTY_FIELD_BOUNDARY 32

/* Every structure's size must be a multiple of this.  */
#define STRUCTURE_SIZE_BOUNDARY 8

/* There is no point aligning anything to a rounder boundary than this.  */
#define BIGGEST_ALIGNMENT 128

/* Biggest alignment supported by the object file format of this
   machine.  */
#define MAX_OFILE_ALIGNMENT (32768*8)

/* Set this nonzero if move instructions will actually fail to work
   when given unaligned data.  */
#define STRICT_ALIGNMENT 1

/* The alignment required for a bit-field container is that of its
   declared type.  */
#define PCC_BITFIELD_TYPE_MATTERS 1

/* If defined, a C expression to compute the alignment given to a
   constant that is being placed in memory.  CONSTANT is the constant
   and ALIGN is the alignment that the object would ordinarily have.
   The value of this macro is used instead of that alignment to align
   the object.  This makes string constants word aligned so that strcpy
   calls that copy constants can be done inline.  */

#define CONSTANT_ALIGNMENT(EXP, ALIGN)					\
  ((TREE_CODE (EXP) == STRING_CST  || TREE_CODE (EXP) == CONSTRUCTOR)	\
   && (ALIGN) < BITS_PER_WORD ? BITS_PER_WORD : (ALIGN))

/* If defined, a C expression to compute the alignment for a static
   variable.  TYPE is the data type, and ALIGN is the alignment that
   the object would ordinarily have.  Word align the start of arrays and
   structures so that block moves of them use whole words.  */

#undef DATA_ALIGNMENT
#define DATA_ALIGNMENT(TYPE, ALIGN)					\
  ((((ALIGN) < BITS_PER_WORD)						\
    && (TREE_CODE (TYPE) == ARRAY_TYPE					\
	|| TREE_CODE (TYPE) == UNION_TYPE				\
	|| TREE_CODE (TYPE) == RECORD_TYPE)) ? BITS_PER_WORD : (ALIGN))

/* Force right-alignment for small varargs in 32 bit little_endian mode */
#define PAD_VARARGS_DOWN 0

/* Arguments declared as 'char' or 'short' in a prototype should be
   passed as 'int's.  */
#define PROMOTE_PROTOTYPES 1

/* Define this macro if an argument declared as `char' or `short' in a
   prototype should actually be passed as an `int'.  */
#define WORD_REGISTER_OPERATIONS

/* Define if loading in MODE, an integral mode narrower than BITS_PER_WORD
   will either zero-extend or sign-extend.  The value of this macro should
   be the code that says which one of the two operations is implicitly
   done, NIL if none.

   When in 64 bit mode, mips_move_1word will sign extend SImode and CCmode
   moves.  All other referces are zero extended.  */
#define LOAD_EXTEND_OP(MODE)						\
  ((MODE) == SImode || (MODE) == CCmode ? SIGN_EXTEND			\
   : (MODE) == SFmode && TARGET_SOFT_FLOAT ? NIL : ZERO_EXTEND)

/* Define this macro if it is advisable to hold scalars in registers
   in a wider mode than that declared by the program.  In such cases,
   the value is constrained to be within the bounds of the declared
   type, but kept valid in the wider mode.  The signedness of the
   extension may differ from that of the type.

   We promote any value smaller than SImode up to SImode.  */

#define PROMOTE_MODE(MODE, UNSIGNEDP, TYPE)	\
  if (GET_MODE_CLASS (MODE) == MODE_INT		\
      && GET_MODE_SIZE (MODE) < 4)		\
    (MODE) = SImode;

/* Define this if function arguments should also be promoted using the above
   procedure.  */

#define PROMOTE_FUNCTION_ARGS

/* Likewise, if the function return value is promoted.  */

#define PROMOTE_FUNCTION_RETURN

/* Standard register usage.  */

/* Number of actual hardware registers.
   The hardware registers are assigned numbers for the compiler
   from 0 to just below FIRST_PSEUDO_REGISTER.

   0 - 31	32 general registers
   32 - 63	32 floating point registers
   64 - 67	HI, LO, HI1 and LO1: the multiply/divide registers of the
		first and the second pipeline
   68		the floating point condition
   69		the return address pointer, always eliminated
   70		the argument pointer, always eliminated
   71		the floating point accumulator
   72		the shift amount register
   73 - 75	unused
   76 - 79	the VU0 registers ACC, Q, I and R
   80 - 111	the COP0 registers
   112 - 143	the VU0 registers vf0 to vf31  */

#define FIRST_PSEUDO_REGISTER 144

/* 1 for registers that have pervasive standard uses
   and are not available for the register allocator.  The VU0 registers
   are fixed too unless -mvu0-use- names them.  */

#define FIXED_REGISTERS							\
{									\
  1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1,	\
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  0, 0, 0, 0, 1, 1, 1, 0, 1, 1, 1, 1, 0, 0, 0, 0,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0	\
}

/* 1 for registers not available across function calls.
   These must include the FIXED_REGISTERS and also any
   registers that can be used without being saved.  */

#define CALL_USED_REGISTERS						\
{									\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 0, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1	\
}

/* Like `CALL_USED_REGISTERS' but used to overcome a historical
   problem which makes CALL_USED_REGISTERS *always* include
   all the FIXED_REGISTERS.  */

#define CALL_REALLY_USED_REGISTERS					\
{									\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 1, 1, 0, 1, 0, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,	\
  1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1	\
}

/* Internal macros to classify a register number as to whether it's a
   general purpose register, a floating point register, a
   multiply/divide register, or a VU0 register.  */

#define GP_REG_FIRST 0
#define GP_REG_LAST  31
#define GP_REG_NUM   (GP_REG_LAST - GP_REG_FIRST + 1)
#define GP_DBX_FIRST 0

#define FP_REG_FIRST 32
#define FP_REG_LAST  63
#define FP_REG_NUM   (FP_REG_LAST - FP_REG_FIRST + 1)
#define FP_DBX_FIRST ((write_symbols == DBX_DEBUG) ? 38 : 32)

#define MD_REG_FIRST 64
#define MD_REG_LAST  67
#define MD_REG_NUM   (MD_REG_LAST - MD_REG_FIRST + 1)

#define COP0_REG_FIRST 80
#define COP0_REG_LAST  111
#define COP0_REG_NUM   (COP0_REG_LAST - COP0_REG_FIRST + 1)

#define VU_REG_FIRST 112
#define VU_REG_LAST  143
#define VU_REG_NUM   (VU_REG_LAST - VU_REG_FIRST + 1)

#define AT_REGNUM	(GP_REG_FIRST + 1)
#define HI_REGNUM	(MD_REG_FIRST + 0)
#define LO_REGNUM	(MD_REG_FIRST + 1)
#define HI1_REGNUM	(MD_REG_FIRST + 2)
#define LO1_REGNUM	(MD_REG_FIRST + 3)

/* FPSW_REGNUM is the single condition code of the FPU.  */
#define FPSW_REGNUM	68

#define FPACC_REGNUM	71

#define VUACC_REGNUM	76
#define VUQ_REGNUM	77
#define VUI_REGNUM	78
#define VUR_REGNUM	79

#define GP_REG_P(REGNO)	\
  ((unsigned int) ((int) (REGNO) - GP_REG_FIRST) < GP_REG_NUM)
#define FP_REG_P(REGNO)  \
  ((unsigned int) ((int) (REGNO) - FP_REG_FIRST) < FP_REG_NUM)
#define MD_REG_P(REGNO) \
  ((unsigned int) ((int) (REGNO) - MD_REG_FIRST) < MD_REG_NUM)
#define COP0_REG_P(REGNO) \
  ((unsigned int) ((int) (REGNO) - COP0_REG_FIRST) < COP0_REG_NUM)
#define VU_REG_P(REGNO) \
  ((unsigned int) ((int) (REGNO) - VU_REG_FIRST) < VU_REG_NUM)

/* A general register holds 8 bytes, and all 16 of an integer or a vector.  */
#define MODE_IN_ONE_GP_REG_P(MODE)					\
  (GET_MODE_SIZE (MODE) <= UNITS_PER_WORD				\
   || (GET_MODE_SIZE (MODE) == 2 * UNITS_PER_WORD			\
       && (GET_MODE_CLASS (MODE) == MODE_INT				\
	   || GET_MODE_CLASS (MODE) == MODE_VECTOR_INT			\
	   || GET_MODE_CLASS (MODE) == MODE_VECTOR_FLOAT)))

/* Return number of consecutive hard regs needed starting at reg REGNO
   to hold something of mode MODE.  */

#define HARD_REGNO_NREGS(REGNO, MODE) mips_hard_regno_nregs (REGNO, MODE)

/* Value is 1 if hard register REGNO can hold a value of machine-mode
   MODE.  */

extern char mips_hard_regno_mode_ok[][FIRST_PSEUDO_REGISTER];

#define HARD_REGNO_MODE_OK(REGNO, MODE)					\
  mips_hard_regno_mode_ok[ (int)(MODE) ][ (REGNO) ]

/* Value is 1 if it is a good idea to tie two pseudo registers
   when one has mode MODE1 and one has mode MODE2.
   If HARD_REGNO_MODE_OK could produce different values for MODE1 and MODE2,
   for any hard reg, then this must be 0 for correct output.  */
#define MODES_TIEABLE_P(MODE1, MODE2)					\
  ((GET_MODE_CLASS (MODE1) == MODE_FLOAT ||				\
    GET_MODE_CLASS (MODE1) == MODE_COMPLEX_FLOAT)			\
   == (GET_MODE_CLASS (MODE2) == MODE_FLOAT ||				\
       GET_MODE_CLASS (MODE2) == MODE_COMPLEX_FLOAT))

/* Specify the registers used for certain standard purposes.
   The values of these macros are register numbers.  */

/* Register to use for pushing function arguments.  */
#define STACK_POINTER_REGNUM (GP_REG_FIRST + 29)

/* Base register for access to local variables of the function.  */
#define FRAME_POINTER_REGNUM (GP_REG_FIRST + 1)

#define HARD_FRAME_POINTER_REGNUM (GP_REG_FIRST + 30)

/* Value should be nonzero if functions must have frame pointers.  */
#define FRAME_POINTER_REQUIRED (current_function_calls_alloca)

/* Base register for access to arguments of the function.  */
#define ARG_POINTER_REGNUM 70

/* Fake register that holds the address on the stack of the
   current function's return address.  */
#define RETURN_ADDRESS_POINTER_REGNUM 69

/* Register in which static-chain is passed to a function.  */
#define STATIC_CHAIN_REGNUM (GP_REG_FIRST + 2)

/* If the structure value address is not passed in a register, define
   `STRUCT_VALUE' as an expression returning an RTX for the place
   where the address is passed.  If it returns 0, the address is
   passed as an "invisible" first argument.  */
#define STRUCT_VALUE 0

/* MIPS registers used in prologue/epilogue code when the stack frame
   is larger than 32K bytes.  These registers must come from the
   scratch register set, and not used for passing and returning
   arguments and any other information used in the calling sequence
   (such as pic).  Must start at 12, since t0/t3 are parameter passing
   registers in the 64 bit ABI.  */

#define MIPS_TEMP1_REGNUM (GP_REG_FIRST + 12)
#define MIPS_TEMP2_REGNUM (GP_REG_FIRST + 13)

/* Define this macro if it is as good or better to call a constant
   function address than to call an address kept in a register.  */
#define NO_FUNCTION_CSE 1

/* Define this macro if it is as good or better for a function to
   call itself with an explicit address than to call an address
   kept in a register.  */
#define NO_RECURSIVE_FUNCTION_CSE 1

/* The register number of the register used to address a table of
   static data addresses in memory.  */
#define PIC_OFFSET_TABLE_REGNUM (GP_REG_FIRST + 28)

/* Define the classes of registers for register constraints in the
   machine description.  Also define ranges of constants.

   The name GENERAL_REGS must be the name of a class (or an alias for
   another name such as ALL_REGS).  This is the class of registers
   that is allowed by "g" or "r" in a register constraint.  */

enum reg_class
{
  NO_REGS,
  GR_REGS,
  FP_REGS,
  FP_AND_GR_REGS,
  FP_ACC_REG,
  FP_AND_ACC_REGS,
  FP_STATUS_REG,
  ELIM_REGS,
  ELIM_AND_GR_REGS,
  HI_REG,
  LO_REG,
  HI1_REG,
  LO1_REG,
  HILO0_REGS,			/* HI and LO */
  HILO1_REGS,			/* HI1 and LO1 */
  HILO_REGS,
  HILO_AND_GR_REGS,
  COP0_REGS,
  COP0_AND_GR_REGS,
  VU0_REGS,
  VU0_ACC_REG,
  VU0_Q_REG,
  VU0_I_REG,
  VU0_QI_REG,
  VU0_AND_I_REGS,
  VU0_AND_QI_REGS,
  VU0_GR_AND_QI_REGS,
  VU0_R_REG,
  VU0_AND_GR_REGS,
  VU0_AND_ACC_REGS,
  ALL_REGS,
  LIM_REG_CLASSES
};

#define N_REG_CLASSES (int) LIM_REG_CLASSES

#define GENERAL_REGS GR_REGS

/* An initializer containing the names of the register classes as C
   string constants.  These names are used in writing some of the
   debugging dumps.  */

#define REG_CLASS_NAMES							\
{									\
  "NO_REGS",	\
  "GR_REGS",	\
  "FP_REGS",	\
  "FP_AND_GR_REGS",	\
  "FP_ACC_REG",	\
  "FP_AND_ACC_REGS",	\
  "FP_STATUS_REG",	\
  "ELIM_REGS",	\
  "ELIM_AND_GR_REGS",	\
  "HI_REG",	\
  "LO_REG",	\
  "HI1_REG",	\
  "LO1_REG",	\
  "HILO0_REGS",	\
  "HILO1_REGS",	\
  "HILO_REGS",	\
  "HILO_AND_GR_REGS",	\
  "COP0_REGS",	\
  "COP0_AND_GR_REGS",	\
  "VU0_REGS",	\
  "VU0_ACC_REG",	\
  "VU0_Q_REG",	\
  "VU0_I_REG",	\
  "VU0_QI_REG",	\
  "VU0_AND_I_REGS",	\
  "VU0_AND_QI_REGS",	\
  "VU0_GR_AND_QI_REGS",	\
  "VU0_R_REG",	\
  "VU0_AND_GR_REGS",	\
  "VU0_AND_ACC_REGS",	\
  "ALL_REGS"	\
}

/* An initializer containing the contents of the register classes,
   as integers which are bit masks.  */

#define REG_CLASS_CONTENTS						\
{									\
  { 0x00000000, 0x00000000, 0x00000000, 0x00000000, 0x00000000 },	\
  { 0xffffffff, 0x00000000, 0x00000000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0xffffffff, 0x00000000, 0x00000000, 0x00000000 },	\
  { 0xffffffff, 0xffffffff, 0x00000000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000080, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0xffffffff, 0x00000080, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000010, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000060, 0x00000000, 0x00000000 },	\
  { 0xffffffff, 0x00000000, 0x00000060, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000001, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000002, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000004, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000008, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000003, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x0000000c, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x0000000f, 0x00000000, 0x00000000 },	\
  { 0xffffffff, 0x00000000, 0x0000000f, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0xffff0000, 0x0000ffff, 0x00000000 },	\
  { 0xffffffff, 0x00000000, 0xffff0000, 0x0000ffff, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00000000, 0xffff0000, 0x0000ffff },	\
  { 0x00000000, 0x00000000, 0x00001000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00002000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00004000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00006000, 0x00000000, 0x00000000 },	\
  { 0x00000000, 0x00000000, 0x00004000, 0xffff0000, 0x0000ffff },	\
  { 0x00000000, 0x00000000, 0x00006000, 0xffff0000, 0x0000ffff },	\
  { 0xffffffff, 0x00000000, 0x00006000, 0xffff0000, 0x0000ffff },	\
  { 0x00000000, 0x00000000, 0x00008000, 0x00000000, 0x00000000 },	\
  { 0xffffffff, 0x00000000, 0x00000000, 0xffff0000, 0x0000ffff },	\
  { 0x00000000, 0x00000000, 0x00001000, 0xffff0000, 0x0000ffff },	\
  { 0xffffffff, 0xffffffff, 0xffffffff, 0xffffffff, 0x0000ffff }	\
}

/* A C expression whose value is a register class containing hard
   register REGNO.  In general there is more that one such class;
   choose a class which is "minimal", meaning that no smaller class
   also contains the register.  */

extern const enum reg_class mips_regno_to_class[];

#define REGNO_REG_CLASS(REGNO) mips_regno_to_class[ (REGNO) ]

/* The class of registers to which a base register must belong, and that
   of an index register: there is none.  */

#define BASE_REG_CLASS  GR_REGS

#define INDEX_REG_CLASS NO_REGS

/* The order in which to allocate registers.  */

#define REG_ALLOC_ORDER							\
{									\
  15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 16, 17,	\
  18, 19, 20, 21, 22, 23, 24, 25, 30, 0, 1, 26, 27, 28, 29, 31,	\
  32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47,	\
  48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63,	\
  64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75,	\
  112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127,	\
  128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143,	\
  76, 77, 78, 79,	\
  80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95,	\
  96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111	\
}

/* REGISTER AND CONSTANT CLASSES */

/* Get reg_class from a letter such as appears in the machine
   description.

   DEFINED REGISTER CLASSES:

   'd'  General registers
   'f'	Floating point registers
   'e'	The floating point accumulator
   'z'	The floating point condition
   'h'	Hi register
   'l'	Lo register
   'u'	Hi1 register
   'v'	Lo1 register
   'a'	HI, LO, HI1 and LO1
   'j'	VU0 registers
   'C'	VU0 registers and ACC
   'A'	The VU0 ACC register
   'Q'	The VU0 Q register
   'Y'	The VU0 I register
   'R'	The VU0 R register
   'B'	COP0 registers
   'b'	All registers  */

extern enum reg_class mips_char_to_class[256];

#define REG_CLASS_FROM_LETTER(C) mips_char_to_class[(unsigned char)(C)]

/* The letters I, J, K, L, M, N, O, and P in a register constraint
   string can be used to stand for particular ranges of immediate
   operands.  This macro defines what the ranges are.  C is the
   letter, and VALUE is a constant value.  Return 1 if VALUE is
   in the range specified by C.

   `I'	is used for the range of constants an arithmetic insn can
	actually contain (16 bits signed integers).

   `J'	is used for the range which is just zero (ie, $r0).

   `K'	is used for the range of constants a logical insn can actually
	contain (16 bit zero-extended integers).

   `L'	is used for the range of constants that be loaded with lui
	(ie, the bottom 16 bits are zero).

   `M'	is used for the range of constants that take two words to load
	(ie, not matched by `I', `K', and `L').

   `N'	is used for negative 16 bit constants other than -65536.

   `O'	is a 15 bit signed integer.

   `P'	is used for positive 16 bit constants.  */

#define SMALL_INT(X) ((unsigned HOST_WIDE_INT) (INTVAL (X) + 0x8000) < 0x10000)

#define SMALL_INT_UNSIGNED(X) ((unsigned HOST_WIDE_INT) (INTVAL (X)) < 0x10000)

#define CONST_OK_FOR_LETTER_P(VALUE, C)					\
  ((C) == 'I' ? ((unsigned HOST_WIDE_INT) ((VALUE) + 0x8000) < 0x10000)	\
   : (C) == 'J' ? ((VALUE) == 0)					\
   : (C) == 'K' ? ((unsigned HOST_WIDE_INT) (VALUE) < 0x10000)		\
   : (C) == 'L' ? (((VALUE) & 0x0000ffff) == 0				\
		   && (((VALUE) & ~2147483647) == 0			\
		       || ((VALUE) & ~2147483647) == ~2147483647))	\
   : (C) == 'M' ? ((((VALUE) & ~0x0000ffff) != 0)			\
		   && (((VALUE) & ~0x0000ffff) != ~0x0000ffff)		\
		   && (((VALUE) & 0x0000ffff) != 0			\
		       || (((VALUE) & ~2147483647) != 0			\
			   && ((VALUE) & ~2147483647) != ~2147483647)))	\
   : (C) == 'N' ? ((unsigned HOST_WIDE_INT) ((VALUE) + 0xffff) < 0xffff) \
   : (C) == 'O' ? ((unsigned HOST_WIDE_INT) ((VALUE) + 0x4000) < 0x8000) \
   : (C) == 'P' ? ((VALUE) != 0 && (((VALUE) & ~0x0000ffff) == 0))	\
   : 0)

/* Similar, but for floating constants, and defining letters G and H.
   Here VALUE is the CONST_DOUBLE rtx itself.  */

/* `G'	: Floating point 0 */

#define CONST_DOUBLE_OK_FOR_LETTER_P(VALUE, C)				\
  ((C) == 'G'								\
   && (VALUE) == CONST0_RTX (GET_MODE (VALUE)))

/* Letters in the range `Q' through `U' may be defined in a
   machine-dependent fashion to stand for arbitrary operand types.

   `S'	is for memory references which take 1 instruction.
   `T'	is for memory addresses that can be used to load two words.  */

#define EXTRA_CONSTRAINT(OP,CODE) mips_extra_constraint (OP, CODE)

/* Given an rtx X being reloaded into a reg required to be
   in class CLASS, return the class of reg to actually use.  */

#define PREFERRED_RELOAD_CLASS(X,CLASS)	mips_preferred_reload_class (X, CLASS)

/* The size of the frame depends on the modes of the reload registers.  */

#define SELECTED_RELOAD_REGS(CHAIN)	mips_selected_reload_regs (CHAIN)

/* Integers do not move between the general and the floating point
   registers directly.  */

#define SECONDARY_MEMORY_NEEDED(CLASS1, CLASS2, MODE)			\
  (GET_MODE_CLASS (MODE) == MODE_INT					\
   && ((CLASS1 == FP_REGS && CLASS2 == GR_REGS)				\
       || (CLASS1 == GR_REGS && CLASS2 == FP_REGS)))

/* The HI and LO registers can only be reloaded via the general
   registers.  Condition code registers can only be loaded to the
   general registers, and from the floating point registers.  */

#define SECONDARY_INPUT_RELOAD_CLASS(CLASS, MODE, X)			\
  mips_secondary_reload_class (CLASS, MODE, X, 1)
#define SECONDARY_OUTPUT_RELOAD_CLASS(CLASS, MODE, X)			\
  mips_secondary_reload_class (CLASS, MODE, X, 0)

/* Return the maximum number of consecutive registers
   needed to represent mode MODE in a register of class CLASS.  */

#define CLASS_MAX_NREGS(CLASS, MODE) mips_class_max_nregs (CLASS, MODE)

/* Stack layout; function entry, exit and calling.  */

/* Define this if pushing a word on the stack
   makes the stack pointer a smaller address.  */
#define STACK_GROWS_DOWNWARD

/* Offset within stack frame to start allocating local variables at.  */
#define STARTING_FRAME_OFFSET current_function_outgoing_args_size

/* The return address for the current frame is in r31 if this is a leaf
   function.  Otherwise, it is on the stack.  It is at a variable offset
   from sp/fp/ap, so we define a fake hard register rap which is a
   pointer to the return address on the stack.  This always gets eliminated
   during reload to be either the frame pointer or the stack pointer plus
   an offset.  */

#define RETURN_ADDR_RTX(count, frame)			\
  ((count) != 0								\
   ? (rtx) 0								\
   : leaf_function_p ()							\
   ? gen_rtx_REG (Pmode, GP_REG_FIRST + 31)				\
   : gen_rtx_MEM (Pmode,						\
		  gen_rtx_REG (Pmode, RETURN_ADDRESS_POINTER_REGNUM)))

/* Structure to be filled in by compute_frame_size with register
   save masks, and offsets for the current function.  */

struct mips_frame_info
{
  long total_size;		/* # bytes that the entire frame takes up */
  long var_size;		/* # bytes that variables take up */
  long args_size;		/* # bytes that outgoing arguments take up */
  long extra_size;		/* # bytes of extra gunk */
  int  gp_reg_size;		/* # bytes needed to store gp regs */
  int  fp_reg_size;		/* # bytes needed to store fp regs */
  long mask;			/* mask of saved gp registers */
  long fmask;			/* mask of saved fp registers */
  long ti_mask;			/* mask of gp registers saved in TImode */
  long gp_save_offset;		/* offset from vfp to store gp registers */
  long fp_save_offset;		/* offset from vfp to store fp registers */
  long gp_sp_offset;		/* offset from new sp to store gp registers */
  long fp_sp_offset;		/* offset from new sp to store fp registers */
  int  initialized;		/* != 0 if frame size already calculated */
  int  num_gp;			/* number of gp registers saved */
  int  num_fp;			/* number of fp registers saved */
};

extern struct mips_frame_info current_frame_info;

/* Each structure of this array initializes one pair of eliminable
   registers.  The "from" register number is given first, followed by
   "to".  Eliminations of the same "from" register are listed in order of
   preference.  */

#define ELIMINABLE_REGS							\
{{ ARG_POINTER_REGNUM, STACK_POINTER_REGNUM},				\
 { ARG_POINTER_REGNUM, HARD_FRAME_POINTER_REGNUM},			\
 { RETURN_ADDRESS_POINTER_REGNUM, STACK_POINTER_REGNUM},		\
 { RETURN_ADDRESS_POINTER_REGNUM, HARD_FRAME_POINTER_REGNUM},		\
 { FRAME_POINTER_REGNUM, STACK_POINTER_REGNUM},				\
 { FRAME_POINTER_REGNUM, HARD_FRAME_POINTER_REGNUM}}

/* A C expression that returns non-zero if the compiler is allowed to
   try to replace register number FROM-REG with register number
   TO-REG.  The argument pointer and the return address pointer are only
   replaced when the prologue is generated.  We can eliminate the frame
   pointer to the stack pointer unless a frame pointer is needed.  */

#define CAN_ELIMINATE(FROM, TO)						\
  ((FROM) == FRAME_POINTER_REGNUM					\
   && ((TO) == HARD_FRAME_POINTER_REGNUM || ! frame_pointer_needed))

/* This macro is similar to `INITIAL_FRAME_POINTER_OFFSET'.  It
   specifies the initial difference between the specified pair of
   registers.  */

#define INITIAL_ELIMINATION_OFFSET(FROM, TO, OFFSET)			\
do {									\
  compute_frame_size (get_frame_size ());				\
  if ((FROM) == FRAME_POINTER_REGNUM)					\
    (OFFSET) = 0;							\
  else if ((FROM) == ARG_POINTER_REGNUM)				\
    (OFFSET) = current_frame_info.total_size;				\
  else									\
    (OFFSET) = current_frame_info.gp_sp_offset;				\
} while (0)

/* If defined, the maximum amount of space required for outgoing
   arguments will be computed and placed into the variable
   `current_function_outgoing_args_size'.  No space will be pushed
   onto the stack for each call; instead, the function prologue
   should increase the stack frame size by this amount.  */
#define ACCUMULATE_OUTGOING_ARGS 1

/* Offset from the argument pointer register to the first argument's
   address.  */
#define FIRST_PARM_OFFSET(FNDECL) 0

/* Arguments passed in registers have no place on the stack.  */
#define REG_PARM_STACK_SPACE(FNDECL) 0
#define OUTGOING_REG_PARM_STACK_SPACE

/* Align stack frames on 128 bits.  */
#define STACK_BOUNDARY 128
#define MIPS_STACK_ALIGN(LOC) (((LOC) + 15) & ~15)

/* The caller pops the arguments.  */
#define RETURN_POPS_ARGS(FUNDECL,FUNTYPE,SIZE) 0

/* Symbolic macros for the registers used to return integer and floating
   point values.  */

#define GP_RETURN (GP_REG_FIRST + 2)
#define FP_RETURN ((TARGET_SOFT_FLOAT) ? GP_RETURN : (FP_REG_FIRST + 0))

/* Symbolic macros for the first/last argument registers.  */

#define GP_ARG_FIRST (GP_REG_FIRST + 4)
#define GP_ARG_LAST  (GP_REG_FIRST + 11)
#define FP_ARG_FIRST (FP_REG_FIRST + 12)
#define FP_ARG_LAST  (FP_REG_FIRST + 19)

#define MAX_ARGS_IN_REGISTERS	8

/* Define how to find the value returned by a library function
   assuming the value has mode MODE.  Because we define
   PROMOTE_FUNCTION_RETURN, we must promote the mode just as
   PROMOTE_MODE does.  */

#define LIBCALL_VALUE(MODE)						\
  gen_rtx (REG,								\
	   ((GET_MODE_CLASS (MODE) != MODE_INT				\
	     || GET_MODE_SIZE (MODE) >= 4)				\
	    ? (MODE)							\
	    : SImode),							\
	   ((GET_MODE_CLASS (MODE) == MODE_FLOAT			\
	     && GET_MODE_SIZE (MODE) <= 4)				\
	    ? FP_RETURN							\
	    : GP_RETURN))

/* Define how to find the value returned by a function.
   VALTYPE is the data type of the value (as a tree).
   If the precise function being called is known, FUNC is its FUNCTION_DECL;
   otherwise, FUNC is 0.  */

#define FUNCTION_VALUE(VALTYPE, FUNC)	mips_function_value (VALTYPE, FUNC)

/* 1 if N is a possible register number for a function value.  */

#define FUNCTION_VALUE_REGNO_P(N) ((N) == GP_RETURN || (N) == FP_RETURN)

/* 1 if N is a possible register number for function argument passing.  */

#define FUNCTION_ARG_REGNO_P(N)						\
  (((N) >= GP_ARG_FIRST && (N) <= GP_ARG_LAST)				\
   || (! TARGET_SOFT_FLOAT						\
       && ((N) >= FP_ARG_FIRST && (N) <= FP_ARG_LAST)			\
       && ! fixed_regs[N]))

/* BLKmode values wider than a word are returned in memory.  */

#define RETURN_IN_MEMORY(TYPE)	mips_return_in_memory (TYPE)

/* A code distinguishing the floating point format of the target
   machine.  */
#define TARGET_FLOAT_FORMAT IEEE_FLOAT_FORMAT

/* The single precision format uses the largest exponent for normal numbers:
   it has no infinities and no NaNs.  All operations round towards zero.  */
#define LARGEST_EXPONENT_IS_NORMAL(SIZE) ((SIZE) == 32)
#define ROUND_TOWARDS_ZERO 1

/* Define a data type for recording info about an argument list
   during the scan of that argument list.  */

typedef struct mips_args {
  int gp_reg_found;		/* whether a gp register was found yet; always
				   set for a variable argument list */
  unsigned int arg_number;	/* argument number */
  unsigned int num_gprs;	/* # general registers used */
  unsigned int num_fprs;	/* # FP registers used */
  unsigned int stack_words;	/* # words passed on the stack */
  int prototype;		/* True if the function has a prototype.  */
} CUMULATIVE_ARGS;

/* Initialize a variable CUM of type CUMULATIVE_ARGS
   for a call to a function whose data type is FNTYPE.
   For a library call, FNTYPE is 0.  */

#define INIT_CUMULATIVE_ARGS(CUM,FNTYPE,LIBNAME,INDIRECT)		\
  init_cumulative_args (&CUM, FNTYPE)

/* Update the data in CUM to advance over an argument
   of mode MODE and data type TYPE.  */

#define FUNCTION_ARG_ADVANCE(CUM, MODE, TYPE, NAMED)			\
  function_arg_advance (&CUM, MODE, TYPE, NAMED)

/* Determine where to put an argument to a function.
   Value is zero to push the argument on the stack,
   or a hard register in which to store the argument.  */

#define FUNCTION_ARG(CUM, MODE, TYPE, NAMED) \
  function_arg( &CUM, MODE, TYPE, NAMED)

/* No argument is passed partly in registers and partly in memory.  */

#define FUNCTION_ARG_PARTIAL_NREGS(CUM, MODE, TYPE, NAMED) 0

/* The alignment boundary, in bits, of an argument.  */

#define FUNCTION_ARG_BOUNDARY(MODE, TYPE)				\
  (((TYPE) != 0)							\
	? ((TYPE_ALIGN(TYPE) <= PARM_BOUNDARY)				\
		? PARM_BOUNDARY						\
		: TYPE_ALIGN(TYPE))					\
	: ((GET_MODE_ALIGNMENT(MODE) <= PARM_BOUNDARY)			\
		? PARM_BOUNDARY						\
		: GET_MODE_ALIGNMENT(MODE)))

#define FUNCTION_ARG_PADDING(MODE, TYPE) upward

/* Modified version of the macro in expr.h.  */
#define MUST_PASS_IN_STACK(MODE,TYPE)			\
  ((TYPE) != 0						\
   && (TREE_CODE (TYPE_SIZE (TYPE)) != INTEGER_CST	\
       || TREE_ADDRESSABLE (TYPE)))

/* A variable argument is always taken from the general registers, so they
   alone are saved.  */
#define SETUP_INCOMING_VARARGS(CUM,MODE,TYPE,PRETEND_SIZE,NO_RTL)	\
  mips_setup_incoming_varargs (&CUM, MODE, TYPE, &PRETEND_SIZE, NO_RTL)

#define STRICT_ARGUMENT_NAMING 1

/* A C expression that indicates when an argument must be passed by
   reference.  If nonzero for an argument, a copy of that argument is
   made in memory and a pointer to the argument is passed instead of the
   argument itself.  The pointer is passed in whatever way is appropriate
   for passing a pointer to that type.  */
#define FUNCTION_ARG_PASS_BY_REFERENCE(CUM, MODE, TYPE, NAMED)		\
  function_arg_pass_by_reference (&CUM, MODE, TYPE, NAMED)

/* It is the called function's responsibility to make a copy of a named
   argument passed by invisible reference.  */
#define FUNCTION_ARG_CALLEE_COPIES(CUM, MODE, TYPE, NAMED)		\
  ((NAMED) && FUNCTION_ARG_PASS_BY_REFERENCE (CUM, MODE, TYPE, NAMED))

/* Tell prologue and epilogue if register REGNO should be saved / restored.  */

#define MUST_SAVE_REGISTER(regno) \
 ((regs_ever_live[regno] && !call_used_regs[regno])			\
  || (regno == HARD_FRAME_POINTER_REGNUM && frame_pointer_needed)	\
  || (regno == (GP_REG_FIRST + 31) && regs_ever_live[GP_REG_FIRST + 31]))

/* Implement `va_list'.  */
#define BUILD_VA_LIST_TYPE(VALIST) \
  (VALIST) = mips_build_va_list ()

/* Implement `va_start' for varargs and stdarg.  */
#define EXPAND_BUILTIN_VA_START(stdarg, valist, nextarg) \
  mips_va_start (stdarg, valist, nextarg)

/* Implement `va_arg'.  */
#define EXPAND_BUILTIN_VA_ARG(valist, type) \
  mips_va_arg (valist, type)

/* The assembler has .hidden, .protected and .internal.  */

#ifndef HAVE_GAS_HIDDEN
#define HAVE_GAS_HIDDEN 1
#endif

/* Which sets of pseudos -fprofile-arcs leaves between a call and the counter
   behind the call.  */

#define KEEP_PSEUDO_WITH_CALL_P(REGNO) mips_keep_pseudo_with_call_p (REGNO)

/* Profiling records the edge from the caller: the entry of the function
   and the address of the call go to a library function.  This is done with
   insns, so that the registers of the arguments are kept.  */

#define PROFILE_HOOK(LABEL) mips_profile_hook ()
#define FUNCTION_PROFILER(FILE, LABELNO)

/* These are how to save a register on the stack and restore it around
   FUNCTION_PROFILER.  */

#define ASM_OUTPUT_REG_PUSH(STREAM, REGNO)				\
do									\
  {									\
    fprintf (STREAM, "\tdsubu\t%s,%s,8\n\tsd\t%s,0(%s)\n",		\
	     reg_names[STACK_POINTER_REGNUM],				\
	     reg_names[STACK_POINTER_REGNUM],				\
	     reg_names[REGNO],						\
	     reg_names[STACK_POINTER_REGNUM]);				\
  }									\
while (0)

#define ASM_OUTPUT_REG_POP(STREAM, REGNO)				\
do									\
  {									\
    if (! set_noreorder)						\
      fprintf (STREAM, "\t.set\tnoreorder\n");				\
									\
    dslots_load_total++;						\
    dslots_load_filled++;						\
    fprintf (STREAM, "\tld\t%s,0(%s)\n\tdaddu\t%s,%s,8\n",		\
	     reg_names[REGNO],						\
	     reg_names[STACK_POINTER_REGNUM],				\
	     reg_names[STACK_POINTER_REGNUM],				\
	     reg_names[STACK_POINTER_REGNUM]);				\
									\
    if (! set_noreorder)						\
      fprintf (STREAM, "\t.set\treorder\n");				\
  }									\
while (0)

/* The stack pointer does not matter when returning from a function.  */

#define EXIT_IGNORE_STACK 1

/* A C statement to output, on the stream FILE, assembler code for a
   block of data that contains the constant parts of a trampoline.
   This code should not include a label--the label is taken care of
   automatically.  */

#define TRAMPOLINE_TEMPLATE(STREAM)					 \
{									 \
  fprintf (STREAM, "\t.word\t0x03e00821\t\t# move   $1,$31\n");		\
  fprintf (STREAM, "\t.word\t0x04110001\t\t# bgezal $0,.+8\n");		\
  fprintf (STREAM, "\t.word\t0x00000000\t\t# nop\n");			\
  fprintf (STREAM, "\t.word\t0x8fe30014\t\t# lw     $3,20($31)\n");	\
  fprintf (STREAM, "\t.word\t0x8fe20018\t\t# lw     $2,24($31)\n");	\
  fprintf (STREAM, "\t.word\t0x0060c821\t\t# move   $25,$3 (abicalls)\n"); \
  fprintf (STREAM, "\t.word\t0x00600008\t\t# jr     $3\n");		\
  fprintf (STREAM, "\t.word\t0x0020f821\t\t# move   $31,$1\n");		\
  fprintf (STREAM, "\t.word\t0x00000000\t\t# <function address>\n");	\
  fprintf (STREAM, "\t.word\t0x00000000\t\t# <static chain value>\n");	\
}

/* A C expression for the size in bytes of the trampoline, as an
   integer.  */

#define TRAMPOLINE_SIZE 40

/* Alignment required for trampolines, in bits.  */

#define TRAMPOLINE_ALIGNMENT 32

/* INITIALIZE_TRAMPOLINE calls this library function to flush
   program and data caches.  */

#ifndef CACHE_FLUSH_FUNC
#define CACHE_FLUSH_FUNC "_flush_cache"
#endif

/* A C statement to initialize the variable parts of a trampoline.
   ADDR is an RTX for the address of the trampoline; FNADDR is an
   RTX for the address of the nested function; STATIC_CHAIN is an
   RTX for the static chain value that should be passed to the
   function when it is called.  */

#define INITIALIZE_TRAMPOLINE(ADDR, FUNC, CHAIN)			    \
{									    \
  rtx addr = ADDR;							    \
  emit_move_insn (gen_rtx_MEM (SImode, plus_constant (addr, 32)), FUNC);   \
  emit_move_insn (gen_rtx_MEM (SImode, plus_constant (addr, 36)), CHAIN);  \
									    \
  /* Flush both caches.  We need to flush the data cache in case	    \
     the system has a write-back cache.  */				    \
  /* ??? Should check the return value for errors.  */			    \
  if (mips_cache_flush_func && mips_cache_flush_func[0])		    \
    emit_library_call (gen_rtx_SYMBOL_REF (Pmode, mips_cache_flush_func),   \
		       0, VOIDmode, 3, addr, Pmode,			    \
		       GEN_INT (TRAMPOLINE_SIZE), TYPE_MODE (integer_type_node),\
		       GEN_INT (3), TYPE_MODE (integer_type_node));	    \
}

/* Addressing modes, and classification of registers for them.  */

/* The return address pointer and the argument pointer are base registers
   until reload.  An address made with the argument pointer can still be
   valid after that, see mips_legitimate_address_p.  */

#define BASE_REG_P(regno) \
  (GP_REG_P (regno)							\
   || (regno) == ARG_POINTER_REGNUM					\
   || (regno) == RETURN_ADDRESS_POINTER_REGNUM)

/* These assume that REGNO is a hard or pseudo reg number.
   They give nonzero only if REGNO is a hard reg of the suitable class
   or a pseudo reg currently allocated to a suitable hard reg.  */

#define GP_REG_OR_PSEUDO_STRICT_P(regno)				    \
  GP_REG_P((regno < FIRST_PSEUDO_REGISTER) ? (int) regno : reg_renumber[regno])

#define GP_REG_OR_PSEUDO_NONSTRICT_P(regno) \
  (((regno) >= FIRST_PSEUDO_REGISTER) || (BASE_REG_P (regno)))

#define REGNO_OK_FOR_INDEX_P(regno)	0
#define REGNO_OK_FOR_BASE_P(regno)	GP_REG_OR_PSEUDO_STRICT_P (regno)

/* The macros REG_OK_FOR..._P assume that the arg is a REG rtx
   and check its validity for a certain class.  */

#ifndef REG_OK_STRICT
#define REG_OK_FOR_BASE_P(X) GP_REG_OR_PSEUDO_NONSTRICT_P (REGNO (X))
#else
#define REG_OK_FOR_BASE_P(X) GP_REG_OR_PSEUDO_STRICT_P (REGNO (X))
#endif

#define REG_OK_FOR_INDEX_P(X) 0

/* Maximum number of registers that can appear in a valid memory address.  */

#define MAX_REGS_PER_ADDRESS 1

/* A C compound statement with a conditional `goto LABEL;' executed
   if X (an RTX) is a legitimate memory address on the target
   machine for a memory operand of mode MODE.  */

#ifdef REG_OK_STRICT
#define GO_IF_LEGITIMATE_ADDRESS(MODE, X, ADDR)	\
{						\
  if (mips_legitimate_address_p (MODE, X, 1))	\
    goto ADDR;					\
}
#else
#define GO_IF_LEGITIMATE_ADDRESS(MODE, X, ADDR)	\
{						\
  if (mips_legitimate_address_p (MODE, X, 0))	\
    goto ADDR;					\
}
#endif

/* A C expression that is 1 if the RTX X is a constant which is a
   valid address.  A symbol with an offset is not one.  */

#define CONSTANT_ADDRESS_P(X)						\
  (GET_CODE (X) == LABEL_REF || GET_CODE (X) == SYMBOL_REF		\
   || (GET_CODE (X) == CONST_INT && SMALL_INT (X)))

/* Nonzero if the constant value X is a legitimate general operand.
   It is given that X satisfies CONSTANT_P or is a CONST_DOUBLE.  */

#define LEGITIMATE_CONSTANT_P(X) mips_const_ok (X)

/* Whether the constant X is a legitimate operand with -fPIC.  The addresses in
   the frame are not constants, so reload keeps them in the stack slots of
   their registers.  */

#define LEGITIMATE_PIC_OPERAND_P(X)  (! pic_address_needs_scratch (X))

/* Try machine-dependent ways of modifying an illegitimate address
   to be legitimate.  If we find one, return the new, valid address.  */

#define LEGITIMIZE_ADDRESS(X,OLDX,MODE,WIN)				\
{									\
  rtx tmp = mips_legitimize_address (X, MODE);				\
  if (tmp)								\
    {									\
      X = tmp;								\
      goto WIN;								\
    }									\
}

/* No address has different meanings depending on the mode of the memory
   reference.  */

#define GO_IF_MODE_DEPENDENT_ADDRESS(ADDR,LABEL) {}

/* Mark the symbol of a variable in small data with SYMBOL_REF_FLAG.  */

#define ENCODE_SECTION_INFO(DECL, FIRST) mips_encode_section_info (DECL, FIRST)

/* This handles the magic '..CURRENT_FUNCTION' symbol, which means
   'the start of the function that this code is output in'.  */

#define ASM_OUTPUT_LABELREF(FILE,NAME)  \
  if (strcmp (NAME, "..CURRENT_FUNCTION") == 0)				\
    asm_fprintf ((FILE), "%U%s",					\
		 XSTR (XEXP (DECL_RTL (current_function_decl), 0), 0));	\
  else									\
    asm_fprintf ((FILE), "%U%s", (NAME))

/* Specify the machine mode that this machine uses
   for the index in the tablejump instruction.  */
#define CASE_VECTOR_MODE SImode

/* Define this as 1 if `char' should by default be signed; else as 0.  */
#define DEFAULT_SIGNED_CHAR 1

/* -fpack-struct implies -funaligned-pointers.  */
#define PACK_STRUCT_POINTERS_UNALIGNED 1

/* Max number of bytes we can move from memory to memory
   in one reasonably fast instruction.  */
#define MOVE_MAX 16
#define MAX_MOVE_MAX 16

/* Define this macro as a C expression which is nonzero if
   accessing less than a word of memory (i.e. a `char' or a
   `short') is no faster than accessing a word of memory.  */
#define SLOW_BYTE_ACCESS 1

/* We assume that the store-condition-codes instructions store 0 for false
   and some other value for true.  This is the value stored for true.  */
#define STORE_FLAG_VALUE 1

/* Define this to be nonzero if shift instructions ignore all but the low-order
   few bits.  */
#define SHIFT_COUNT_TRUNCATED 1

/* Nonzero if a combination of insns must not access a register of mode
   FROM in the mode TO.  Without a mode of the same size the extension of
   a register stays in the insn that needs it.  */
#define COMBINE_CANNOT_CHANGE_MODE_P(TO, FROM) \
  (GET_MODE_SIZE (TO) != GET_MODE_SIZE (FROM))

/* Value is 1 if truncating an integer of INPREC bits to OUTPREC bits
   is done just by pretending it is already truncated.  An SImode value
   is kept sign extended to 64 bits.  */
#define TRULY_NOOP_TRUNCATION(OUTPREC, INPREC) \
  ((INPREC) <= 32 || (OUTPREC) > 32)

/* Specify the machine mode that pointers have.
   After generation of rtl, the compiler makes no further distinction
   between pointers and any other objects of this machine mode.  */
#define Pmode SImode

/* A function address in a call instruction
   is a word address (for indexing purposes)
   so give the MEM rtx a words's mode.  */
#define FUNCTION_MODE SImode

/* Use memcpy, et. al., rather than bcopy.  */
#define TARGET_MEM_FUNCTIONS

/* A part of a C `switch' statement that describes the relative
   costs of constant RTL expressions.  */

#define CONST_COSTS(X,CODE,OUTER_CODE)					\
  case CONST_INT:							\
    return 0;								\
									\
  case LABEL_REF:							\
    return COSTS_N_INSNS (2);						\
									\
  case CONST:								\
    {									\
      rtx offset = const0_rtx;						\
      rtx symref = eliminate_constant_term (XEXP (X, 0), &offset);	\
									\
      if (GET_CODE (symref) == LABEL_REF)				\
	return COSTS_N_INSNS (2);					\
									\
      if (GET_CODE (symref) != SYMBOL_REF)				\
	return COSTS_N_INSNS (4);					\
									\
      /* let's be paranoid....  */					\
      if (INTVAL (offset) < -32768 || INTVAL (offset) > 32767)		\
	return COSTS_N_INSNS (2);					\
									\
      return COSTS_N_INSNS (SYMBOL_REF_FLAG (symref) ? 1 : 2);		\
    }									\
									\
  case SYMBOL_REF:							\
    return COSTS_N_INSNS (SYMBOL_REF_FLAG (X) ? 1 : 2);			\
									\
  case CONST_DOUBLE:							\
    {									\
      rtx high, low;							\
      split_double (X, &high, &low);					\
      return COSTS_N_INSNS ((high == CONST0_RTX (GET_MODE (high))	\
			     || low == CONST0_RTX (GET_MODE (low)))	\
			    ? 2 : 4);					\
    }

/* Like `CONST_COSTS' but applies to nonconstant RTL expressions.  */

#define RTX_COSTS(X,CODE,OUTER_CODE)					\
  case MEM:								\
    {									\
      int num_words = (GET_MODE_SIZE (GET_MODE (X)) > UNITS_PER_WORD) ? 2 : 1; \
      if (simple_memory_operand (X, GET_MODE (X)))			\
	return COSTS_N_INSNS (num_words);				\
									\
      return COSTS_N_INSNS (2*num_words);				\
    }									\
									\
  case FFS:								\
    return COSTS_N_INSNS (6);						\
									\
  case NOT:								\
    return COSTS_N_INSNS (1);						\
									\
  case ABS:								\
    {									\
      enum machine_mode xmode = GET_MODE (X);				\
      if (xmode == SFmode || xmode == DFmode)				\
	return COSTS_N_INSNS (1);					\
									\
      return COSTS_N_INSNS (4);						\
    }									\
									\
  case PLUS:								\
  case MINUS:								\
    {									\
      enum machine_mode xmode = GET_MODE (X);				\
      if (xmode == SFmode || xmode == DFmode)				\
	return COSTS_N_INSNS (6);					\
      break;								\
    }									\
									\
  case MULT:								\
    {									\
      enum machine_mode xmode = GET_MODE (X);				\
      if (xmode == SFmode)						\
	return COSTS_N_INSNS (7);					\
      if (xmode == DFmode)						\
	return COSTS_N_INSNS (8);					\
      /* There is no doubleword multiply instruction.  */		\
      return COSTS_N_INSNS (xmode == DImode ? 30 : 3);			\
    }									\
									\
  case DIV:								\
  case MOD:								\
    {									\
      enum machine_mode xmode = GET_MODE (X);				\
      if (xmode == SFmode)						\
	return COSTS_N_INSNS (23);					\
      if (xmode == DFmode)						\
	return COSTS_N_INSNS (36);					\
    }									\
    /* fall through */							\
									\
  case UDIV:								\
  case UMOD:								\
    /* Words are divided with div even by a constant; doubleword	\
       division is a library call.  */					\
    return COSTS_N_INSNS (GET_MODE (X) == DImode			\
			  || GET_MODE (X) == TImode ? 69 : 12);		\
									\
  case SIGN_EXTEND:							\
    /* A sign extend from SImode to DImode in 64 bit mode is often	\
       zero instructions, because the result can often be used		\
       directly by another instruction; we'll call it one.  */		\
    if (GET_MODE (X) == DImode						\
	&& GET_MODE (XEXP (X, 0)) == SImode)				\
      return COSTS_N_INSNS (1);						\
    else								\
      return COSTS_N_INSNS (2);						\
									\
  case ZERO_EXTEND:							\
    if (GET_MODE (X) == DImode						\
	&& GET_MODE (XEXP (X, 0)) == SImode)				\
      return COSTS_N_INSNS (2);						\
    else								\
      return COSTS_N_INSNS (1);

/* An expression giving the cost of an addressing mode that
   contains ADDRESS.  */

#define ADDRESS_COST(ADDR) (REG_P (ADDR) ? 1 : mips_address_cost (ADDR))

/* The cost of moving data of mode MODE from a register in class FROM to
   one in class TO, and between a register and memory.  */

#define REGISTER_MOVE_COST(MODE, FROM, TO) \
  mips_register_move_cost (MODE, FROM, TO)

#define MEMORY_MOVE_COST(MODE,CLASS,TO_P) \
  (4 + memory_move_secondary_cost (MODE, CLASS, TO_P))

/* Define if copies to/from condition code registers should be avoided.  */
#define AVOID_CCMODE_COPIES

/* A C expression for the cost of a branch instruction.  */
#define BRANCH_COST 1

/* If defined, modifies the length assigned to instruction INSN as a
   function of the context in which it is used.  */
#define ADJUST_INSN_LENGTH(INSN, LENGTH) \
  ((LENGTH) = mips_adjust_insn_length ((INSN), (LENGTH)))

/* The predicates of mips5900.c and the codes they match.  */

#define PREDICATE_CODES \
     {"gen_reg_rtx_operand", {SUBREG, REG}},  \
     {"reg_or_short_cint_operand", {SUBREG, REG, CONST_INT}},  \
     {"vector_operand", {SUBREG, REG, CONST_INT, CONST_VECTOR}},  \
     {"register_or_int_operand", {SUBREG, REG, CONST_INT}},  \
     {"vu0_float_operand", {SUBREG, REG, CONST_DOUBLE}},  \
     {"vu0_dest_operand", {CONST_INT}},  \
     {"vu0_field_operand", {CONST_INT}},

/* A list of predicates that do special things with modes, and so
   should not elicit warnings for VOIDmode match_operand.  */

#define SPECIAL_MODE_PREDICATES \
  "pc_or_label_operand",

/* Control the assembler format that we output.  */

/* Output at beginning of assembler file.  */

#undef ASM_FILE_START
#define ASM_FILE_START(STREAM) mips_asm_file_start (STREAM)

/* Output to assembler file text saying following lines
   may contain character constants, extra white space, comments, etc.  */

#define ASM_APP_ON " #APP\n"

/* Output to assembler file text saying following lines
   no longer contain unusual constructs.  */

#define ASM_APP_OFF " #NO_APP\n"

/* How to refer to registers in assembler output.
   This sequence is indexed by compiler's hard-register-number (see above).

   In order to support the two different conventions for register names,
   we use the name of a table set up in mips5900.c, which is overwritten
   if -mrnames is used.  */

#define REGISTER_NAMES							\
{									\
  &mips_reg_names[0][0], &mips_reg_names[1][0],		\
  &mips_reg_names[2][0], &mips_reg_names[3][0],		\
  &mips_reg_names[4][0], &mips_reg_names[5][0],		\
  &mips_reg_names[6][0], &mips_reg_names[7][0],		\
  &mips_reg_names[8][0], &mips_reg_names[9][0],		\
  &mips_reg_names[10][0], &mips_reg_names[11][0],		\
  &mips_reg_names[12][0], &mips_reg_names[13][0],		\
  &mips_reg_names[14][0], &mips_reg_names[15][0],		\
  &mips_reg_names[16][0], &mips_reg_names[17][0],		\
  &mips_reg_names[18][0], &mips_reg_names[19][0],		\
  &mips_reg_names[20][0], &mips_reg_names[21][0],		\
  &mips_reg_names[22][0], &mips_reg_names[23][0],		\
  &mips_reg_names[24][0], &mips_reg_names[25][0],		\
  &mips_reg_names[26][0], &mips_reg_names[27][0],		\
  &mips_reg_names[28][0], &mips_reg_names[29][0],		\
  &mips_reg_names[30][0], &mips_reg_names[31][0],		\
  &mips_reg_names[32][0], &mips_reg_names[33][0],		\
  &mips_reg_names[34][0], &mips_reg_names[35][0],		\
  &mips_reg_names[36][0], &mips_reg_names[37][0],		\
  &mips_reg_names[38][0], &mips_reg_names[39][0],		\
  &mips_reg_names[40][0], &mips_reg_names[41][0],		\
  &mips_reg_names[42][0], &mips_reg_names[43][0],		\
  &mips_reg_names[44][0], &mips_reg_names[45][0],		\
  &mips_reg_names[46][0], &mips_reg_names[47][0],		\
  &mips_reg_names[48][0], &mips_reg_names[49][0],		\
  &mips_reg_names[50][0], &mips_reg_names[51][0],		\
  &mips_reg_names[52][0], &mips_reg_names[53][0],		\
  &mips_reg_names[54][0], &mips_reg_names[55][0],		\
  &mips_reg_names[56][0], &mips_reg_names[57][0],		\
  &mips_reg_names[58][0], &mips_reg_names[59][0],		\
  &mips_reg_names[60][0], &mips_reg_names[61][0],		\
  &mips_reg_names[62][0], &mips_reg_names[63][0],		\
  &mips_reg_names[64][0], &mips_reg_names[65][0],		\
  &mips_reg_names[66][0], &mips_reg_names[67][0],		\
  &mips_reg_names[68][0], &mips_reg_names[69][0],		\
  &mips_reg_names[70][0], &mips_reg_names[71][0],		\
  &mips_reg_names[72][0], &mips_reg_names[73][0],		\
  &mips_reg_names[74][0], &mips_reg_names[75][0],		\
  &mips_reg_names[76][0], &mips_reg_names[77][0],		\
  &mips_reg_names[78][0], &mips_reg_names[79][0],		\
  &mips_reg_names[80][0], &mips_reg_names[81][0],		\
  &mips_reg_names[82][0], &mips_reg_names[83][0],		\
  &mips_reg_names[84][0], &mips_reg_names[85][0],		\
  &mips_reg_names[86][0], &mips_reg_names[87][0],		\
  &mips_reg_names[88][0], &mips_reg_names[89][0],		\
  &mips_reg_names[90][0], &mips_reg_names[91][0],		\
  &mips_reg_names[92][0], &mips_reg_names[93][0],		\
  &mips_reg_names[94][0], &mips_reg_names[95][0],		\
  &mips_reg_names[96][0], &mips_reg_names[97][0],		\
  &mips_reg_names[98][0], &mips_reg_names[99][0],		\
  &mips_reg_names[100][0], &mips_reg_names[101][0],		\
  &mips_reg_names[102][0], &mips_reg_names[103][0],		\
  &mips_reg_names[104][0], &mips_reg_names[105][0],		\
  &mips_reg_names[106][0], &mips_reg_names[107][0],		\
  &mips_reg_names[108][0], &mips_reg_names[109][0],		\
  &mips_reg_names[110][0], &mips_reg_names[111][0],		\
  &mips_reg_names[112][0], &mips_reg_names[113][0],		\
  &mips_reg_names[114][0], &mips_reg_names[115][0],		\
  &mips_reg_names[116][0], &mips_reg_names[117][0],		\
  &mips_reg_names[118][0], &mips_reg_names[119][0],		\
  &mips_reg_names[120][0], &mips_reg_names[121][0],		\
  &mips_reg_names[122][0], &mips_reg_names[123][0],		\
  &mips_reg_names[124][0], &mips_reg_names[125][0],		\
  &mips_reg_names[126][0], &mips_reg_names[127][0],		\
  &mips_reg_names[128][0], &mips_reg_names[129][0],		\
  &mips_reg_names[130][0], &mips_reg_names[131][0],		\
  &mips_reg_names[132][0], &mips_reg_names[133][0],		\
  &mips_reg_names[134][0], &mips_reg_names[135][0],		\
  &mips_reg_names[136][0], &mips_reg_names[137][0],		\
  &mips_reg_names[138][0], &mips_reg_names[139][0],		\
  &mips_reg_names[140][0], &mips_reg_names[141][0],		\
  &mips_reg_names[142][0], &mips_reg_names[143][0],		\
}

/* The names of the registers in the RTL dumps.  */

#define DEBUG_REGISTER_NAMES						\
{									\
  "$0",    "at",    "v0",    "v1",    "a0",    "a1",    "a2",    "a3",	\
  "t0",    "t1",    "t2",    "t3",    "t4",    "t5",    "t6",    "t7",	\
  "s0",    "s1",    "s2",    "s3",    "s4",    "s5",    "s6",    "s7",	\
  "t8",    "t9",    "k0",    "k1",    "gp",    "sp",    "$fp",   "ra",	\
  "$f0",   "$f1",   "$f2",   "$f3",   "$f4",   "$f5",   "$f6",   "$f7",	\
  "$f8",   "$f9",   "$f10",  "$f11",  "$f12",  "$f13",  "$f14",  "$f15",	\
  "$f16",  "$f17",  "$f18",  "$f19",  "$f20",  "$f21",  "$f22",  "$f23",	\
  "$f24",  "$f25",  "$f26",  "$f27",  "$f28",  "$f29",  "$f30",  "$f31",	\
  "hi",    "lo",    "hi1",   "lo1",   "$fcc",  "$rap",  "$ap",   "$facc",	\
  "sa",    "nr2",   "nr3",   "nr4",   "ACC",   "Q",     "I",     "R",	\
  "$c0r0", "$c0r1", "$c0r2", "$c0r3", "$c0r4", "$c0r5", "$c0r6", "$c0r7",	\
  "$c0r8", "$c0r9", "$c0r10", "$c0r11", "$c0r12", "$c0r13", "$c0r14", "$c0r15",	\
  "$c0r16", "$c0r17", "$c0r18", "$c0r19", "$c0r20", "$c0r21", "$c0r22", "$c0r23",	\
  "$c0r24", "$c0r25", "$c0r26", "$c0r27", "$c0r28", "$c0r29", "$c0r30", "$c0r31",	\
  "vf0",   "vf1",   "vf2",   "vf3",   "vf4",   "vf5",   "vf6",   "vf7",	\
  "vf8",   "vf9",   "vf10",  "vf11",  "vf12",  "vf13",  "vf14",  "vf15",	\
  "vf16",  "vf17",  "vf18",  "vf19",  "vf20",  "vf21",  "vf22",  "vf23",	\
  "vf24",  "vf25",  "vf26",  "vf27",  "vf28",  "vf29",  "vf30",  "vf31",	\
}

/* If defined, a C initializer for an array of structures
   containing a name and a register number.  This macro defines
   additional names for hard registers, thus allowing the `asm'
   option in declarations to refer to registers using alternate
   names.

   We define both names for the integer registers here.  */

#define ADDITIONAL_REGISTER_NAMES					\
{									\
  { "$0",	 0 + GP_REG_FIRST },					\
  { "$1",	 1 + GP_REG_FIRST },					\
  { "$2",	 2 + GP_REG_FIRST },					\
  { "$3",	 3 + GP_REG_FIRST },					\
  { "$4",	 4 + GP_REG_FIRST },					\
  { "$5",	 5 + GP_REG_FIRST },					\
  { "$6",	 6 + GP_REG_FIRST },					\
  { "$7",	 7 + GP_REG_FIRST },					\
  { "$8",	 8 + GP_REG_FIRST },					\
  { "$9",	 9 + GP_REG_FIRST },					\
  { "$10",	10 + GP_REG_FIRST },					\
  { "$11",	11 + GP_REG_FIRST },					\
  { "$12",	12 + GP_REG_FIRST },					\
  { "$13",	13 + GP_REG_FIRST },					\
  { "$14",	14 + GP_REG_FIRST },					\
  { "$15",	15 + GP_REG_FIRST },					\
  { "$16",	16 + GP_REG_FIRST },					\
  { "$17",	17 + GP_REG_FIRST },					\
  { "$18",	18 + GP_REG_FIRST },					\
  { "$19",	19 + GP_REG_FIRST },					\
  { "$20",	20 + GP_REG_FIRST },					\
  { "$21",	21 + GP_REG_FIRST },					\
  { "$22",	22 + GP_REG_FIRST },					\
  { "$23",	23 + GP_REG_FIRST },					\
  { "$24",	24 + GP_REG_FIRST },					\
  { "$25",	25 + GP_REG_FIRST },					\
  { "$26",	26 + GP_REG_FIRST },					\
  { "$27",	27 + GP_REG_FIRST },					\
  { "$28",	28 + GP_REG_FIRST },					\
  { "$29",	29 + GP_REG_FIRST },					\
  { "$30",	30 + GP_REG_FIRST },					\
  { "$31",	31 + GP_REG_FIRST },					\
  { "$sp",	29 + GP_REG_FIRST },					\
  { "$fp",	30 + GP_REG_FIRST },					\
  { "at",	 1 + GP_REG_FIRST },					\
  { "v0",	 2 + GP_REG_FIRST },					\
  { "v1",	 3 + GP_REG_FIRST },					\
  { "a0",	 4 + GP_REG_FIRST },					\
  { "a1",	 5 + GP_REG_FIRST },					\
  { "a2",	 6 + GP_REG_FIRST },					\
  { "a3",	 7 + GP_REG_FIRST },					\
  { "t0",	 8 + GP_REG_FIRST },					\
  { "t1",	 9 + GP_REG_FIRST },					\
  { "t2",	10 + GP_REG_FIRST },					\
  { "t3",	11 + GP_REG_FIRST },					\
  { "t4",	12 + GP_REG_FIRST },					\
  { "t5",	13 + GP_REG_FIRST },					\
  { "t6",	14 + GP_REG_FIRST },					\
  { "t7",	15 + GP_REG_FIRST },					\
  { "s0",	16 + GP_REG_FIRST },					\
  { "s1",	17 + GP_REG_FIRST },					\
  { "s2",	18 + GP_REG_FIRST },					\
  { "s3",	19 + GP_REG_FIRST },					\
  { "s4",	20 + GP_REG_FIRST },					\
  { "s5",	21 + GP_REG_FIRST },					\
  { "s6",	22 + GP_REG_FIRST },					\
  { "s7",	23 + GP_REG_FIRST },					\
  { "t8",	24 + GP_REG_FIRST },					\
  { "t9",	25 + GP_REG_FIRST },					\
  { "k0",	26 + GP_REG_FIRST },					\
  { "k1",	27 + GP_REG_FIRST },					\
  { "gp",	28 + GP_REG_FIRST },					\
  { "sp",	29 + GP_REG_FIRST },					\
  { "fp",	30 + GP_REG_FIRST },					\
  { "ra",	31 + GP_REG_FIRST },					\
  { "$sp",	29 + GP_REG_FIRST },					\
  { "$fp",	30 + GP_REG_FIRST }					\
}

/* A C compound statement to output to stdio stream STREAM the
   assembler syntax for an instruction operand X.  See mips5900.c for the
   MIPS specific codes.  */

#define PRINT_OPERAND(FILE, X, CODE) print_operand (FILE, X, CODE)

/* A C expression which evaluates to true if CODE is a valid
   punctuation character for use in the `PRINT_OPERAND' macro.  */

#define PRINT_OPERAND_PUNCT_VALID_P(CODE) mips_print_operand_punct[CODE]

/* A C compound statement to output to stdio stream STREAM the
   assembler syntax for an instruction operand that is a memory
   reference whose address is ADDR.  ADDR is an RTL expression.  */

#define PRINT_OPERAND_ADDRESS(FILE, ADDR) print_operand_address (FILE, ADDR)

/* A C statement, to be executed after all slot-filler instructions
   have been output.  */

#define DBR_OUTPUT_SEQEND(STREAM)					\
do									\
  {									\
    if (set_nomacro > 0 && --set_nomacro == 0)				\
      fputs ("\t.set\tmacro\n", STREAM);				\
									\
    if (set_noreorder > 0 && --set_noreorder == 0)			\
      fputs ("\t.set\treorder\n", STREAM);				\
									\
    dslots_jump_filled++;						\
    fputs ("\n", STREAM);						\
  }									\
while (0)

/* How to tell the debugger about changes of source files.  */

#define SET_FILE_NUMBER() ++num_source_filenames

#define ASM_OUTPUT_SOURCE_FILENAME(STREAM, NAME)			\
  mips_output_filename (STREAM, NAME)

#define ASM_OUTPUT_FILENAME(STREAM, NUM_SOURCE_FILENAMES, NAME)		\
do									\
  {									\
    fprintf (STREAM, "\t.file\t%d ", NUM_SOURCE_FILENAMES);		\
    output_quoted_string (STREAM, NAME);				\
    fputs ("\n", STREAM);						\
  }									\
while (0)

/* This is how to output a note the debugger telling it the line number
   to which the following sequence of instructions corresponds.  */

#define ASM_OUTPUT_SOURCE_LINE(STREAM, LINE)				\
  mips_output_lineno (STREAM, LINE)

/* The MIPS implementation uses some labels for its own purpose.  The
   following lists what labels are created, and are all formed by the
   pattern $L[a-z].*.  The machine independent portion of GCC creates
   labels matching:  $L[A-Z][0-9]+ and $L[0-9]+.

	LM[0-9]+	Silicon Graphics/ECOFF stabs label before each stmt.
	$Lb[0-9]+	Begin blocks for MIPS debug support
	$Le[0-9]+	End blocks for MIPS debug support  */

/* This is how to output the definition of a user-level label named NAME,
   such as the label on a static function or variable NAME.  */

#define ASM_OUTPUT_LABEL(STREAM,NAME)					\
do {									\
  assemble_name (STREAM, NAME);						\
  fputs (":\n", STREAM);						\
} while (0)

/* This is how to output a command to make the user-level label named NAME
   defined for reference from other files.  */

#define ASM_GLOBALIZE_LABEL(STREAM,NAME)				\
  do {									\
    fputs ("\t.globl\t", STREAM);					\
    assemble_name (STREAM, NAME);					\
    fputs ("\n", STREAM);						\
  } while (0)

/* Common symbols give their alignment in bytes.  */

#define ASM_OUTPUT_ALIGNED_COMMON(STREAM, NAME, SIZE, ALIGN)		\
  do {									\
    mips_declare_object (STREAM, NAME, "\n\t.comm\t", ",%u,", (SIZE));	\
    fprintf (STREAM, "%u\n", (ALIGN) / BITS_PER_UNIT);			\
  } while (0)

/* Uninitialized statics go to .sbss within -G and else to .bss: a label,
   then the alignment and the size, between .section and .previous.  */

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

/* This is how to declare a function name.  The actual work of
   emitting the label is moved to mips_output_function_prologue, so that
   we can get the line number correctly emitted before the .ent directive,
   and after any .file directives.  */

#define ASM_DECLARE_FUNCTION_NAME(STREAM,NAME,DECL)

/* This is how to declare the size of a function.  */

#define ASM_DECLARE_FUNCTION_SIZE(FILE, FNAME, DECL)			\
do {									\
    if (!flag_inhibit_size_directive)					\
      {									\
	fputs ("\t.size\t", FILE);					\
	assemble_name (FILE, FNAME);					\
	fputs (", .-", FILE);						\
	assemble_name (FILE, FNAME);					\
	putc ('\n', FILE);						\
      }									\
} while (0)

/* This is how to output an internal numbered label where
   PREFIX is the class of label and NUM is the number within the class.  */

#undef ASM_OUTPUT_INTERNAL_LABEL
#define ASM_OUTPUT_INTERNAL_LABEL(STREAM,PREFIX,NUM)			\
  fprintf (STREAM, "%s%s%d:\n", LOCAL_LABEL_PREFIX, PREFIX, NUM)

/* This is how to store into the string LABEL
   the symbol_ref name of an internal numbered label where
   PREFIX is the class of label and NUM is the number within the class.
   This is suitable for output with `assemble_name'.  */

#undef ASM_GENERATE_INTERNAL_LABEL
#define ASM_GENERATE_INTERNAL_LABEL(LABEL,PREFIX,NUM)			\
  sprintf ((LABEL), "*%s%s%ld", (LOCAL_LABEL_PREFIX), (PREFIX), (long)(NUM))

/* This is how to output an element of a case-vector that is absolute.  */

#define ASM_OUTPUT_ADDR_VEC_ELT(STREAM, VALUE)				\
  fprintf (STREAM, "\t.word\t%sL%d\n", LOCAL_LABEL_PREFIX, VALUE)

/* This is how to output an element of a case-vector that is relative.  */

#define ASM_OUTPUT_ADDR_DIFF_ELT(STREAM, BODY, VALUE, REL)		\
  fprintf (STREAM, "\t.word\t%sL%d\n", LOCAL_LABEL_PREFIX, VALUE)

/* This is how to output an assembler line
   that says to advance the location counter
   to a multiple of 2**LOG bytes.  */

#define ASM_OUTPUT_ALIGN(STREAM,LOG)					\
  fprintf (STREAM, "\t.align\t%d\n", (LOG))

/* The same, but skipping at most MAX_SKIP bytes, for functions, loops and
   jump targets.  */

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

/* This is how to output an assembler line to advance the location
   counter by SIZE bytes.  */

#undef ASM_OUTPUT_SKIP
#define ASM_OUTPUT_SKIP(STREAM,SIZE)					\
  fprintf (STREAM, "\t.space\t%u\n", (SIZE))

/* This is how to output a string.  */
#undef ASM_OUTPUT_ASCII
#define ASM_OUTPUT_ASCII(STREAM, STRING, LEN)				\
  mips_output_ascii (STREAM, STRING, LEN)

/* Handle certain cpp directives used in header files on sysV.  */
#define SCCS_DIRECTIVE

/* Output #ident as a in the read-only data section.  */
#undef  ASM_OUTPUT_IDENT
#define ASM_OUTPUT_IDENT(FILE, STRING)					\
{									\
  const char *p = STRING;						\
  int size = strlen (p) + 1;						\
  rdata_section ();							\
  assemble_string (p, size);						\
}

/* Default to -G 8 */
#ifndef MIPS_DEFAULT_GVALUE
#define MIPS_DEFAULT_GVALUE 8
#endif

/* Define the strings to put out for each section in the object file.  */
#define TEXT_SECTION_ASM_OP	"\t.text"	/* instructions */
#define DATA_SECTION_ASM_OP	"\t.data"	/* large data */
#define SDATA_SECTION_ASM_OP	"\t.sdata"	/* small data */
#define RDATA_SECTION_ASM_OP	"\t.rdata"	/* read-only data */

#define BSS_SECTION_ASM_OP	"\t.section\t.bss"
#define SBSS_SECTION_ASM_OP	"\t.section .sbss"
#define INIT_SECTION_ASM_OP	"\t.section\t.init"
#define FINI_SECTION_ASM_OP	"\t.section\t.fini"

/* Switch into a generic section.  */
#define TARGET_ASM_NAMED_SECTION  default_elf_asm_named_section

#undef READONLY_DATA_SECTION
#define READONLY_DATA_SECTION	rdata_section

#define SMALL_DATA_SECTION	sdata_section

/* What other sections we support other than the normal .data/.text.  */

#undef EXTRA_SECTIONS
#define EXTRA_SECTIONS in_sdata, in_rdata

/* Define the additional functions to select our additional sections.  */

/* on the MIPS it is not a good idea to put constants in the text
   section, since this defeats the sdata/data mechanism.  This is
   especially true when -O is used.  In this case an effort is made to
   address with faster (gp) register relative addressing, which can
   only get at sdata and sbss items (there is no stext !!)  However,
   if the constant is too large for sdata, and it's readonly, it
   will go into the .rdata section.  */

#undef EXTRA_SECTION_FUNCTIONS
#define EXTRA_SECTION_FUNCTIONS						\
void									\
sdata_section ()							\
{									\
  if (in_section != in_sdata)						\
    {									\
      fprintf (asm_out_file, "%s\n", SDATA_SECTION_ASM_OP);		\
      in_section = in_sdata;						\
    }									\
}									\
									\
void									\
rdata_section ()							\
{									\
  if (in_section != in_rdata)						\
    {									\
      fprintf (asm_out_file, "%s\n", RDATA_SECTION_ASM_OP);		\
      in_section = in_rdata;						\
    }									\
}

/* Given a decl node or constant node, choose the section to output it in
   and select that section.  */

#undef SELECT_RTX_SECTION
#define SELECT_RTX_SECTION(MODE, RTX, ALIGN) \
  mips_select_rtx_section (MODE, RTX)

#undef SELECT_SECTION
#define SELECT_SECTION(DECL, RELOC, ALIGN) \
  mips_select_section (DECL, RELOC)

/* The following macro defines the format used to output the second
   operand of the .type assembler directive.  */

#define TYPE_OPERAND_FMT        "@%s"

/* Define the strings used for the special svr4 .type and .size directives.  */

#define TYPE_ASM_OP	"\t.type\t"
#define SIZE_ASM_OP	"\t.size\t"

/* These macros generate the special .type and .size directives which
   are used to set the corresponding fields of the linker symbol table
   entries in an ELF object file under SVR4.  These macros also output
   the starting labels for the relevant functions/objects.  */

/* Write the extra assembler code needed to declare an object properly.  */

#define ASM_DECLARE_OBJECT_NAME(FILE, NAME, DECL)			\
  do {									\
    fprintf (FILE, "%s", TYPE_ASM_OP);					\
    assemble_name (FILE, NAME);						\
    putc (',', FILE);							\
    fprintf (FILE, TYPE_OPERAND_FMT, "object");				\
    putc ('\n', FILE);							\
    size_directive_output = 0;						\
    if (!flag_inhibit_size_directive && DECL_SIZE (DECL))		\
      {									\
	size_directive_output = 1;					\
	fprintf (FILE, "%s", SIZE_ASM_OP);				\
	assemble_name (FILE, NAME);					\
	fprintf (FILE, ",");						\
	fprintf (FILE, HOST_WIDE_INT_PRINT_DEC,				\
	  int_size_in_bytes (TREE_TYPE (DECL)));			\
	fprintf (FILE, "\n");						\
      }									\
    mips_declare_object (FILE, NAME, "", ":\n", 0);			\
  } while (0)

/* Output the size directive for a decl in rest_of_decl_compilation
   in the case where we did not do so before the initializer.
   Once we find the error_mark_node, we know that the value of
   size_directive_output was set
   by ASM_DECLARE_OBJECT_NAME when it was run for the same decl.  */

#define ASM_FINISH_DECLARE_OBJECT(FILE, DECL, TOP_LEVEL, AT_END)	 \
do {									 \
     const char *name = XSTR (XEXP (DECL_RTL (DECL), 0), 0);		 \
     if (!flag_inhibit_size_directive && DECL_SIZE (DECL)		 \
         && ! AT_END && TOP_LEVEL					 \
	 && DECL_INITIAL (DECL) == error_mark_node			 \
	 && !size_directive_output)					 \
       {								 \
	 size_directive_output = 1;					 \
	 fprintf (FILE, "%s", SIZE_ASM_OP);				 \
	 assemble_name (FILE, name);					 \
	 fprintf (FILE, ",");						 \
	 fprintf (FILE, HOST_WIDE_INT_PRINT_DEC,			 \
		  int_size_in_bytes (TREE_TYPE (DECL)));		 \
	 fprintf (FILE, "\n");						 \
       }								 \
   } while (0)

#define ASM_OUTPUT_DEF(FILE,LABEL1,LABEL2)                            \
 do { fputc ( '\t', FILE);                                            \
      assemble_name (FILE, LABEL1);                                   \
      fputs ( " = ", FILE);                                           \
      assemble_name (FILE, LABEL2);                                   \
      fputc ( '\n', FILE);                                            \
 } while (0)

#define ASM_WEAKEN_LABEL(FILE,NAME) ASM_OUTPUT_WEAK_ALIAS(FILE,NAME,0)
#define ASM_OUTPUT_WEAK_ALIAS(FILE,NAME,VALUE)	\
 do {						\
  fputs ("\t.weak\t", FILE);			\
  assemble_name (FILE, NAME);			\
  if (VALUE)					\
    {						\
      fputc (' ', FILE);			\
      assemble_name (FILE, VALUE);		\
    }						\
  fputc ('\n', FILE);				\
 } while (0)

#define MAKE_DECL_ONE_ONLY(DECL) (DECL_WEAK (DECL) = 1)

/* Put one-only objects in link-once sections.  */

#undef UNIQUE_SECTION
#define UNIQUE_SECTION(DECL,RELOC) mips_unique_section (DECL, RELOC)

/* Store in OUTPUT a string (made with alloca) containing
   an assembler-name for a local static variable named NAME.
   LABELNO is an integer which is different for each call.  */

#define ASM_FORMAT_PRIVATE_NAME(OUTPUT, NAME, LABELNO)			\
( (OUTPUT) = (char *) alloca (strlen ((NAME)) + 10),			\
  sprintf ((OUTPUT), "%s.%d", (NAME), (LABELNO)))

/* How to start an assembler comment.
   The leading space is important (the mips native assembler requires it).  */
#define ASM_COMMENT_START " #"

/* Macros for mips-tfile.c to encapsulate stabs in ECOFF, and for
   mips-tdump.c to print them out.

   These must match the corresponding definitions in gdb/mipsread.c.
   Unfortunately, gcc and gdb do not currently share any directories.  */

#define CODE_MASK 0x8F300
#define MIPS_IS_STAB(sym) (((sym)->index & 0xFFF00) == CODE_MASK)
#define MIPS_MARK_STAB(code) ((code)+CODE_MASK)
#define MIPS_UNMARK_STAB(code) ((code)-CODE_MASK)

/* Size_t and ptrdiff_t have 32 bits.  */
#define NO_BUILTIN_SIZE_TYPE
#define SIZE_TYPE "unsigned int"
#define NO_BUILTIN_PTRDIFF_TYPE
#define PTRDIFF_TYPE "int"

/* US Software GOFAST library support for what the FPU does not do.  */
#include "gofast.h"
#define INIT_TARGET_OPTABS INIT_GOFAST_OPTABS

/* There is no directive for external symbols.  This is defined all the same,
   because the address of an external variable is made when the parser finds
   the first use of the variable then.  */
#undef ASM_OUTPUT_EXTERNAL
#define ASM_OUTPUT_EXTERNAL(STREAM, DECL, NAME) ((void) 0)
