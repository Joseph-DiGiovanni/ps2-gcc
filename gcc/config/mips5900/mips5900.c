/* Subroutines for insn-output.c for the MIPS R5900 (the PlayStation 2's
   Emotion Engine).
   Copyright (C) 1989, 1990, 1991, 1993, 1994, 1995, 1996, 1997, 1998,
   1999, 2000, 2001, 2002 Free Software Foundation, Inc.
   Derived from the MIPS port, contributed by A. Lichnewsky,
   lich@inria.inria.fr, changed by Michael Meissner, meissner@osf.org, with
   64 bit r4000 support by Ian Lance Taylor, ian@cygnus.com, and
   Brendan Eich, brendan@microunity.com.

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

#include "config.h"
#include "system.h"
#include "rtl.h"
#include "regs.h"
#include "hard-reg-set.h"
#include "real.h"
#include "insn-config.h"
#include "conditions.h"
#include "insn-attr.h"
#include "recog.h"
#include "toplev.h"
#include "output.h"
#include "tree.h"
#include "function.h"
#include "expr.h"
#include "optabs.h"
#include "flags.h"
#include "basic-block.h"
#include "reload.h"
#include "tm_p.h"
#include "ggc.h"
#include "gstab.h"
#include "hashtab.h"
#include "debug.h"
#include "target.h"
#include "target-def.h"
#include "sched-int.h"

/* Enumeration for all of the relational tests, so that we can build
   arrays indexed by the test type, and not worry about the order
   of EQ, NE, etc.  */

enum internal_test {
    ITEST_EQ,
    ITEST_NE,
    ITEST_GT,
    ITEST_GE,
    ITEST_LT,
    ITEST_LE,
    ITEST_GTU,
    ITEST_GEU,
    ITEST_LTU,
    ITEST_LEU,
    ITEST_MAX
  };

static enum internal_test map_test_to_internal_test	PARAMS ((enum rtx_code));
static void block_move_loop			PARAMS ((rtx, rtx,
							 unsigned int,
							 int,
							 rtx, rtx));
static void block_move_call			PARAMS ((rtx, rtx, rtx));
static rtx mips_add_large_offset_to_sp		PARAMS ((HOST_WIDE_INT));
static void mips_annotate_frame_insn		PARAMS ((rtx, rtx));
static rtx mips_frame_set			PARAMS ((enum machine_mode,
							 int, int));
static void mips_emit_frame_related_store	PARAMS ((rtx, rtx,
							 HOST_WIDE_INT));
static void note_wide_reg_sets			PARAMS ((rtx));
static int mips_frame_address_reg		PARAMS ((rtx *, void *));
static int mips_replace_frame_address		PARAMS ((rtx *, void *));
static void mips_replace_frame_addresses	PARAMS ((void));
static void save_restore_insns			PARAMS ((int, rtx, long));
static void abort_with_insn			PARAMS ((rtx, const char *))
  ATTRIBUTE_NORETURN;
static int symbolic_expression_p                PARAMS ((rtx));
static bool mips_assemble_integer	  PARAMS ((rtx, unsigned int, int));
static void mips_output_function_epilogue PARAMS ((FILE *, HOST_WIDE_INT));
static void mips_output_function_prologue PARAMS ((FILE *, HOST_WIDE_INT));
static enum processor_type mips_parse_cpu       PARAMS ((const char *));
static void mips_parse_vu0_registers		PARAMS ((void));
static int mips_issue_rate			PARAMS ((void));
static int mips_hi1_p			PARAMS ((rtx *, void *));
static int mips_sched_pipes			PARAMS ((rtx));
static int mips_vu0_acc_use_p			PARAMS ((rtx, rtx));
static int mips_adjust_cost			PARAMS ((rtx, rtx, rtx, int));
static void mips_sched_init			PARAMS ((FILE *, int, int));
static int mips_sched_hilo_p			PARAMS ((rtx));
static int mips_sched_acc_used_p		PARAMS ((rtx, rtx));
static int mips_sched_product_pairs		PARAMS ((rtx));
static int mips_sched_product_conflict_p	PARAMS ((rtx));
static int mips_sched_product_uses		PARAMS ((rtx, rtx));
static int mips_sched_variable_issue		PARAMS ((FILE *, int, rtx, int));
static int mips_sched_delay_insn		PARAMS ((rtx));
static int mips_fp_move_insn_p		PARAMS ((rtx));
static void mips_print_vu0_fields		PARAMS ((FILE *, rtx, int));
static int mips_sched_simd_p			PARAMS ((rtx));
static int mips_sched_vu0_p			PARAMS ((rtx));
static int mips_sched_fp_p			PARAMS ((rtx));
static int mips_sched_pair_p			PARAMS ((rtx, rtx));
static int mips_sched_reorder			PARAMS ((FILE *, int, rtx *,
							 int *, int));
static int mips_base_reg_p			PARAMS ((rtx, int));
static void mips5900_init_builtins		PARAMS ((void));
static rtx mips5900_expand_builtin		PARAMS ((tree, rtx, rtx,
							 enum machine_mode,
							 int));

/* Global variables for machine-dependent things.  */

/* Threshold for data being put into the small data/bss area, instead
   of the normal data area (references to the small data/bss area take
   1 instruction, and use the global pointer, references to the normal
   data area takes 2 instructions).  */
int mips_section_threshold = -1;

/* Count the number of .file directives, so that .loc is up to date.  */
int num_source_filenames = 0;

/* Count the number of sdb related labels are generated (to find block
   start and end boundaries).  */
int sdb_label_count = 0;

/* Next label # for each statement for Silicon Graphics IRIS systems.  */
int sym_lineno = 0;

/* Non-zero if inside of a function, because the stupid MIPS asm can't
   handle .files inside of functions.  */
int inside_function = 0;

/* The assembler output file, by the name the debug output macros use.  */
FILE *asm_out_text_file;

/* Name of the file containing the current function.  */
const char *current_function_file = "";

/* Whether to suppress issuing .loc's because the user attempted
   to change the filename within a function.  */
int ignore_line_number = FALSE;

/* Number of nested .set noreorder, noat, nomacro, and volatile requests.  */
int set_noreorder;
int set_noat;
int set_nomacro;
int set_volatile;

/* The next branch instruction is a branch likely, not branch normal.  */
int mips_branch_likely;

/* Count of delay slots and how many are filled.  */
int dslots_load_total;
int dslots_load_filled;
int dslots_jump_filled;

/* Number of 1/2/3 word references to data items (ie, not jal's).  */
int num_refs[3];

/* Cached operands, and operator to compare for use in set/branch/trap
   on condition codes.  */
rtx branch_cmp[2];

/* what type of branch to use */
enum cmp_type branch_type;

/* The target cpu for code generation.  */
enum processor_type mips_arch;

/* The target cpu for optimization and scheduling.  */
enum processor_type mips_tune;

/* which instruction set architecture to use.  */
int mips_isa;

/* Strings to hold which cpu and instruction set architecture to use.  */
const char *mips_cpu_string;	/* for -mcpu=<xxx> */
const char *mips_arch_string;   /* for -march=<xxx> */
const char *mips_tune_string;   /* for -mtune=<xxx> */
const char *mips_isa_string;	/* for -mips{1,2,3,4} */

/* This is only used to determine if an type size setting option was
   explicitly specified (-mlong64, -mint64, -mlong32).  The specs
   set this option if such an option is used.  */
const char *mips_explicit_type_size_string;

/* The registers of -mvu0-use-vf<n>-vf<m>, as a string and as numbers.  */
const char *mips_vu0_string;
static tree mips_init_va_list_field	PARAMS ((tree, tree, rtx, int));
static void mips_va_arg_in_save_area	PARAMS ((tree, tree, HOST_WIDE_INT,
						 rtx));
static int mips_vu0_first, mips_vu0_last = -1;

/* For -mprofile-function.  */
const char *mips_profile_function_string;

const char *mips_cache_flush_func = CACHE_FLUSH_FUNC;

/* If TRUE, we split addresses into their high and low parts in the RTL.  */
int mips_split_addresses;

/* High and low marks for floating point values which we will accept
   as legitimate constants for LEGITIMATE_CONSTANT_P.  These are
   initialized in override_options.  */
REAL_VALUE_TYPE dfhigh, dflow, sfhigh, sflow;

/* Mode used for saving/restoring general purpose registers.  */
#define gpr_mode DImode

/* Nonzero if REG is the argument pointer or the return address pointer.
   These are not eliminated by reload: they are replaced by the stack or
   frame pointer when the prologue is generated.  */
#define FRAME_ADDRESS_REG_P(REG) \
  (REGNO (REG) == ARG_POINTER_REGNUM \
   || REGNO (REG) == RETURN_ADDRESS_POINTER_REGNUM)

/* Nonzero if variable arguments can be in floating point registers.  A
   double needs two registers and does not fit, unless it is short.  */
#define FLOAT_VARARGS_P \
  (TARGET_HARD_FLOAT && TYPE_PRECISION (double_type_node) <= 32)

/* The most space that the prologue can add to the frame.  */
#define SAVED_REGS_SIZE_MAX (33 * 16)

/* Nonzero if class C only has parts of HI and LO.  */
#define MD_CLASS_P(C) \
  ((C) == HI_REG || (C) == LO_REG || (C) == HI1_REG || (C) == LO1_REG	\
   || (C) == HILO0_REGS || (C) == HILO1_REGS || (C) == HILO_REGS)

/* The mode each general register is saved in by the current function, if
   it is wider than GPR_MODE.  */
static enum machine_mode gp_reg_save_mode[GP_REG_NUM];

/* Array giving truth value on whether or not a given hard register
   can support a given mode.  */
char mips_hard_regno_mode_ok[(int)MAX_MACHINE_MODE][FIRST_PSEUDO_REGISTER];

/* Current frame information calculated by compute_frame_size.  */
struct mips_frame_info current_frame_info;

/* List of all MIPS punctuation characters used by print_operand.  */
char mips_print_operand_punct[256];

/* Map GCC register number to debugger register number.  */
int mips_dbx_regno[FIRST_PSEUDO_REGISTER];

/* Buffer to use to enclose a load/store operation with %{ %} to
   turn on .set volatile.  */
static char volatile_buffer[60];

/* Hardware names for the registers.  If -mrnames is used, this
   will be overwritten with mips_sw_reg_names.  */

char mips_reg_names[][8] =
{
 "$0",   "$1",   "$2",   "$3",   "$4",   "$5",   "$6",   "$7",
 "$8",   "$9",   "$10",  "$11",  "$12",  "$13",  "$14",  "$15",
 "$16",  "$17",  "$18",  "$19",  "$20",  "$21",  "$22",  "$23",
 "$24",  "$25",  "$26",  "$27",  "$28",  "$sp",  "$fp",  "$31",
 "$f0",  "$f1",  "$f2",  "$f3",  "$f4",  "$f5",  "$f6",  "$f7",
 "$f8",  "$f9",  "$f10", "$f11", "$f12", "$f13", "$f14", "$f15",
 "$f16", "$f17", "$f18", "$f19", "$f20", "$f21", "$f22", "$f23",
 "$f24", "$f25", "$f26", "$f27", "$f28", "$f29", "$f30", "$f31",
 "hi",   "lo",   "hi1",  "lo1",  "$fcc", "$rap", "$ap",  "$facc",
 "nr1",  "nr2",  "nr3",  "nr4",  "ACC",  "Q",    "I",    "R",
 "$c0r0", "$c0r1", "$c0r2", "$c0r3",
 "$c0r4", "$c0r5", "$c0r6", "$c0r7",
 "$c0r8", "$c0r9", "$c0r10", "$c0r11",
 "$c0r12", "$c0r13", "$c0r14", "$c0r15",
 "$c0r16", "$c0r17", "$c0r18", "$c0r19",
 "$c0r20", "$c0r21", "$c0r22", "$c0r23",
 "$c0r24", "$c0r25", "$c0r26", "$c0r27",
 "$c0r28", "$c0r29", "$c0r30", "$c0r31",
 "vf0", "vf1", "vf2", "vf3", "vf4", "vf5", "vf6", "vf7",
 "vf8", "vf9", "vf10", "vf11", "vf12", "vf13", "vf14", "vf15",
 "vf16", "vf17", "vf18", "vf19", "vf20", "vf21", "vf22", "vf23",
 "vf24", "vf25", "vf26", "vf27", "vf28", "vf29", "vf30", "vf31",
};

/* Mips software names for the registers, used to overwrite the
   mips_reg_names array.  */

static const char mips_sw_reg_names[][8] =
{
  "$zero","$at",  "$v0",  "$v1",  "$a0",  "$a1",  "$a2",  "$a3",
  "$t0",  "$t1",  "$t2",  "$t3",  "$t4",  "$t5",  "$t6",  "$t7",
  "$s0",  "$s1",  "$s2",  "$s3",  "$s4",  "$s5",  "$s6",  "$s7",
  "$t8",  "$t9",  "$k0",  "$k1",  "$gp",  "$sp",  "$fp",  "$ra",
  "$f0",  "$f1",  "$f2",  "$f3",  "$f4",  "$f5",  "$f6",  "$f7",
  "$f8",  "$f9",  "$f10", "$f11", "$f12", "$f13", "$f14", "$f15",
  "$f16", "$f17", "$f18", "$f19", "$f20", "$f21", "$f22", "$f23",
  "$f24", "$f25", "$f26", "$f27", "$f28", "$f29", "$f30", "$f31",
 "hi",   "lo",   "hi1",  "lo1",  "$fcc", "$rap", "$ap",  "$facc",
 "nr1",  "nr2",  "nr3",  "nr4",  "ACC",  "Q",    "I",    "R",
 "$c0r0", "$c0r1", "$c0r2", "$c0r3",
 "$c0r4", "$c0r5", "$c0r6", "$c0r7",
 "$c0r8", "$c0r9", "$c0r10", "$c0r11",
 "$c0r12", "$c0r13", "$c0r14", "$c0r15",
 "$c0r16", "$c0r17", "$c0r18", "$c0r19",
 "$c0r20", "$c0r21", "$c0r22", "$c0r23",
 "$c0r24", "$c0r25", "$c0r26", "$c0r27",
 "$c0r28", "$c0r29", "$c0r30", "$c0r31",
 "vf0", "vf1", "vf2", "vf3", "vf4", "vf5", "vf6", "vf7",
 "vf8", "vf9", "vf10", "vf11", "vf12", "vf13", "vf14", "vf15",
 "vf16", "vf17", "vf18", "vf19", "vf20", "vf21", "vf22", "vf23",
 "vf24", "vf25", "vf26", "vf27", "vf28", "vf29", "vf30", "vf31",
};

/* Map hard register number to register class */
const enum reg_class mips_regno_to_class[] =
{
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  GR_REGS,       GR_REGS,       GR_REGS,       GR_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  FP_REGS,       FP_REGS,       FP_REGS,       FP_REGS,
  HILO0_REGS,    HILO0_REGS,    HILO1_REGS,    HILO1_REGS,
  FP_STATUS_REG,  ELIM_REGS,     ELIM_REGS,     FP_ACC_REG,
  NO_REGS,       NO_REGS,       NO_REGS,       NO_REGS,
  VU0_ACC_REG,   VU0_Q_REG,     VU0_I_REG,     VU0_R_REG,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  COP0_REGS,     COP0_REGS,     COP0_REGS,     COP0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
  VU0_REGS,      VU0_REGS,      VU0_REGS,      VU0_REGS,
};

/* Map register constraint character to register class.  */
enum reg_class mips_char_to_class[256];

/* Initialize the GCC target structure.  */
#undef TARGET_ASM_ALIGNED_HI_OP
#define TARGET_ASM_ALIGNED_HI_OP "\t.half\t"
#undef TARGET_ASM_ALIGNED_SI_OP
#define TARGET_ASM_ALIGNED_SI_OP "\t.word\t"
#undef TARGET_ASM_INTEGER
#define TARGET_ASM_INTEGER mips_assemble_integer

#undef TARGET_ASM_FUNCTION_PROLOGUE
#define TARGET_ASM_FUNCTION_PROLOGUE mips_output_function_prologue
#undef TARGET_ASM_FUNCTION_EPILOGUE
#define TARGET_ASM_FUNCTION_EPILOGUE mips_output_function_epilogue

#undef TARGET_SCHED_ADJUST_COST
#define TARGET_SCHED_ADJUST_COST mips_adjust_cost
#undef TARGET_SCHED_ISSUE_RATE
#define TARGET_SCHED_ISSUE_RATE mips_issue_rate
#undef TARGET_SCHED_REORDER
#define TARGET_SCHED_REORDER mips_sched_reorder
#undef TARGET_SCHED_INIT
#define TARGET_SCHED_INIT mips_sched_init
#undef TARGET_SCHED_VARIABLE_ISSUE
#define TARGET_SCHED_VARIABLE_ISSUE mips_sched_variable_issue
#undef TARGET_SCHED_DELAY_INSN
#define TARGET_SCHED_DELAY_INSN mips_sched_delay_insn

#undef TARGET_INIT_BUILTINS
#define TARGET_INIT_BUILTINS mips5900_init_builtins
#undef TARGET_EXPAND_BUILTIN
#define TARGET_EXPAND_BUILTIN mips5900_expand_builtin

struct gcc_target targetm = TARGET_INITIALIZER;

/* Return truth value of whether OP can be used as an operands
   where a register or 16 bit unsigned integer is needed.  */

int
uns_arith_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) == CONST_INT && SMALL_INT_UNSIGNED (op))
    return 1;

  return register_operand (op, mode);
}

/* Return truth value of whether OP can be used as an operands
   where a 16 bit integer is needed  */

int
arith_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) == CONST_INT && SMALL_INT (op))
    return 1;

  return register_operand (op, mode);
}

/* Return truth value of whether OP can be used as an operand in a two
   address arithmetic insn (such as set 123456,%o4) of mode MODE.  */

int
arith32_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) == CONST_INT)
    return 1;

  return register_operand (op, mode);
}

/* Return truth value of whether OP is an integer which fits in 16 bits.  */

int
small_int (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  return (GET_CODE (op) == CONST_INT && SMALL_INT (op));
}

/* Return truth value of whether OP is a 32 bit integer which is too big to
   be loaded with one instruction.  */

int
large_int (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  HOST_WIDE_INT value;

  if (GET_CODE (op) != CONST_INT)
    return 0;

  value = INTVAL (op);

  /* ior reg,$r0,value */
  if ((value & ~ ((HOST_WIDE_INT) 0x0000ffff)) == 0)
    return 0;

  /* subu reg,$r0,value */
  if (((unsigned HOST_WIDE_INT) (value + 32768)) <= 32767)
    return 0;

  /* lui reg,value>>16 */
  if ((value & 0x0000ffff) == 0)
    return 0;

  return 1;
}

/* Return truth value of whether OP is a register or the constant 0.  */

int
reg_or_0_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  switch (GET_CODE (op))
    {
    case CONST_INT:
      return INTVAL (op) == 0;

    case CONST_DOUBLE:
      return op == CONST0_RTX (mode);

    case REG:
    case SUBREG:
      return register_operand (op, mode);

    default:
      break;
    }

  return 0;
}

/* Return truth value of whether OP is a register or the constant 0,
   even in mips16 mode.  */

int
true_reg_or_0_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  switch (GET_CODE (op))
    {
    case CONST_INT:
      return INTVAL (op) == 0;

    case CONST_DOUBLE:
      return op == CONST0_RTX (mode);

    case REG:
    case SUBREG:
      return register_operand (op, mode);

    default:
      break;
    }

  return 0;
}

/* Return nonzero if VALUE can be loaded into a DImode register by one
   instruction.  */

static int
mips_const_di_simple_p (value)
     HOST_WIDE_INT value;
{
  return ((unsigned HOST_WIDE_INT) (value + 0x8000) < 0x10000
	  || (unsigned HOST_WIDE_INT) value < 0x10000
	  || ((value & 0xffff) == 0
	      && value == trunc_int_for_mode (value, SImode)));
}

/* Load VALUE into the DImode register DEST with the fewest instructions,
   provided that MAX instructions are enough.  Only count them if DEST is
   NULL_RTX.  Return the number of instructions, or MAX + 1.  */

int
mips_load_const_di (dest, value, max)
     rtx dest;
     HOST_WIDE_INT value;
     int max;
{
  HOST_WIDE_INT part;
  unsigned HOST_WIDE_INT fill;
  int count, shift, sub;

  if (max < 1)
    return max + 1;

  if (mips_const_di_simple_p (value))
    {
      if (dest)
	emit_insn (gen_rtx_SET (VOIDmode, dest, GEN_INT (value)));
      return 1;
    }

  if (max < 2)
    return max + 1;

  for (sub = 1; sub < max; sub++)
    {
      /* Load the upper bits and set the lower 16 bits.  */
      part = value & ~(HOST_WIDE_INT) 0xffff;
      if (part != value
	  && (sub > 1 || value == trunc_int_for_mode (value, SImode)))
	{
	  count = mips_load_const_di (NULL_RTX, part, sub);
	  if (count == sub)
	    {
	      if (dest)
		{
		  mips_load_const_di (dest, part, sub);
		  emit_insn (gen_iordi3 (dest, dest, GEN_INT (value & 0xffff)));
		}
	      return count + 1;
	    }
	}

      /* Shift out the trailing zeros.  */
      for (shift = 0; ((value >> shift) & 1) == 0; shift++)
	;
      if (shift)
	{
	  count = mips_load_const_di (NULL_RTX, value >> shift, sub);
	  if (count == sub)
	    {
	      if (dest)
		{
		  mips_load_const_di (dest, value >> shift, sub);
		  emit_insn (gen_ashldi3 (dest, dest, GEN_INT (shift)));
		}
	      return count + 1;
	    }
	}

      /* Shift in the leading zeros.  */
      for (shift = 0; (value << shift) > 0; shift++)
	;
      if (shift)
	for (fill = 0; ; fill = ((unsigned HOST_WIDE_INT) 1 << shift) - 1)
	  {
	    part = (value << shift) | fill;
	    count = mips_load_const_di (NULL_RTX, part, sub);
	    if (count == sub)
	      {
		if (dest)
		  {
		    mips_load_const_di (dest, part, sub);
		    emit_insn (gen_lshrdi3 (dest, dest, GEN_INT (shift)));
		  }
		return count + 1;
	      }
	    if (fill)
	      break;
	  }

      /* Load the complement.  */
      count = mips_load_const_di (NULL_RTX, ~value, sub);
      if (count == sub)
	{
	  if (dest)
	    {
	      mips_load_const_di (dest, ~value, sub);
	      emit_insn (gen_one_cmpldi2 (dest, dest));
	    }
	  return count + 1;
	}
    }

  return max + 1;
}

/* Return nonzero if X is an address which needs a temporary register when
   reloaded while generating PIC code.  */

int
pic_address_needs_scratch (x)
     rtx x;
{
  /* An address which is a symbolic plus a non SMALL_INT needs a temp reg.  */
  return (GET_CODE (x) == CONST && GET_CODE (XEXP (x, 0)) == PLUS
	  && GET_CODE (XEXP (XEXP (x, 0), 0)) == SYMBOL_REF
	  && GET_CODE (XEXP (XEXP (x, 0), 1)) == CONST_INT
	  && ! SMALL_INT (XEXP (XEXP (x, 0), 1)));
}

/* Return nonzero if the constant OP is loaded by a sequence of instructions
   instead of from memory.  */

int
mips_const_ok (op)
     rtx op;
{
  if (GET_CODE (op) == CONST_INT)
    return mips_load_const_di (NULL_RTX, INTVAL (op), 3) <= 3;

  if (GET_CODE (op) != CONST_DOUBLE)
    return 1;

  /* 128-bit integers.  */
  if (GET_MODE (op) == VOIDmode)
    return 0;

  if (! mips_const_double_ok (op, GET_MODE (op)))
    return 0;

  return (GET_MODE (op) != DFmode
	  || mips_load_const_di (NULL_RTX, CONST_DOUBLE_LOW (op), 3) <= 3);
}

/* Return truth value if a CONST_DOUBLE is ok to be a legitimate constant.  */

int
mips_const_double_ok (op, mode)
     rtx op;
     enum machine_mode mode;
{
  REAL_VALUE_TYPE d;

  if (GET_CODE (op) != CONST_DOUBLE)
    return 0;

  if (mode == VOIDmode)
    return 1;

  if (mode != SFmode && mode != DFmode)
    return 0;

  if (op == CONST0_RTX (mode))
    return 1;

  /* ??? li.s does not work right with SGI's Irix 6 assembler.  */

  REAL_VALUE_FROM_CONST_DOUBLE (d, op);

  if (REAL_VALUE_ISNAN (d))
    return FALSE;

  if (REAL_VALUE_NEGATIVE (d))
    d = REAL_VALUE_NEGATE (d);

  if (mode == DFmode)
    {
      if (REAL_VALUES_LESS (d, dfhigh)
	  && REAL_VALUES_LESS (dflow, d))
	return 1;
    }
  else
    {
      if (REAL_VALUES_LESS (d, sfhigh)
	  && REAL_VALUES_LESS (sflow, d))
	return 1;
    }

  return 0;
}

/* Return nonzero if OP matches the machine dependent constraint letter C.
   A pseudo that did not get a hard register stands for its stack slot.  */

int
mips_extra_constraint (op, c)
     rtx op;
     int c;
{
  if (c == 'T')
    return double_memory_operand (op, GET_MODE (op));

  if (c != 'S')
    return 0;

  if (reload_in_progress
      && GET_CODE (op) == REG
      && REGNO (op) >= FIRST_PSEUDO_REGISTER
      && reg_renumber[REGNO (op)] < 0
      && reg_equiv_memory_loc[REGNO (op)] != 0)
    op = reg_equiv_memory_loc[REGNO (op)];

  return simple_memory_operand (op, GET_MODE (op));
}

/* Return truth value if a memory operand fits in a single instruction
   (ie, register + small offset, or a symbol in small data).  */

int
simple_memory_operand (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  rtx addr, plus0, plus1;

  /* Eliminate non-memory operations */
  if (GET_CODE (op) != MEM)
    return 0;

  /* Decode the address now.  */
  addr = XEXP (op, 0);
  switch (GET_CODE (addr))
    {
    case REG:
    case LO_SUM:
      return 1;

    case CONST_INT:
      return SMALL_INT (addr);

    case PLUS:
      plus0 = XEXP (addr, 0);
      plus1 = XEXP (addr, 1);
      if (GET_CODE (plus0) == REG
	  && GET_CODE (plus1) == CONST_INT && SMALL_INT (plus1))
	return 1;

      else if (GET_CODE (plus1) == REG
	       && GET_CODE (plus0) == CONST_INT && SMALL_INT (plus0))
	return 1;

      else
	return 0;

    case SYMBOL_REF:
      return SYMBOL_REF_FLAG (addr);

    default:
      break;
    }

  return 0;
}

/* Return nonzero for a memory address that can be used to load or store
   a doubleword.  */

int
double_memory_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) != MEM
      || ! memory_operand (op, mode))
    {
      /* During reload, we accept a pseudo register if it has an
	 appropriate memory address.  If we don't do this, we will
	 wind up reloading into a register, and then reloading that
	 register from memory, when we could just reload directly from
	 memory.  */
      if (reload_in_progress
	  && GET_CODE (op) == REG
	  && REGNO (op) >= FIRST_PSEUDO_REGISTER
	  && reg_renumber[REGNO (op)] < 0
	  && reg_equiv_mem[REGNO (op)] != 0
	  && double_memory_operand (reg_equiv_mem[REGNO (op)], mode))
	return 1;

      /* All reloaded addresses are valid.  This is the same test
	 performed for 'm' in find_reloads.  */

      if (reload_in_progress
	  && (GET_CODE (op) == MEM
	      || (GET_CODE (op) == REG
		  && REGNO (op) >= FIRST_PSEUDO_REGISTER
		  && reg_renumber[REGNO (op)] < 0)))
	return 1;

      return 0;
    }

  /* We can use an instruction like sd.  */
  return 1;
}

/* Return nonzero if the code of this rtx pattern is EQ or NE.  */

int
equality_op (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode != GET_MODE (op))
    return 0;

  return GET_CODE (op) == EQ || GET_CODE (op) == NE;
}

/* Return nonzero if the code is a relational operations (EQ, LE, etc.) */

int
cmp_op (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode != GET_MODE (op))
    return 0;

  return GET_RTX_CLASS (GET_CODE (op)) == '<';
}

/* Return nonzero if the code is a relational operation suitable for a
   conditional trap instructuion (only EQ, NE, LT, LTU, GE, GEU).
   We need this in the insn that expands `trap_if' in order to prevent
   combine from erroneously altering the condition.  */

int
trap_cmp_op (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode != GET_MODE (op))
    return 0;

  switch (GET_CODE (op))
    {
    case EQ:
    case NE:
    case LT:
    case LTU:
    case GE:
    case GEU:
      return 1;

    default:
      return 0;
    }
}

/* Return nonzero if the operand is either the PC or a label_ref.  */

int
pc_or_label_operand (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  if (op == pc_rtx)
    return 1;

  if (GET_CODE (op) == LABEL_REF)
    return 1;

  return 0;
}

/* Test for a valid operand for a call instruction.
   Don't allow the arg pointer register or virtual regs
   since they may change into reg + const, which the patterns
   can't handle yet.  */

int
call_insn_operand (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  return (CONSTANT_ADDRESS_P (op)
	  || (GET_CODE (op) == REG && op != arg_pointer_rtx
	      && ! (REGNO (op) >= FIRST_PSEUDO_REGISTER
		    && REGNO (op) <= LAST_VIRTUAL_REGISTER)));
}

/* Return nonzero if the operand is a function a sibling call can jump to:
   its address is a symbol or, since the epilogue restores the call-saved
   registers first, in a call-used register.  */

int
sibcall_insn_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return (GET_CODE (op) == SYMBOL_REF && call_insn_operand (op, mode));
}

/* Return nonzero if OP is the accumulator of the FPU.  */

int
fp_acc_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return (GET_CODE (op) == REG && REGNO (op) == FPACC_REGNUM
	  && (mode == VOIDmode || GET_MODE (op) == mode));
}

/* Return nonzero if OP is an operation that can set the accumulator.  */

int
fp_acc_operator (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  enum rtx_code code = GET_CODE (op);
  return code == PLUS || code == MINUS || code == MULT;
}

/* Return nonzero if OPERAND is valid as a source operand for a move
   instruction.  */

int
move_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  /* Accept any general operand after reload has started; doing so
     avoids losing if reload does an in-place replacement of a register
     with a SYMBOL_REF or CONST.  */
  return (general_operand (op, mode)
	  && (! (mips_split_addresses && mips_check_split (op, mode))
	      || reload_in_progress || reload_completed));
}


/* Like register_operand, but when in 64 bit mode also accept a sign
   extend of a 32 bit register, since the value is known to be already
   sign extended.  */

int
se_register_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return register_operand (op, mode);
}

/* Accept a factor of a 64-bit product: a sign or zero extended 32-bit
   register, or a 64-bit register, of which the low 32 bits count as signed.
   Combine makes the latter from a sign extension, as a paradoxical SUBREG,
   where it knows that a register is extended already.  */

int
factor_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) == ZERO_EXTEND)
    return (GET_MODE (op) == mode
	    && GET_MODE (XEXP (op, 0)) == SImode
	    && register_operand (XEXP (op, 0), SImode));

  return se_register_operand (op, mode);
}

/* Likewise, but also accept such a SUBREG of memory, which reload loads.  Its
   address need not be a valid one: reload loads that too.  */

int
factor_or_mem_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (GET_CODE (op) == SUBREG
      && GET_MODE (op) == mode
      && GET_CODE (SUBREG_REG (op)) == MEM
      && GET_MODE (SUBREG_REG (op)) == SImode
      && ! reload_completed)
    return volatile_ok || ! MEM_VOLATILE_P (SUBREG_REG (op));

  return factor_operand (op, mode);
}

/* Return nonzero if the factors A and B are both signed or both unsigned.  */

int
mips_same_extension_p (a, b)
     rtx a, b;
{
  return (GET_CODE (a) == ZERO_EXTEND) == (GET_CODE (b) == ZERO_EXTEND);
}

/* Like reg_or_0_operand, but when in 64 bit mode also accept a sign
   extend of a 32 bit register, since the value is known to be already
   sign extended.  */

int
se_reg_or_0_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return reg_or_0_operand (op, mode);
}

/* Like uns_arith_operand, but when in 64 bit mode also accept a sign
   extend of a 32 bit register, since the value is known to be already
   sign extended.  */

int
se_uns_arith_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return uns_arith_operand (op, mode);
}

/* Like arith_operand, but when in 64 bit mode also accept a sign
   extend of a 32 bit register, since the value is known to be already
   sign extended.  */

int
se_arith_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return arith_operand (op, mode);
}

/* Like nonmemory_operand, but when in 64 bit mode also accept a sign
   extend of a 32 bit register, since the value is known to be already
   sign extended.  */

int
se_nonmemory_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return nonmemory_operand (op, mode);
}

/* Like nonimmediate_operand, but when in 64 bit mode also accept a
   sign extend of a 32 bit register, since the value is known to be
   already sign extended.  */

int
se_nonimmediate_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  if (mode == DImode
      && GET_CODE (op) == SIGN_EXTEND
      && GET_MODE (op) == DImode
      && GET_MODE (XEXP (op, 0)) == SImode
      && register_operand (XEXP (op, 0), SImode))
    return 1;

  return nonimmediate_operand (op, mode);
}

/* ??? We could also split a CONST_INT here if it is a large_int().
   However, it doesn't seem to be very useful to have %hi(constant).
   We would be better off by doing the masking ourselves and then putting
   the explicit high part of the constant in the RTL.  This will give better
   optimization.  Also, %hi(constant) needs assembler changes to work.
   There is already a define_split that does this.  */

int
mips_check_split (address, mode)
     rtx address;
     enum machine_mode mode;
{
  /* ??? This is the same check used in simple_memory_operand.
     We use it here because LO_SUM is not offsettable.  128-bit values are
     loaded and stored by one instruction.  */
  if (GET_MODE_SIZE (mode) > (unsigned) UNITS_PER_WORD
      && ! MODE_IN_ONE_GP_REG_P (mode))
    return 0;

  if ((GET_CODE (address) == SYMBOL_REF && ! SYMBOL_REF_FLAG (address))
      || (GET_CODE (address) == CONST
	  && GET_CODE (XEXP (XEXP (address, 0), 0)) == SYMBOL_REF
	  && ! SYMBOL_REF_FLAG (XEXP (XEXP (address, 0), 0)))
      || GET_CODE (address) == LABEL_REF)
    return 1;

  return 0;
}

/* This function is used to implement GO_IF_LEGITIMATE_ADDRESS.  It
   returns a nonzero value if XINSN is a legitimate address for a
   memory operand of the indicated MODE.  STRICT is non-zero if this
   function is called during reload.  */

int
mips_legitimate_address_p (mode, xinsn, strict)
     enum machine_mode mode;
     rtx xinsn;
     int strict;
{
  int ti_p = (GET_MODE_SIZE (mode) == 16
	      && GET_MODE_CLASS (mode) != MODE_COMPLEX_INT
	      && GET_MODE_CLASS (mode) != MODE_COMPLEX_FLOAT);

  /* Check for constant before stripping off SUBREG, so that we don't
     accept (subreg (const_int)) which will fail to reload.  */
  if ((GET_CODE (xinsn) == SYMBOL_REF
       || GET_CODE (xinsn) == LABEL_REF
       || (GET_CODE (xinsn) == CONST_INT && SMALL_INT (xinsn)))
      && ! ti_p
      && ! (mips_split_addresses && mips_check_split (xinsn, Pmode)))
    return 1;

  while (GET_CODE (xinsn) == SUBREG)
    xinsn = SUBREG_REG (xinsn);

  /* The offset from the argument pointer grows by the size of the frame,
     which can still grow by the registers to be saved.  */
  if (strict)
    {
      rtx base = xinsn;
      HOST_WIDE_INT offset = 0;

      if (GET_CODE (base) == PLUS && GET_CODE (XEXP (base, 1)) == CONST_INT)
	{
	  offset = INTVAL (XEXP (base, 1));
	  base = XEXP (base, 0);
	}

      if (base == arg_pointer_rtx)
	return (offset >= -0x8000
		&& offset + get_frame_size () + SAVED_REGS_SIZE_MAX < 0x8000);
    }

  if (GET_CODE (xinsn) == REG && mips_base_reg_p (xinsn, strict))
    return 1;

  if (GET_CODE (xinsn) == LO_SUM && mips_split_addresses)
    {
      register rtx xlow0 = XEXP (xinsn, 0);
      register rtx xlow1 = XEXP (xinsn, 1);

      while (GET_CODE (xlow0) == SUBREG)
	xlow0 = SUBREG_REG (xlow0);
      if (GET_CODE (xlow0) == REG
	  && mips_base_reg_p (xlow0, strict)
	  && mips_check_split (xlow1, mode))
	return 1;
    }

  if (GET_CODE (xinsn) == PLUS)
    {
      register rtx xplus0 = XEXP (xinsn, 0);
      register rtx xplus1 = XEXP (xinsn, 1);
      register enum rtx_code code0;
      register enum rtx_code code1;

      while (GET_CODE (xplus0) == SUBREG)
	xplus0 = SUBREG_REG (xplus0);
      code0 = GET_CODE (xplus0);

      while (GET_CODE (xplus1) == SUBREG)
	xplus1 = SUBREG_REG (xplus1);
      code1 = GET_CODE (xplus1);

      if (code0 == REG && mips_base_reg_p (xplus0, strict))
	{
	  if (code1 == CONST_INT && SMALL_INT (xplus1))
	    return 1;
	}
    }

  /* The address was not legitimate.  */
  return 0;
}

/* Nonzero if REG is valid as a base register.  STRICT is non-zero if
   pseudo registers have to have hard registers.  */

static int
mips_base_reg_p (reg, strict)
     rtx reg;
     int strict;
{
  return (strict
	  ? GP_REG_OR_PSEUDO_STRICT_P (REGNO (reg))
	  : GP_REG_OR_PSEUDO_NONSTRICT_P (REGNO (reg)));
}

/* Implement LEGITIMIZE_ADDRESS: return an equivalent of X that is valid as
   an address for MODE, or 0.

   For split addresses this is the high part in a register and the low part
   in a LO_SUM.  For (plus (reg) (large constant)) the constant is split
   into an anchor and a 15-bit offset, so that CSE can share the anchor.  */

rtx
mips_legitimize_address (x, mode)
     rtx x;
     enum machine_mode mode;
{
  int changed = 0;

  if (mips_split_addresses && mips_check_split (x, mode))
    {
      /* ??? Is this ever executed?  */
      return gen_rtx_LO_SUM (Pmode,
			     copy_to_mode_reg (Pmode,
					       gen_rtx (HIGH, Pmode, x)),
			     x);
    }

  if (flag_pic && pic_address_needs_scratch (x))
    {
      rtx ptr_reg = gen_reg_rtx (Pmode);

      emit_move_insn (ptr_reg, XEXP (XEXP (x, 0), 0));
      x = gen_rtx_PLUS (Pmode, ptr_reg, XEXP (XEXP (x, 0), 1));
      changed = 1;
    }

  if (GET_CODE (x) == PLUS)
    {
      register rtx xplus0 = XEXP (x, 0);
      register rtx xplus1 = XEXP (x, 1);

      if (GET_CODE (xplus0) != REG && GET_CODE (xplus1) == REG)
	{
	  xplus0 = XEXP (x, 1);
	  xplus1 = XEXP (x, 0);
	}

      /* Is this just (plus (reg) (const_int))?  */
      if (GET_CODE (xplus0) == REG && mips_base_reg_p (xplus0, 0)
	  && GET_CODE (xplus1) == CONST_INT && !SMALL_INT (xplus1))
	{
	  rtx int_reg = gen_reg_rtx (Pmode);
	  rtx ptr_reg = gen_reg_rtx (Pmode);

	  emit_move_insn (int_reg,
			  GEN_INT (INTVAL (xplus1) & ~ 0x7fff));

	  emit_insn (gen_rtx_SET (VOIDmode, ptr_reg,
				  gen_rtx_PLUS (Pmode, xplus0, int_reg)));

	  return plus_constant (ptr_reg, INTVAL (xplus1) & 0x7fff);
	}
    }

  return changed ? x : 0;
}

/* Mark the symbol of DECL with SYMBOL_REF_FLAG if it is in small data.

   If you need to make a change here, you probably should check
   mips_select_section to see if it needs a similar change.  */

void
mips_encode_section_info (decl, first)
     tree decl;
     int first ATTRIBUTE_UNUSED;
{
  if (TREE_CODE (decl) != VAR_DECL)
    return;

  /* A variable in one of the small data sections by name.  */
  if (DECL_SECTION_NAME (decl) != NULL_TREE)
    {
      const char *section = TREE_STRING_POINTER (DECL_SECTION_NAME (decl));

      if (strcmp (section, ".sdata") == 0 || strcmp (section, ".sbss") == 0)
	SYMBOL_REF_FLAG (XEXP (DECL_RTL (decl), 0)) = 1;
    }

  /* We can perform GP relative accesses to a small variable.  */
  else if (TARGET_GP_OPT && ! DECL_EXTERNAL (decl))
    {
      int size = int_size_in_bytes (TREE_TYPE (decl));

      if (size > 0 && size <= mips_section_threshold)
	SYMBOL_REF_FLAG (XEXP (DECL_RTL (decl), 0)) = 1;
    }
}

/* Determine whether a memory reference takes one (based off of the GP
   pointer), two (normal), or three (label + reg) instructions, and bump the
   appropriate counter for -mstats.  */

void
mips_count_memory_refs (op, num)
     rtx op;
     int num;
{
  int additional = 0;
  int n_words = 0;
  rtx addr, plus0, plus1;
  enum rtx_code code0, code1;
  int looping;

  /* Skip MEM if passed, otherwise handle movsi of address.  */
  addr = (GET_CODE (op) != MEM) ? op : XEXP (op, 0);

  /* Loop, going through the address RTL.  */
  do
    {
      looping = FALSE;
      switch (GET_CODE (addr))
	{
	case REG:
	case CONST_INT:
	case LO_SUM:
	  break;

	case PLUS:
	  plus0 = XEXP (addr, 0);
	  plus1 = XEXP (addr, 1);
	  code0 = GET_CODE (plus0);
	  code1 = GET_CODE (plus1);

	  if (code0 == REG)
	    {
	      additional++;
	      addr = plus1;
	      looping = 1;
	      continue;
	    }

	  if (code0 == CONST_INT)
	    {
	      addr = plus1;
	      looping = 1;
	      continue;
	    }

	  if (code1 == REG)
	    {
	      additional++;
	      addr = plus0;
	      looping = 1;
	      continue;
	    }

	  if (code1 == CONST_INT)
	    {
	      addr = plus0;
	      looping = 1;
	      continue;
	    }

	  if (code0 == SYMBOL_REF || code0 == LABEL_REF || code0 == CONST)
	    {
	      addr = plus0;
	      looping = 1;
	      continue;
	    }

	  if (code1 == SYMBOL_REF || code1 == LABEL_REF || code1 == CONST)
	    {
	      addr = plus1;
	      looping = 1;
	      continue;
	    }

	  break;

	case LABEL_REF:
	  n_words = 2;		/* always 2 words */
	  break;

	case CONST:
	  addr = XEXP (addr, 0);
	  looping = 1;
	  continue;

	case SYMBOL_REF:
	  n_words = SYMBOL_REF_FLAG (addr) ? 1 : 2;
	  break;

	default:
	  break;
	}
    }
  while (looping);

  if (n_words == 0)
    return;

  n_words += additional;
  if (n_words > 3)
    n_words = 3;

  num_refs[n_words-1] += num;
}

/* Return the appropriate instructions to move one operand to another.  */

const char *
mips_move_1word (operands, insn, unsignedp)
     rtx operands[];
     rtx insn;
     int unsignedp;
{
  const char *ret = 0;
  rtx op0 = operands[0];
  rtx op1 = operands[1];
  enum rtx_code code0 = GET_CODE (op0);
  enum rtx_code code1 = GET_CODE (op1);
  enum machine_mode mode = GET_MODE (op0);
  int subreg_offset0 = 0;
  int subreg_offset1 = 0;

  while (code0 == SUBREG)
    {
      subreg_offset0 += subreg_regno_offset (REGNO (SUBREG_REG (op0)),
					     GET_MODE (SUBREG_REG (op0)),
					     SUBREG_BYTE (op0),
					     GET_MODE (op0));
      op0 = SUBREG_REG (op0);
      code0 = GET_CODE (op0);
    }

  while (code1 == SUBREG)
    {
      subreg_offset1 += subreg_regno_offset (REGNO (SUBREG_REG (op1)),
					     GET_MODE (SUBREG_REG (op1)),
					     SUBREG_BYTE (op1),
					     GET_MODE (op1));
      op1 = SUBREG_REG (op1);
      code1 = GET_CODE (op1);
    }

  /* For our purposes, a condition code mode is the same as SImode.  */
  if (mode == CCmode)
    mode = SImode;

  if (code0 == REG)
    {
      int regno0 = REGNO (op0) + subreg_offset0;

      if (code1 == REG)
	{
	  int regno1 = REGNO (op1) + subreg_offset1;

	  /* Just in case, don't do anything for assigning a register
	     to itself, unless we are filling a delay slot.  */
	  if (regno0 == regno1 && set_nomacro == 0)
	    ret = "";

	  else if (regno0 == VUQ_REGNUM && GP_REG_P (regno1))
	    ret = "ctc2\t%1,$vi22\n\tvnop";

	  else if (regno0 == VUI_REGNUM && GP_REG_P (regno1))
	    ret = "ctc2\t%1,$vi21\n\tvnop";

	  else if (GP_REG_P (regno0) && regno1 == VUQ_REGNUM)
	    ret = "vwaitq\n\tcfc2\t%0,$vi22\n\tvnop";

	  else if (GP_REG_P (regno0) && regno1 == VUI_REGNUM)
	    ret = "cfc2\t%0,$vi21\n\tvnop";

	  else if (GP_REG_P (regno0))
	    {
	      if (GP_REG_P (regno1))
		ret = "move\t%0,%1";

	      else if (MD_REG_P (regno1))
		{
		  ret = "mf%1\t%0";
		}

	      else if (FP_REG_P (regno1))
		ret = "mfc1\t%0,%1";

	      else if (VU_REG_P (regno1))
		ret = "qmfc2\t%0,%1";

	      else if (regno1 == FPSW_REGNUM)
		ret = "cfc1\t%0,$31";

	    }

	  else if (FP_REG_P (regno0))
	    {
	      if (GP_REG_P (regno1))
	        ret = "mtc1\t%1,%0";

	      else if (FP_REG_P (regno1))
		ret = "mov.s\t%0,%1";
	    }

	  else if (VU_REG_P (regno0))
	    {
	      if (GP_REG_P (regno1))
		ret = "qmtc2\t%1,%0";
	    }

	  else if (MD_REG_P (regno0))
	    {
	      if (GP_REG_P (regno1))
		{
		  ret = "mt%0\t%1";
		}
	    }

	  else if (regno0 == FPSW_REGNUM)
	    {
	      if (GP_REG_P (regno1))
	        ret = "ctc1\t%0,$31";
	    }
	}

      else if (code1 == MEM)
	{

	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 1);

	  if (GP_REG_P (regno0))
	    {
	      /* For loads, use the mode of the memory item, instead of the
		 target, so zero/sign extend can use this code as well.  */
	      switch (GET_MODE (op1))
		{
		default:
		  break;
		case SFmode:
		  ret = "lw\t%0,%1";
		  break;
		case SImode:
		case CCmode:
		  ret = unsignedp
			 ? "lwu\t%0,%1"
			 : "lw\t%0,%1";
		  break;
		case HImode:
		  ret = (unsignedp) ? "lhu\t%0,%1" : "lh\t%0,%1";
		  break;
		case QImode:
		  ret = (unsignedp) ? "lbu\t%0,%1" : "lb\t%0,%1";
		  break;
		}
	    }

	  else if (FP_REG_P (regno0) && (mode == SImode || mode == SFmode))
	    ret = "l.s\t%0,%1";

	  if (ret != (char *)0 && MEM_VOLATILE_P (op1))
	    {
	      size_t i = strlen (ret);
	      if (i > sizeof (volatile_buffer) - sizeof ("%{%}"))
		abort ();

	      sprintf (volatile_buffer, "%%{%s%%}", ret);
	      ret = volatile_buffer;
	    }
	}

      else if (code1 == CONST_INT
	       || (code1 == CONST_DOUBLE
		   && GET_MODE (op1) == VOIDmode))
	{
	  if (code1 == CONST_DOUBLE)
	    {
	      /* This can happen when storing constants into long long
                 bitfields.  Just store the least significant word of
                 the value.  */
	      operands[1] = op1 = GEN_INT (CONST_DOUBLE_LOW (op1));
	    }

	  if (INTVAL (op1) == 0)
	    {
	      if (GP_REG_P (regno0))
		ret = "move\t%0,%z1";

	      else if (FP_REG_P (regno0))
		{
		  ret = "mtc1\t%z1,%0";
		}

	      else if (MD_REG_P (regno0))
		{
		  ret = "mt%0\t%.";
		}
	    }

	  else if (GP_REG_P (regno0))
	    {
	      /* Don't use X format, because that will give out of
		 range numbers for 64 bit host and 32 bit target.  */
	      ret = "li\t%0,%1\t\t\t# %X1";
	    }
	}

      else if (code1 == CONST_DOUBLE && mode == SFmode)
	{
	  if (op1 == CONST0_RTX (SFmode))
	    {
	      if (GP_REG_P (regno0))
		ret = "move\t%0,%.";

	      else if (regno0 == VUQ_REGNUM)
		ret = "ctc2\t%.,$vi22\n\tvnop";

	      else if (regno0 == VUI_REGNUM)
		ret = "ctc2\t%.,$vi21\n\tvnop";

	      else if (VU_REG_P (regno0))
		ret = "qmtc2\t%.,%0";

	      else if (FP_REG_P (regno0))
		{
		  ret = "mtc1\t%.,%0";
		}
	    }

	  else
	    ret = "li.s\t%0,%1";
	}

      else if (code1 == LABEL_REF)
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 1);

	  ret = "la\t%0,%a1";
	}

      else if (code1 == SYMBOL_REF || code1 == CONST)
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 1);

	  ret = "la\t%0,%a1";
	}

      else if (code1 == PLUS)
	{
	  rtx add_op0 = XEXP (op1, 0);
	  rtx add_op1 = XEXP (op1, 1);

	  if (GET_CODE (XEXP (op1, 1)) == REG
	      && GET_CODE (XEXP (op1, 0)) == CONST_INT)
	    add_op0 = XEXP (op1, 1), add_op1 = XEXP (op1, 0);

	  operands[2] = add_op0;
	  operands[3] = add_op1;
	  ret = "add%:\t%0,%2,%3";
	}

      else if (code1 == HIGH)
	{
	  operands[1] = XEXP (op1, 0);
	  ret = "lui\t%0,%%hi(%1)";
	}
    }

  else if (code0 == MEM)
    {
      if (TARGET_STATS)
	mips_count_memory_refs (op0, 1);

      if (code1 == REG)
	{
	  int regno1 = REGNO (op1) + subreg_offset1;

	  if (GP_REG_P (regno1))
	    {
	      switch (mode)
		{
		case SFmode: ret = "sw\t%1,%0"; break;
		case SImode: ret = "sw\t%1,%0"; break;
		case HImode: ret = "sh\t%1,%0"; break;
		case QImode: ret = "sb\t%1,%0"; break;
		default: break;
		}
	    }

	  else if (FP_REG_P (regno1) && (mode == SImode || mode == SFmode))
	    ret = "s.s\t%1,%0";
	}

      else if (code1 == CONST_INT && INTVAL (op1) == 0)
	{
	  switch (mode)
	    {
	    case SFmode: ret = "sw\t%z1,%0"; break;
	    case SImode: ret = "sw\t%z1,%0"; break;
	    case HImode: ret = "sh\t%z1,%0"; break;
	    case QImode: ret = "sb\t%z1,%0"; break;
	    default: break;
	    }
	}

      else if (code1 == CONST_DOUBLE && op1 == CONST0_RTX (mode))
	{
	  switch (mode)
	    {
	    case SFmode: ret = "sw\t%.,%0"; break;
	    case SImode: ret = "sw\t%.,%0"; break;
	    case HImode: ret = "sh\t%.,%0"; break;
	    case QImode: ret = "sb\t%.,%0"; break;
	    default: break;
	    }
	}

      if (ret != 0 && MEM_VOLATILE_P (op0))
	{
	  size_t i = strlen (ret);

	  if (i > sizeof (volatile_buffer) - sizeof ("%{%}"))
	    abort ();

	  sprintf (volatile_buffer, "%%{%s%%}", ret);
	  ret = volatile_buffer;
	}
    }

  if (ret == 0)
    {
      abort_with_insn (insn, "bad move");
      return 0;
    }

  return ret;
}

/* Return the appropriate instructions to move 2 words */

const char *
mips_move_2words (operands, insn)
     rtx operands[];
     rtx insn;
{
  const char *ret = 0;
  rtx op0 = operands[0];
  rtx op1 = operands[1];
  enum rtx_code code0 = GET_CODE (operands[0]);
  enum rtx_code code1 = GET_CODE (operands[1]);
  int subreg_offset0 = 0;
  int subreg_offset1 = 0;

  while (code0 == SUBREG)
    {
      subreg_offset0 += subreg_regno_offset (REGNO (SUBREG_REG (op0)),
					     GET_MODE (SUBREG_REG (op0)),
					     SUBREG_BYTE (op0),
					     GET_MODE (op0));
      op0 = SUBREG_REG (op0);
      code0 = GET_CODE (op0);
    }

  if (code1 == SIGN_EXTEND)
    {
      op1 = XEXP (op1, 0);
      code1 = GET_CODE (op1);
    }

  while (code1 == SUBREG)
    {
      subreg_offset1 += subreg_regno_offset (REGNO (SUBREG_REG (op1)),
					     GET_MODE (SUBREG_REG (op1)),
					     SUBREG_BYTE (op1),
					     GET_MODE (op1));
      op1 = SUBREG_REG (op1);
      code1 = GET_CODE (op1);
    }

  /* Sanity check.  */
  if (GET_CODE (operands[1]) == SIGN_EXTEND
      && code1 != REG
      && code1 != CONST_INT
      /* The following three can happen as the result of a questionable
	 cast.  */
      && code1 != LABEL_REF
      && code1 != SYMBOL_REF
      && code1 != CONST)
    abort ();

  if (code0 == REG)
    {
      int regno0 = REGNO (op0) + subreg_offset0;

      if (code1 == REG)
	{
	  int regno1 = REGNO (op1) + subreg_offset1;

	  /* Just in case, don't do anything for assigning a register
	     to itself, unless we are filling a delay slot.  */
	  if (regno0 == regno1 && set_nomacro == 0)
	    ret = "";

	  /* HI and LO (or HI1 and LO1) hold a doubleword in two halves.  */
	  else if (MD_REG_P (regno0))
	    {
	      if (GP_REG_P (regno1))
		ret = (regno0 == HI1_REGNUM
		       ? "%[dsra32 $at,%1,0\n\tmtlo1 %1\n\tmthi1 $at%]"
		       : "%[dsra32 $at,%1,0\n\tmtlo %1\n\tmthi $at%]");
	    }

	  else if (MD_REG_P (regno1))
	    {
	      if (GP_REG_P (regno0))
		ret = (regno1 == HI1_REGNUM
		       ? "%[pmfhl.lw\t$at\n\tpcpyud\t$at,$at,$0\n\tmove\t%0,$at%]"
		       : "%[pmfhl.lw\t$at\n\tmove\t%0,$at%]");
	    }

	  else ret = "move\t%0,%1";
	}

      else if (op1 == CONST0_RTX (GET_MODE (op0)) || op1 == const0_rtx)
	ret = "move\t%0,%.";

      else if (code1 == CONST_DOUBLE)
	ret = (GET_MODE (op1) == DFmode ? "li.d\t%0,%1" : "dli\t%0,%1");

      else if (code1 == CONST_INT && GET_MODE (op0) == DImode
	       && GP_REG_P (regno0))
	{
	  if (GET_CODE (operands[1]) == SIGN_EXTEND)
	    ret = "li\t%0,%1\t\t# %X1";
	  else
	    /* We must use 'X', because otherwise LONG_MIN will print as
	       a number that the assembler won't accept.  */
	    ret = "dli\t%0,%X1\t\t# %1";
	}

      else if (code1 == MEM)
	{

	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 2);

	  ret = "ld\t%0,%1";

	  if (ret != 0 && MEM_VOLATILE_P (op1))
	    {
	      size_t i = strlen (ret);

	      if (i > sizeof (volatile_buffer) - sizeof ("%{%}"))
		abort ();

	      sprintf (volatile_buffer, "%%{%s%%}", ret);
	      ret = volatile_buffer;
	    }
	}

      else if (code1 == LABEL_REF)
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 2);

	  if (GET_CODE (operands[1]) == SIGN_EXTEND)
	    /* We deliberately remove the 'a' from '%1', so that we don't
	       have to add SIGN_EXTEND support to print_operand_address.
	       print_operand will just call print_operand_address in this
	       case, so there is no problem.  */
	    ret = "la\t%0,%1";
	  else
	    ret = "dla\t%0,%a1";
	}
      else if (code1 == SYMBOL_REF || code1 == CONST)
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (op1, 2);

	  if (GET_CODE (operands[1]) == SIGN_EXTEND)
	    /* We deliberately remove the 'a' from '%1', so that we don't
	       have to add SIGN_EXTEND support to print_operand_address.
	       print_operand will just call print_operand_address in this
	       case, so there is no problem.  */
	    ret = "la\t%0,%1";
	  else
	    ret = "dla\t%0,%a1";
	}
    }

  else if (code0 == MEM)
    {
      if (code1 == REG)
	{
	  int regno1 = REGNO (op1) + subreg_offset1;

	  if (GP_REG_P (regno1))
	    ret = "sd\t%1,%0";
	}

      else if ((code1 == CONST_INT && INTVAL (op1) == 0)
		|| (code1 == CONST_DOUBLE
		    && op1 == CONST0_RTX (GET_MODE (op1))))
	{
	  ret = "sd\t%.,%0";
	}

      if (TARGET_STATS)
	mips_count_memory_refs (op0, 2);

      if (ret != 0 && MEM_VOLATILE_P (op0))
	{
	  size_t i = strlen (ret);

	  if (i > sizeof (volatile_buffer) - sizeof ("%{%}"))
	    abort ();

	  sprintf (volatile_buffer, "%%{%s%%}", ret);
	  ret = volatile_buffer;
	}
    }

  if (ret == 0)
    {
      abort_with_insn (insn, "bad move");
      return 0;
    }

  return ret;
}

/* Write assembler code to move a 16-byte value.  */

const char *
mips_move_4words (operands, insn)
     rtx operands[];
     rtx insn;
{
  rtx op0 = operands[0], op1 = operands[1];

  if (register_operand (op0, VOIDmode))
    {
      int regno0 = true_regnum (op0);

      if (GP_REG_P (regno0))
	{
	  if (GET_CODE (op1) == MEM)
	    return "lq %0,%1";
	  if (op1 == CONST0_RTX (GET_MODE (op0)))
	    return "por %0,$0,$0";
	  if (register_operand (op1, VOIDmode)
	      && GP_REG_P (true_regnum (op1)))
	    return "por %0,$0,%1";
	  if (register_operand (op1, VOIDmode)
	      && VU_REG_P (true_regnum (op1)))
	    return "qmfc2 %0,%1";
	  if (GET_CODE (op1) == CONST_INT
	      && ! CONST_OK_FOR_LETTER_P (INTVAL (op1), 'N'))
	    {
	      if (SMALL_INT_UNSIGNED (op1))
		return "por\t%0,$0,$0\n\tli\t%0,%1 \t\t\t# ori";
	      if ((INTVAL (op1) & 0xffff) == 0
		  && trunc_int_for_mode (INTVAL (op1), SImode) == INTVAL (op1))
		return "por\t%0,$0,$0\n\tli\t%0,%1 \t\t\t# lui";
	      return "por\t%0,$0,$0\n\tdli\t%0,%1 \t\t\t# general li macro";
	    }
	  if (GET_CODE (op1) == CONST_INT)
	    return (GET_MODE (op0) == TImode
		    ? "dli\t%0,%1\n\tdsra32\t%0,%0,31\n\tpcpyld\t%0,%0,$0\n\tdli\t%0,%1"
		    : "dli\t%0,%1\n\tpcpyld\t%0,%0,$0\n\tdli\t%0,%1");
	  if (GET_CODE (op1) == CONST_DOUBLE)
	    {
	      rtx xoperands[3];

	      xoperands[0] = op0;
	      xoperands[1] = GEN_INT (CONST_DOUBLE_HIGH (op1));
	      xoperands[2] = GEN_INT (CONST_DOUBLE_LOW (op1));
	      output_asm_insn ((GET_MODE (op0) == TImode
				? "dli\t%0,%X1\n\tdsra32\t%0,%0,31\n\tpcpyld\t%0,%0,$0\n\tdli\t%0,%X2"
				: "dli\t%0,%X1\n\tpcpyld\t%0,%0,$0\n\tdli\t%0,%X2"),
			       xoperands);
	      return "";
	    }
	}

      else if (VU_REG_P (regno0))
	{
	  int regno1 = (register_operand (op1, VOIDmode)
			? true_regnum (op1) : -1);

	  if (GET_CODE (op1) == MEM)
	    return "lqc2 %0,%1";
	  if (op1 == const0_rtx || op1 == CONST0_RTX (GET_MODE (op0)))
	    return "qmtc2 $0,%0";
	  if (GP_REG_P (regno1))
	    return "qmtc2 %1,%0";
	  if (VU_REG_P (regno1))
	    return "vmove %0,%1";
	  if (regno1 == VUACC_REGNUM)
	    return "vmaddx %0,vf0,vf0x";
	}

      else if (regno0 == VUACC_REGNUM)
	return "vaddax %0,%1,vf0x";

      /* The first field of a vector as a float, for asm statements.  */
      else if (FP_REG_P (regno0))
	return "mtc1 %1,%0";
    }

  else if (GET_CODE (op0) == MEM)
    {
      if (register_operand (op1, VOIDmode) && GP_REG_P (true_regnum (op1)))
	return "sq %1,%0";
      if (register_operand (op1, VOIDmode) && VU_REG_P (true_regnum (op1)))
	return "sqc2 %1,%0";
      if (op1 == CONST0_RTX (GET_MODE (op0)))
	return "sq $0,%0";
    }

  abort_with_insn (insn, "bad move");
  return 0;
}

/* Provide the costs of an addressing mode that contains ADDR.
   If ADDR is not a valid address, its cost is irrelevant.  */

int
mips_address_cost (addr)
     rtx addr;
{
  switch (GET_CODE (addr))
    {
    case LO_SUM:
      return 1;

    case LABEL_REF:
      return 2;

    case CONST:
      {
	rtx offset = const0_rtx;
	addr = eliminate_constant_term (XEXP (addr, 0), &offset);
	if (GET_CODE (addr) == LABEL_REF)
	  return 2;

	if (GET_CODE (addr) != SYMBOL_REF)
	  return 4;

	if (! SMALL_INT (offset))
	  return 2;
      }

      /* ... fall through ...  */

    case SYMBOL_REF:
      return SYMBOL_REF_FLAG (addr) ? 1 : 2;

    case PLUS:
      {
	register rtx plus0 = XEXP (addr, 0);
	register rtx plus1 = XEXP (addr, 1);

	if (GET_CODE (plus0) != REG && GET_CODE (plus1) == REG)
	  plus0 = XEXP (addr, 1), plus1 = XEXP (addr, 0);

	if (GET_CODE (plus0) != REG)
	  break;

	switch (GET_CODE (plus1))
	  {
	  case CONST_INT:
	    return SMALL_INT (plus1) ? 1 : 2;

	  case CONST:
	  case SYMBOL_REF:
	  case LABEL_REF:
	  case HIGH:
	  case LO_SUM:
	    return mips_address_cost (plus1) + 1;

	  default:
	    break;
	  }
      }

    default:
      break;
    }

  return 4;
}

/* The cost of moving a value from a register of class FROM to one of class
   TO.  */

int
mips_register_move_cost (mode, from, to)
     enum machine_mode mode;
     enum reg_class from, to;
{
  /* One of the registers must be read or written through $at if HI and
     LO hold a value wider than a word.  */
  if (from == GR_REGS)
    {
      if (to == GR_REGS)
	return 2;
      if (to == FP_REGS)
	return 4;
      if (to == VU0_REGS)
	return 5;
      if (MD_CLASS_P (to))
	return GET_MODE_SIZE (mode) > UNITS_PER_WORD / 2 ? 12 : 2;
    }
  else if (to == GR_REGS)
    {
      if (MD_CLASS_P (from))
	return GET_MODE_SIZE (mode) > UNITS_PER_WORD / 2 ? 12 : 2;
      if (from == FP_STATUS_REG || from == VU0_R_REG
	  || reg_class_subset_p (GR_REGS, from)
	  || reg_class_subset_p (FP_REGS, from)
	  || reg_class_subset_p (VU0_REGS, from))
	return 4;
    }
  else if (from == FP_REGS)
    {
      if (to == FP_REGS)
	return 2;
      if (to == FP_ACC_REG)
	return 5;
      if (to == FP_STATUS_REG)
	return 8;
    }
  else if (from == FP_ACC_REG && to == FP_REGS)
    return 5;
  /* Not 2, for which reload would take it for granted that SFmode moves
     directly.  */
  else if ((from == VU0_REGS && (to == VU0_REGS || to == VU0_ACC_REG))
	   || (from == VU0_ACC_REG && to == VU0_REGS))
    return 3;
  return 16;
}

/* Make normal rtx_code into something we can index from an array */

static enum internal_test
map_test_to_internal_test (test_code)
     enum rtx_code test_code;
{
  enum internal_test test = ITEST_MAX;

  switch (test_code)
    {
    case EQ:  test = ITEST_EQ;  break;
    case NE:  test = ITEST_NE;  break;
    case GT:  test = ITEST_GT;  break;
    case GE:  test = ITEST_GE;  break;
    case LT:  test = ITEST_LT;  break;
    case LE:  test = ITEST_LE;  break;
    case GTU: test = ITEST_GTU; break;
    case GEU: test = ITEST_GEU; break;
    case LTU: test = ITEST_LTU; break;
    case LEU: test = ITEST_LEU; break;
    default:			break;
    }

  return test;
}

/* Generate the code to compare two integer values.  The return value is:
   (reg:SI xx)		The pseudo register the comparison is in
   0		       	No register, generate a simple branch.

   ??? This is called with result nonzero by the Scond patterns in
   mips.md.  These patterns are called with a target in the mode of
   the Scond instruction pattern.  Since this must be a constant, we
   must use SImode.  This means that if RESULT is non-zero, it will
   always be an SImode register, even if TARGET_64BIT is true.  We
   cope with this by calling convert_move rather than emit_move_insn.
   This will sometimes lead to an unnecessary extension of the result;
   for example:

   long long
   foo (long long i)
   {
     return i < 5;
   }

   */

rtx
gen_int_relational (test_code, result, cmp0, cmp1, p_invert)
     enum rtx_code test_code;	/* relational test (EQ, etc) */
     rtx result;		/* result to store comp. or 0 if branch */
     rtx cmp0;			/* first operand to compare */
     rtx cmp1;			/* second operand to compare */
     int *p_invert;		/* NULL or ptr to hold whether branch needs */
				/* to reverse its test */
{
  struct cmp_info
  {
    enum rtx_code test_code;	/* code to use in instruction (LT vs. LTU) */
    int const_low;		/* low bound of constant we can accept */
    int const_high;		/* high bound of constant we can accept */
    int const_add;		/* constant to add (convert LE -> LT) */
    int reverse_regs;		/* reverse registers in test */
    int invert_const;		/* != 0 if invert value if cmp1 is constant */
    int invert_reg;		/* != 0 if invert value if cmp1 is register */
    int unsignedp;		/* != 0 for unsigned comparisons.  */
  };

  static const struct cmp_info info[ (int)ITEST_MAX ] = {

    { XOR,	 0,  65535,  0,	 0,  0,	 0, 0 },	/* EQ  */
    { XOR,	 0,  65535,  0,	 0,  1,	 1, 0 },	/* NE  */
    { LT,   -32769,  32766,  1,	 1,  1,	 0, 0 },	/* GT  */
    { LT,   -32768,  32767,  0,	 0,  1,	 1, 0 },	/* GE  */
    { LT,   -32768,  32767,  0,	 0,  0,	 0, 0 },	/* LT  */
    { LT,   -32769,  32766,  1,	 1,  0,	 1, 0 },	/* LE  */
    { LTU,  -32769,  32766,  1,	 1,  1,	 0, 1 },	/* GTU */
    { LTU,  -32768,  32767,  0,	 0,  1,	 1, 1 },	/* GEU */
    { LTU,  -32768,  32767,  0,	 0,  0,	 0, 1 },	/* LTU */
    { LTU,  -32769,  32766,  1,	 1,  0,	 1, 1 },	/* LEU */
  };

  enum internal_test test;
  enum machine_mode mode;
  const struct cmp_info *p_info;
  int branch_p;
  int eqne_p;
  int invert;
  rtx reg;
  rtx reg2;

  test = map_test_to_internal_test (test_code);
  if (test == ITEST_MAX)
    abort ();

  p_info = &info[(int) test];
  eqne_p = (p_info->test_code == XOR);

  mode = GET_MODE (cmp0);
  if (mode == VOIDmode)
    mode = GET_MODE (cmp1);

  /* Eliminate simple branches */
  branch_p = (result == 0);
  if (branch_p)
    {
      if (GET_CODE (cmp0) == REG || GET_CODE (cmp0) == SUBREG)
	{
	  /* Comparisons against zero are simple branches */
	  if (GET_CODE (cmp1) == CONST_INT && INTVAL (cmp1) == 0)
	    return 0;

	  /* Test for beq/bne.  */
	  if (eqne_p)
	    return 0;
	}

      /* allocate a pseudo to calculate the value in.  */
      result = gen_reg_rtx (mode);
    }

  /* Make sure we can handle any constants given to us.  */
  if (GET_CODE (cmp0) == CONST_INT)
    cmp0 = force_reg (mode, cmp0);

  if (GET_CODE (cmp1) == CONST_INT)
    {
      HOST_WIDE_INT value = INTVAL (cmp1);

      if (value < p_info->const_low
	  || value > p_info->const_high
	  /* ??? Why?  And why wasn't the similar code below modified too?  */
	  || (HOST_BITS_PER_WIDE_INT < 64
	      && p_info->const_add != 0
	      && ((p_info->unsignedp
		   ? ((unsigned HOST_WIDE_INT) (value + p_info->const_add)
		      > (unsigned HOST_WIDE_INT) INTVAL (cmp1))
		   : (value + p_info->const_add) > INTVAL (cmp1))
		  != (p_info->const_add > 0))))
	cmp1 = force_reg (mode, cmp1);
    }

  /* See if we need to invert the result.  */
  invert = (GET_CODE (cmp1) == CONST_INT
	    ? p_info->invert_const : p_info->invert_reg);

  if (p_invert != (int *)0)
    {
      *p_invert = invert;
      invert = 0;
    }

  /* Comparison to constants, may involve adding 1 to change a LT into LE.
     Comparison between two registers, may involve switching operands.  */
  if (GET_CODE (cmp1) == CONST_INT)
    {
      if (p_info->const_add != 0)
	{
	  HOST_WIDE_INT new = INTVAL (cmp1) + p_info->const_add;

	  /* If modification of cmp1 caused overflow,
	     we would get the wrong answer if we follow the usual path;
	     thus, x > 0xffffffffU would turn into x > 0U.  */
	  if ((p_info->unsignedp
	       ? (unsigned HOST_WIDE_INT) new >
	       (unsigned HOST_WIDE_INT) INTVAL (cmp1)
	       : new > INTVAL (cmp1))
	      != (p_info->const_add > 0))
	    {
	      /* This test is always true, but if INVERT is true then
		 the result of the test needs to be inverted so 0 should
		 be returned instead.  */
	      emit_move_insn (result, invert ? const0_rtx : const_true_rtx);
	      return result;
	    }
	  else
	    cmp1 = GEN_INT (new);
	}
    }

  else if (p_info->reverse_regs)
    {
      rtx temp = cmp0;
      cmp0 = cmp1;
      cmp1 = temp;
    }

  if (test == ITEST_NE && GET_CODE (cmp1) == CONST_INT && INTVAL (cmp1) == 0)
    reg = cmp0;
  else
    {
      reg = (invert || eqne_p) ? gen_reg_rtx (mode) : result;
      convert_move (reg, gen_rtx (p_info->test_code, mode, cmp0, cmp1), 0);
    }

  if (test == ITEST_NE)
    {
      convert_move (result, gen_rtx (GTU, mode, reg, const0_rtx), 0);
      if (p_invert != NULL)
	*p_invert = 0;
      invert = 0;
    }

  else if (test == ITEST_EQ)
    {
      reg2 = invert ? gen_reg_rtx (mode) : result;
      convert_move (reg2, gen_rtx_LTU (mode, reg, const1_rtx), 0);
      reg = reg2;
    }

  if (invert)
    {
      rtx one;

      one = const1_rtx;
      convert_move (result, gen_rtx (XOR, mode, reg, one), 0);
    }

  return result;
}

/* Emit the common code for doing conditional branches.
   operand[0] is the label to jump to.
   The comparison operands are saved away by cmp{si,di,sf,df}.  */

void
gen_conditional_branch (operands, test_code)
     rtx operands[];
     enum rtx_code test_code;
{
  enum cmp_type type = branch_type;
  rtx cmp0 = branch_cmp[0];
  rtx cmp1 = branch_cmp[1];
  enum machine_mode mode;
  rtx reg;
  int invert;
  rtx label1, label2;

  switch (type)
    {
    case CMP_SI:
    case CMP_DI:
      mode = type == CMP_SI ? SImode : DImode;
      invert = 0;
      reg = gen_int_relational (test_code, NULL_RTX, cmp0, cmp1, &invert);

      if (reg)
	{
	  cmp0 = reg;
	  cmp1 = const0_rtx;
	  test_code = NE;
	}
      else if (GET_CODE (cmp1) == CONST_INT && INTVAL (cmp1) != 0)
	/* We don't want to build a comparison against a non-zero
	   constant.  */
	cmp1 = force_reg (mode, cmp1);

      break;

    case CMP_SF:
    case CMP_DF:
      reg = gen_rtx_REG (CCmode, FPSW_REGNUM);

      /* For cmp0 != cmp1, build cmp0 == cmp1, and test for result ==
         0 in the instruction built below.  The MIPS FPU handles
         inequality testing by testing for equality and looking for a
         false result.  */
      emit_insn (gen_rtx_SET (VOIDmode, reg,
			      gen_rtx (test_code == NE ? EQ : test_code,
				       CCmode, cmp0, cmp1)));

      test_code = test_code == NE ? EQ : NE;
      mode = CCmode;
      cmp0 = reg;
      cmp1 = const0_rtx;
      invert = 0;
      break;

    default:
      abort_with_insn (gen_rtx (test_code, VOIDmode, cmp0, cmp1), "bad test");
    }

  /* Generate the branch.  */

  label1 = gen_rtx_LABEL_REF (VOIDmode, operands[0]);
  label2 = pc_rtx;

  if (invert)
    {
      label2 = label1;
      label1 = pc_rtx;
    }

  emit_jump_insn (gen_rtx_SET (VOIDmode, pc_rtx,
			       gen_rtx_IF_THEN_ELSE (VOIDmode,
						     gen_rtx (test_code, mode,
							      cmp0, cmp1),
						     label1, label2)));
}

/* Emit the common code for conditional moves.  OPERANDS is the array
   of operands passed to the conditional move defined_expand.  */

void
gen_conditional_move (operands)
     rtx *operands;
{
  rtx op0 = branch_cmp[0];
  rtx op1 = branch_cmp[1];
  enum machine_mode mode = GET_MODE (branch_cmp[0]);
  enum rtx_code cmp_code = GET_CODE (operands[1]);
  enum rtx_code move_code = NE;
  enum machine_mode op_mode = GET_MODE (operands[0]);
  enum machine_mode cmp_mode;
  rtx cmp_reg;

  if (GET_MODE_CLASS (mode) != MODE_FLOAT)
    {
      switch (cmp_code)
	{
	case EQ:
	  cmp_code = XOR;
	  move_code = EQ;
	  break;
	case NE:
	  cmp_code = XOR;
	  break;
	case LT:
	  break;
	case GE:
	  cmp_code = LT;
	  move_code = EQ;
	  break;
	case GT:
	  cmp_code = LT;
	  op0 = force_reg (mode, branch_cmp[1]);
	  op1 = branch_cmp[0];
	  break;
	case LE:
	  cmp_code = LT;
	  op0 = force_reg (mode, branch_cmp[1]);
	  op1 = branch_cmp[0];
	  move_code = EQ;
	  break;
	case LTU:
	  break;
	case GEU:
	  cmp_code = LTU;
	  move_code = EQ;
	  break;
	case GTU:
	  cmp_code = LTU;
	  op0 = force_reg (mode, branch_cmp[1]);
	  op1 = branch_cmp[0];
	  break;
	case LEU:
	  cmp_code = LTU;
	  op0 = force_reg (mode, branch_cmp[1]);
	  op1 = branch_cmp[0];
	  move_code = EQ;
	  break;
	default:
	  abort ();
	}
    }
  else if (cmp_code == NE)
    cmp_code = EQ, move_code = EQ;

  if (mode == SImode || mode == DImode)
    cmp_mode = mode;
  else if (mode == SFmode || mode == DFmode)
    cmp_mode = CCmode;
  else
    abort ();

  cmp_reg = gen_reg_rtx (cmp_mode);
  emit_insn (gen_rtx_SET (cmp_mode, cmp_reg,
			  gen_rtx (cmp_code, cmp_mode, op0, op1)));

  emit_insn (gen_rtx_SET (op_mode, operands[0],
			  gen_rtx_IF_THEN_ELSE (op_mode,
						gen_rtx (move_code, VOIDmode,
							 cmp_reg,
							 CONST0_RTX (SImode)),
						operands[2], operands[3])));
}

/* Emit the common code for conditional moves.  OPERANDS is the array
   of operands passed to the conditional move defined_expand.  */

void
mips_gen_conditional_trap (operands)
     rtx operands[];
{
  rtx op0, op1;
  enum rtx_code cmp_code = GET_CODE (operands[0]);
  enum machine_mode mode = GET_MODE (branch_cmp[0]);

  /* The number of registers and of bytes one block move insn uses.  */

#define MAX_MOVE_REGS 4
#define MAX_MOVE_BYTES (MAX_MOVE_REGS * UNITS_PER_WORD)

/* MIPS conditional trap machine instructions don't have GT or LE
     flavors, so we must invert the comparison and convert to LT and
     GE, respectively.  */
  switch (cmp_code)
    {
    case GT: cmp_code = LT; break;
    case LE: cmp_code = GE; break;
    case GTU: cmp_code = LTU; break;
    case LEU: cmp_code = GEU; break;
    default: break;
    }
  if (cmp_code == GET_CODE (operands[0]))
    {
      op0 = force_reg (mode, branch_cmp[0]);
      op1 = branch_cmp[1];
    }
  else
    {
      op0 = force_reg (mode, branch_cmp[1]);
      op1 = branch_cmp[0];
    }
  if (GET_CODE (op1) == CONST_INT && ! SMALL_INT (op1))
    op1 = force_reg (mode, op1);

  emit_insn (gen_rtx_TRAP_IF (VOIDmode,
			      gen_rtx (cmp_code, GET_MODE (operands[0]), op0, op1),
			      operands[1]));
}

static void
block_move_loop (dest_reg, src_reg, bytes, align, orig_dest, orig_src)
     rtx dest_reg;		/* register holding destination address */
     rtx src_reg;		/* register holding source address */
     unsigned int bytes;	/* # bytes to move */
     int align;			/* alignment */
     rtx orig_dest;		/* original dest */
     rtx orig_src;		/* original source for making a reg note */
{
  rtx dest_mem = replace_equiv_address (orig_dest, dest_reg);
  rtx src_mem = replace_equiv_address (orig_src, src_reg);
  rtx align_rtx = GEN_INT (align);
  rtx label;
  rtx final_src;
  rtx bytes_rtx;
  int leftover;
  int chunk = MAX_MOVE_REGS * MAX (align, MIN_UNITS_PER_WORD);

  /* Do not make a loop for a single iteration.  */
  if (bytes < (unsigned) 2 * chunk)
    {
      emit_insn (gen_movstrsi_internal (dest_mem, src_mem, GEN_INT (bytes),
					align_rtx));
      return;
    }

  leftover = bytes % chunk;
  bytes -= leftover;

  label = gen_label_rtx ();
  final_src = gen_reg_rtx (Pmode);
  bytes_rtx = GEN_INT (bytes);

  if (bytes > 0x7fff)
    {
      emit_insn (gen_movsi (final_src, bytes_rtx));
      emit_insn (gen_addsi3 (final_src, final_src, src_reg));
    }
  else
    {
      emit_insn (gen_addsi3 (final_src, src_reg, bytes_rtx));
    }

  emit_label (label);

  bytes_rtx = GEN_INT (chunk);
  emit_insn (gen_movstrsi_internal (dest_mem, src_mem, bytes_rtx, align_rtx));

  emit_insn (gen_addsi3 (src_reg, src_reg, bytes_rtx));
  emit_insn (gen_addsi3 (dest_reg, dest_reg, bytes_rtx));
  emit_insn (gen_cmpsi (src_reg, final_src));

  emit_jump_insn (gen_bne (label));

  if (leftover)
    emit_insn (gen_movstrsi_internal (dest_mem, src_mem, GEN_INT (leftover),
				      align_rtx));
}

/* Use a library function to move some bytes.  */

static void
block_move_call (dest_reg, src_reg, bytes_rtx)
     rtx dest_reg;
     rtx src_reg;
     rtx bytes_rtx;
{
  /* We want to pass the size as Pmode, which will normally be SImode
     but will be DImode if we are using 64 bit longs and pointers.  */
  if (GET_MODE (bytes_rtx) != VOIDmode
      && GET_MODE (bytes_rtx) != (unsigned) Pmode)
    bytes_rtx = convert_to_mode (Pmode, bytes_rtx, 1);

  emit_library_call (gen_rtx_SYMBOL_REF (Pmode, "memcpy"), 0,
		     VOIDmode, 3, dest_reg, Pmode, src_reg, Pmode,
		     convert_to_mode (TYPE_MODE (sizetype), bytes_rtx,
				      TREE_UNSIGNED (sizetype)),
		     TYPE_MODE (sizetype));
}

/* Expand string/block move operations.

   operands[0] is the pointer to the destination.
   operands[1] is the pointer to the source.
   operands[2] is the number of bytes to move.
   operands[3] is the alignment.  */

void
expand_block_move (operands)
     rtx operands[];
{
  rtx bytes_rtx	= operands[2];
  rtx align_rtx = operands[3];
  int constp = GET_CODE (bytes_rtx) == CONST_INT;
  unsigned HOST_WIDE_INT bytes = constp ? INTVAL (bytes_rtx) : 0;
  unsigned int align = INTVAL (align_rtx);
  rtx orig_src	= operands[1];
  rtx orig_dest	= operands[0];
  rtx src_reg;
  rtx dest_reg;

  if (constp && bytes == 0)
    return;

  /* Move the address into scratch registers.  */
  dest_reg = copy_addr_to_reg (XEXP (orig_dest, 0));
  src_reg  = copy_addr_to_reg (XEXP (orig_src, 0));

  /* Move a block by up to 8 aligned loads and stores.  */
  if (constp && ! TARGET_MEMCPY
      && align >= (unsigned) MIN_UNITS_PER_WORD
      && bytes <= 8 * align)
    {
      move_by_pieces (orig_dest, orig_src, bytes, align * BITS_PER_UNIT);
      return;
    }

  if (TARGET_MEMCPY)
    block_move_call (dest_reg, src_reg, bytes_rtx);

  else if (constp && bytes <= (unsigned) MAX_MOVE_BYTES)
    emit_insn (gen_movstrsi_internal (replace_equiv_address (orig_dest,
							     dest_reg),
				      replace_equiv_address (orig_src,
							     src_reg),
				      bytes_rtx, align_rtx));

  else if (constp && align >= (unsigned) MIN_UNITS_PER_WORD && optimize)
    block_move_loop (dest_reg, src_reg, bytes, align, orig_dest, orig_src);

  else if (constp && optimize)
    {
      /* If the alignment is less than a word, generate a test at
	 runtime, to see whether things wound up aligned, and we
	 can use the faster ld/sd instead of ldl/ldr and sdl/sdr.  */

      rtx temp = gen_reg_rtx (Pmode);
      rtx aligned_label = gen_label_rtx ();
      rtx join_label = gen_label_rtx ();
      int leftover = bytes % (MAX_MOVE_REGS * MIN_UNITS_PER_WORD);

      bytes -= leftover;

      emit_insn (gen_iorsi3 (temp, src_reg, dest_reg));
      emit_insn (gen_andsi3 (temp, temp, GEN_INT (UNITS_PER_WORD - 1)));
      emit_insn (gen_cmpsi (temp, const0_rtx));

      emit_jump_insn (gen_beq (aligned_label));

      /* Unaligned loop.  */
      block_move_loop (dest_reg, src_reg, bytes, 1, orig_dest, orig_src);
      emit_jump_insn (gen_jump (join_label));
      emit_barrier ();

      /* Aligned loop.  */
      emit_label (aligned_label);
      block_move_loop (dest_reg, src_reg, bytes, UNITS_PER_WORD, orig_dest,
		       orig_src);
      emit_label (join_label);

      /* Bytes at the end of the loop.  If the loop is a single block, the
	 address registers still point to its start.  */
      if (leftover)
	emit_insn (gen_movstrsi_internal (replace_equiv_address (orig_dest,
								 dest_reg),
					  replace_equiv_address (orig_src,
								 src_reg),
					  GEN_INT (leftover),
					  GEN_INT (align)));
    }

  else
    block_move_call (dest_reg, src_reg, bytes_rtx);
}

/* Emit load/stores for a small constant block_move.

   operands[0] is the memory address of the destination.
   operands[1] is the memory address of the source.
   operands[2] is the number of bytes to move.
   operands[3] is the alignment.
   operands[4] is a temp register.
   operands[5] is a temp register.
   ...
   operands[3+num_regs] is the last temp register.

   The block move type can be one of the following:
	BLOCK_MOVE_NORMAL	Do all of the block move.
	BLOCK_MOVE_NOT_LAST	Do all but the last store.
	BLOCK_MOVE_LAST		Do just the last store.  */

const char *
output_block_move (insn, operands, num_regs, move_type)
     rtx insn;
     rtx operands[];
     int num_regs;
     enum block_move_type move_type;
{
  rtx dest_reg = XEXP (operands[0], 0);
  rtx src_reg = XEXP (operands[1], 0);
  HOST_WIDE_INT bytes = INTVAL (operands[2]);
  int align = INTVAL (operands[3]);
  int num = 0;
  int offset = 0;
  int use_lwl_lwr = 0;
  int last_operand = num_regs + 4;
  int safe_regs = 4;
  int i;
  rtx xoperands[10];

  struct {
    const char *load;		/* load insn without nop */
    const char *store;		/* store insn */
    const char *final;		/* if last_store used: NULL or swr */
    const char *last_store;	/* last store instruction */
    int offset;			/* current offset */
    enum machine_mode mode;	/* mode to use on (MEM) */
  } load_store[4];

  /* ??? Detect a bug in GCC, where it can give us a register
     the same as one of the addressing registers and reduce
     the number of registers available.  */
  for (i = 4; i < last_operand && safe_regs < (int) ARRAY_SIZE (xoperands); i++)
    if (! reg_mentioned_p (operands[i], operands[0])
	&& ! reg_mentioned_p (operands[i], operands[1]))
      xoperands[safe_regs++] = operands[i];

  if (safe_regs < last_operand)
    {
      xoperands[0] = operands[0];
      xoperands[1] = operands[1];
      xoperands[2] = operands[2];
      xoperands[3] = operands[3];
      return output_block_move (insn, xoperands, safe_regs - 4, move_type);
    }

  /* If we are given global or static addresses, and we would be
     emitting a few instructions, try to save time by using a
     temporary register for the pointer.  */
  /* ??? The SGI Irix6 assembler fails when a SYMBOL_REF is used in
     an ldl/ldr instruction pair.  We play it safe, and always move
     constant addresses into registers when generating N32/N64 code, just
     in case we might emit an unaligned load instruction.  */
  if (num_regs > 2 && (bytes > 2 * align || move_type != BLOCK_MOVE_NORMAL))
    {
      if (CONSTANT_P (src_reg))
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (operands[1], 1);

	  src_reg = operands[3 + num_regs--];
	  if (move_type != BLOCK_MOVE_LAST)
	    {
	      xoperands[1] = operands[1];
	      xoperands[0] = src_reg;
	      output_asm_insn ("la\t%0,%1", xoperands);
	    }
	}

      if (CONSTANT_P (dest_reg))
	{
	  if (TARGET_STATS)
	    mips_count_memory_refs (operands[0], 1);

	  dest_reg = operands[3 + num_regs--];
	  if (move_type != BLOCK_MOVE_LAST)
	    {
	      xoperands[1] = operands[0];
	      xoperands[0] = dest_reg;
	      output_asm_insn ("la\t%0,%1", xoperands);
	    }
	}
    }

  /* ??? We really shouldn't get any LO_SUM addresses here, because they
     are not offsettable, however, offsettable_address_p says they are
     offsettable. I think this is a bug in offsettable_address_p.
     For expediency, we fix this by just loading the address into a register
     if we happen to get one.  */

  if (GET_CODE (src_reg) == LO_SUM)
    {
      src_reg = operands[3 + num_regs--];
      if (move_type != BLOCK_MOVE_LAST)
	{
	  xoperands[2] = XEXP (XEXP (operands[1], 0), 1);
	  xoperands[1] = XEXP (XEXP (operands[1], 0), 0);
	  xoperands[0] = src_reg;
	  output_asm_insn ("addiu\t%0,%1,%%lo(%2)", xoperands);
	}
    }

  if (GET_CODE (dest_reg) == LO_SUM)
    {
      dest_reg = operands[3 + num_regs--];
      if (move_type != BLOCK_MOVE_LAST)
	{
	  xoperands[2] = XEXP (XEXP (operands[0], 0), 1);
	  xoperands[1] = XEXP (XEXP (operands[0], 0), 0);
	  xoperands[0] = dest_reg;
	  output_asm_insn ("addiu\t%0,%1,%%lo(%2)", xoperands);
	}
    }

  if (num_regs > (int) ARRAY_SIZE (load_store))
    num_regs = ARRAY_SIZE (load_store);

  else if (num_regs < 1)
    abort_with_insn (insn,
		     "cannot do block move, not enough scratch registers");

  while (bytes > 0)
    {
      load_store[num].offset = offset;

      if (bytes >= 8 && align >= 8)
	{
	  load_store[num].load = "ld\t%0,%1";
	  load_store[num].store = "sd\t%0,%1";
	  load_store[num].last_store = "sd\t%0,%1";
	  load_store[num].final = 0;
	  load_store[num].mode = DImode;
	  offset += 8;
	  bytes -= 8;
	}

      /* ??? Fails because of a MIPS assembler bug?  */
      else if (bytes >= 8)
	{
	  load_store[num].load = "ldl\t%0,%2\n\tldr\t%0,%1";
	  load_store[num].store = "sdl\t%0,%2\n\tsdr\t%0,%1";
	  load_store[num].last_store = "sdr\t%0,%1";
	  load_store[num].final = "sdl\t%0,%2";

	  load_store[num].mode = DImode;
	  offset += 8;
	  bytes -= 8;
	  use_lwl_lwr = 1;
	}

      else if (bytes >= 4 && align >= 4)
	{
	  load_store[num].load = "lw\t%0,%1";
	  load_store[num].store = "sw\t%0,%1";
	  load_store[num].last_store = "sw\t%0,%1";
	  load_store[num].final = 0;
	  load_store[num].mode = SImode;
	  offset += 4;
	  bytes -= 4;
	}

      else if (bytes >= 4)
	{
	  load_store[num].load = "lwl\t%0,%2\n\tlwr\t%0,%1";
	  load_store[num].store = "swl\t%0,%2\n\tswr\t%0,%1";
	  load_store[num].last_store = "swr\t%0,%1";
	  load_store[num].final = "swl\t%0,%2";

	  load_store[num].mode = SImode;
	  offset += 4;
	  bytes -= 4;
	  use_lwl_lwr = 1;
	}

      else if (bytes >= 2 && align >= 2)
	{
	  load_store[num].load = "lh\t%0,%1";
	  load_store[num].store = "sh\t%0,%1";
	  load_store[num].last_store = "sh\t%0,%1";
	  load_store[num].final = 0;
	  load_store[num].mode = HImode;
	  offset += 2;
	  bytes -= 2;
	}
      else
	{
	  load_store[num].load = "lb\t%0,%1";
	  load_store[num].store = "sb\t%0,%1";
	  load_store[num].last_store = "sb\t%0,%1";
	  load_store[num].final = 0;
	  load_store[num].mode = QImode;
	  offset++;
	  bytes--;
	}

      if (TARGET_STATS && move_type != BLOCK_MOVE_LAST)
	{
	  dslots_load_total++;
	  dslots_load_filled++;

	  if (CONSTANT_P (src_reg))
	    mips_count_memory_refs (src_reg, 1);

	  if (CONSTANT_P (dest_reg))
	    mips_count_memory_refs (dest_reg, 1);
	}

      /* Emit load/stores now if we have run out of registers or are
	 at the end of the move.  */

      if (++num == num_regs || bytes == 0)
	{
	  /* A single load is not in the delay slot of another.  */
	  if (num == 1 && TARGET_STATS && move_type != BLOCK_MOVE_LAST)
	    dslots_load_filled--;

	  if (move_type != BLOCK_MOVE_LAST)
	    {
	      for (i = 0; i < num; i++)
		{
		  int offset;

		  if (!operands[i + 4])
		    abort ();

		  if (GET_MODE (operands[i + 4]) != load_store[i].mode)
		    operands[i + 4] = gen_rtx_REG (load_store[i].mode,
						   REGNO (operands[i + 4]));

		  offset = load_store[i].offset;
		  xoperands[0] = operands[i + 4];
		  xoperands[1] = gen_rtx_MEM (load_store[i].mode,
					      plus_constant (src_reg, offset));

		  if (use_lwl_lwr)
		    {
		      int extra_offset
			= GET_MODE_SIZE (load_store[i].mode) - 1;

		      xoperands[2] = gen_rtx_MEM (load_store[i].mode,
						  plus_constant (src_reg,
								 extra_offset
								 + offset));
		    }

		  output_asm_insn (load_store[i].load, xoperands);
		}

	      /* Show that the next insn waits for the load.  */
	      if (num == 1 && TARGET_STATS)
		fputs ("\t#nop\n", asm_out_file);
	    }

	  for (i = 0; i < num; i++)
	    {
	      int last_p = (i == num-1 && bytes == 0);
	      int offset = load_store[i].offset;

	      xoperands[0] = operands[i + 4];
	      xoperands[1] = gen_rtx_MEM (load_store[i].mode,
					  plus_constant (dest_reg, offset));

	      if (use_lwl_lwr)
		{
		  int extra_offset = GET_MODE_SIZE (load_store[i].mode) - 1;
		  xoperands[2] = gen_rtx_MEM (load_store[i].mode,
					      plus_constant (dest_reg,
							     extra_offset
							     + offset));
		}

	      if (move_type == BLOCK_MOVE_NORMAL)
		output_asm_insn (load_store[i].store, xoperands);

	      else if (move_type == BLOCK_MOVE_NOT_LAST)
		{
		  if (!last_p)
		    output_asm_insn (load_store[i].store, xoperands);

		  else if (load_store[i].final != 0)
		    output_asm_insn (load_store[i].final, xoperands);
		}

	      else if (last_p)
		output_asm_insn (load_store[i].last_store, xoperands);
	    }

	  num = 0;		/* reset load_store */
	  use_lwl_lwr = 0;
	}
    }

  return "";
}

/* Argument support functions.  */

/* The register argument of mode MODE is passed in: FP registers take
   single floats, one each, and general registers all else, by words, a
   16-byte integer or vector in one register.  */

#define MIPS_ARG_WORDS(SIZE) (((SIZE) + UNITS_PER_WORD - 1) / UNITS_PER_WORD)

#define FP_ARG_P(MODE) ((MODE) == SFmode && ! TARGET_SOFT_FLOAT)

/* Initialize CUM for a call to a function of type FNTYPE, or for a library
   call if FNTYPE is 0.  */

void
init_cumulative_args (cum, fntype)
     CUMULATIVE_ARGS *cum;	/* argument info to initialize */
     tree fntype;		/* tree ptr for function decl */
{
  static const CUMULATIVE_ARGS zero_cum;
  tree param;

  *cum = zero_cum;
  cum->prototype = (fntype && TYPE_ARG_TYPES (fntype));

  /* A prototype that does not end in void has a variable argument list.  */
  if (cum->prototype)
    {
      for (param = TYPE_ARG_TYPES (fntype); TREE_CHAIN (param);
	   param = TREE_CHAIN (param))
	;
      if (TREE_VALUE (param) != void_type_node)
	cum->gp_reg_found = 1;
    }
}

/* Advance the argument to the next argument position.  */

void
function_arg_advance (cum, mode, type, named)
     CUMULATIVE_ARGS *cum;	/* current arg information */
     enum machine_mode mode;	/* current arg mode */
     tree type;			/* type of the argument or 0 if lib support */
     int named ATTRIBUTE_UNUSED; /* whether or not the argument was named */
{
  int fp_p = FP_ARG_P (mode);
  unsigned int *regs = fp_p ? &cum->num_fprs : &cum->num_gprs;
  unsigned int words
    = MIPS_ARG_WORDS (mode == BLKmode
		      ? int_size_in_bytes (type) : GET_MODE_SIZE (mode));

  if (! fp_p)
    cum->gp_reg_found = 1;

  cum->arg_number++;
  if (*regs == MAX_ARGS_IN_REGISTERS)
    cum->stack_words += words;
  else
    {
      *regs += mode != BLKmode && MODE_IN_ONE_GP_REG_P (mode) ? 1 : words;
      if (*regs > MAX_ARGS_IN_REGISTERS)
	{
	  cum->stack_words += *regs - MAX_ARGS_IN_REGISTERS;
	  *regs = MAX_ARGS_IN_REGISTERS;
	}
    }
}

/* Return an RTL expression containing the register for the given mode,
   or 0 if the argument is to be passed on the stack.  */

struct rtx_def *
function_arg (cum, mode, type, named)
     CUMULATIVE_ARGS *cum;	/* current arg information */
     enum machine_mode mode;	/* current arg mode */
     tree type ATTRIBUTE_UNUSED; /* type of the argument or 0 if lib support */
     int named ATTRIBUTE_UNUSED; /* != 0 for normal args, == 0 for ... args */
{
  int fp_p = FP_ARG_P (mode);
  unsigned int words = fp_p ? cum->num_fprs : cum->num_gprs;

  if (words >= MAX_ARGS_IN_REGISTERS)
    return 0;

  return gen_rtx_REG (mode, (fp_p ? FP_ARG_FIRST : GP_ARG_FIRST) + words);
}

/* Save the general argument registers a function with variable arguments
   does not name, just below the incoming arguments on the stack.  *PRETEND
   is set to their size.  */

void
mips_setup_incoming_varargs (cum, mode, type, pretend, no_rtl)
     CUMULATIVE_ARGS *cum;
     enum machine_mode mode;
     tree type;
     int *pretend;
     int no_rtl;
{
  /* For varargs, we must save the current argument, because it is the fake
     argument va_alist, and will need to be converted to the real argument.
     For stdarg, we do not need to save the current argument, because it
     is a real argument.  */
  CUMULATIVE_ARGS next;
  int gp_saved, fp_saved;

  next = *cum;
  if (! current_function_varargs)
    function_arg_advance (&next, mode, type, 1);
  gp_saved = MAX_ARGS_IN_REGISTERS - next.num_gprs;
  fp_saved = FLOAT_VARARGS_P ? MAX_ARGS_IN_REGISTERS - next.num_fprs : 0;

  if (gp_saved > 0)
    {
      *pretend = gp_saved * UNITS_PER_WORD;
      if (! no_rtl)
	move_block_from_reg (GP_ARG_FIRST + next.num_gprs,
			     gen_rtx_MEM (BLKmode,
					  plus_constant
					    (virtual_incoming_args_rtx,
					     - *pretend)),
			     gp_saved, *pretend);
    }

  /* The save area of the floating point registers lies below that of the
     general registers.  */
  if (fp_saved > 0)
    {
      int i;

      *pretend = MAX (gp_saved, 0) * UNITS_PER_WORD
		 + fp_saved * UNITS_PER_FPREG;
      if (! no_rtl)
	for (i = 0; i < fp_saved; i++)
	  emit_move_insn (gen_rtx_MEM (SFmode,
				       plus_constant
					 (virtual_incoming_args_rtx,
					  i * UNITS_PER_FPREG - *pretend)),
			  gen_rtx_REG (SFmode,
				       FP_ARG_FIRST + next.num_fprs + i));
    }
}

/* Return the type of va_list.  Variable arguments are in one save area on
   the stack, unless they can be in floating point registers: then the general
   and the floating point registers have an area each.  */

tree
mips_build_va_list ()
{
  static const char *const names[] =
    { "__overflow_argptr", "__gpr_top", "__fpr_top",
      "__gpr_offset", "__fpr_offset" };
  tree record, *fieldp;
  unsigned int i;

  if (! FLOAT_VARARGS_P)
    return ptr_type_node;

  record = make_node (RECORD_TYPE);
  fieldp = &TYPE_FIELDS (record);
  for (i = 0; i < ARRAY_SIZE (names); i++)
    {
      *fieldp = build_decl (FIELD_DECL, get_identifier (names[i]),
			    i < 3 ? ptr_type_node : unsigned_char_type_node);
      DECL_FIELD_CONTEXT (*fieldp) = record;
      fieldp = &TREE_CHAIN (*fieldp);
    }

  layout_type (record);
  return record;
}

/* Emit code that sets FIELD of VALIST to the sum of BASE, if it is not null,
   and OFFSET.  Return the next field.  */

static tree
mips_init_va_list_field (valist, field, base, offset)
     tree valist, field;
     rtx base;
     int offset;
{
  tree type = TREE_TYPE (field);
  tree value = build_int_2 (offset, offset < 0 ? -1 : 0);

  if (base)
    {
      tree t = make_tree (type, base);

      value = offset ? build (PLUS_EXPR, type, t, value) : t;
    }

  expand_expr (build (MODIFY_EXPR, type,
		      build (COMPONENT_REF, type, valist, field), value),
	       const0_rtx, VOIDmode, EXPAND_NORMAL);
  return TREE_CHAIN (field);
}

/* Implement va_start.   stdarg_p is 0 if implementing
   __builtin_varargs_va_start, 1 if implementing __builtin_stdarg_va_start.
   All variable arguments are in the general register save area, or in the
   overflow area which is contiguous with it.  */

void
mips_va_start (stdarg_p, valist, nextarg)
     int stdarg_p;
     tree valist;
     rtx nextarg;
{
  /* Find out how many non-float named formals */
  int words = current_function_args_info.num_gprs;
  int offset;

  if (FLOAT_VARARGS_P)
    {
      const CUMULATIVE_ARGS *cum = &current_function_args_info;
      int gp_size = (MAX_ARGS_IN_REGISTERS - cum->num_gprs) * UNITS_PER_WORD;
      int fp_size = (MAX_ARGS_IN_REGISTERS - cum->num_fprs) * UNITS_PER_FPREG;
      tree field = TYPE_FIELDS (va_list_type_node);

      /* The next argument on the stack, the ends of the save areas of the
	 general and the floating point registers, and the offsets of the
	 next registers from these ends.  */
      field = mips_init_va_list_field (valist, field, virtual_incoming_args_rtx,
				       cum->stack_words * UNITS_PER_WORD);
      field = mips_init_va_list_field (valist, field,
				       virtual_incoming_args_rtx, 0);
      field = mips_init_va_list_field (valist, field,
				       virtual_incoming_args_rtx, -gp_size);
      field = mips_init_va_list_field (valist, field, NULL_RTX, gp_size);
      mips_init_va_list_field (valist, field, NULL_RTX, fp_size);
      return;
    }

  if (words < MAX_ARGS_IN_REGISTERS)
    offset = - (MAX_ARGS_IN_REGISTERS - words) * UNITS_PER_WORD;
  else
    offset = stdarg_p ? 0 : -UNITS_PER_WORD;

  std_expand_builtin_va_start (1, valist, plus_constant (nextarg, offset));
}

/* Emit code that sets ADDR_RTX to the address of the next argument of type
   TYPE in VALIST, which needs RSIZE bytes on the stack, and that advances
   VALIST.  The code is:

     off &= -rsize;
     if (off != 0)
       addr_rtx = top - off, off -= rsize;
     else
       {
	 ovfl = (ovfl + osize - 1) & -osize;
	 addr_rtx = ovfl;
	 ovfl += osize;
       }

   where TOP is the end of the save area, OFF is the offset of the next
   register from it, and OVFL is the next argument on the stack.  */

static void
mips_va_arg_in_save_area (valist, type, rsize, addr_rtx)
     tree valist, type;
     HOST_WIDE_INT rsize;
     rtx addr_rtx;
{
  tree f_ovfl = TYPE_FIELDS (va_list_type_node);
  tree f_top = TREE_CHAIN (f_ovfl);
  tree f_off = TREE_CHAIN (TREE_CHAIN (f_top));
  tree ovfl, top, off, t;
  rtx lab_false = gen_label_rtx ();
  rtx lab_over = gen_label_rtx ();
  HOST_WIDE_INT osize;
  rtx r;

  if (TREE_CODE (type) == REAL_TYPE)
    {
      f_top = TREE_CHAIN (f_top);
      f_off = TREE_CHAIN (f_off);
      rsize = UNITS_PER_FPREG;
    }

  ovfl = build (COMPONENT_REF, TREE_TYPE (f_ovfl), valist, f_ovfl);
  top = build (COMPONENT_REF, TREE_TYPE (f_top), valist, f_top);
  off = build (COMPONENT_REF, TREE_TYPE (f_off), valist, f_off);

  if (rsize > UNITS_PER_WORD)
    {
      t = build (BIT_AND_EXPR, TREE_TYPE (off), off, build_int_2 (-rsize, -1));
      t = build (MODIFY_EXPR, TREE_TYPE (off), off, t);
      expand_expr (t, const0_rtx, VOIDmode, EXPAND_NORMAL);
    }

  r = expand_expr (off, NULL_RTX, TYPE_MODE (TREE_TYPE (off)), EXPAND_NORMAL);
  emit_cmp_and_jump_insns (r, const0_rtx, EQ, const1_rtx, GET_MODE (r), 1,
			   lab_false);

  t = build (MINUS_EXPR, TREE_TYPE (top), top, off);
  r = expand_expr (t, addr_rtx, Pmode, EXPAND_NORMAL);
  if (r != addr_rtx)
    emit_move_insn (addr_rtx, r);

  t = build (MINUS_EXPR, TREE_TYPE (off), off, build_int_2 (rsize, 0));
  t = build (MODIFY_EXPR, TREE_TYPE (off), off, t);
  expand_expr (t, const0_rtx, VOIDmode, EXPAND_NORMAL);

  emit_queue ();
  emit_jump (lab_over);
  emit_barrier ();
  emit_label (lab_false);

  /* An argument on the stack takes at least a word.  */
  osize = MAX (rsize, UNITS_PER_WORD);
  if (osize > UNITS_PER_WORD)
    {
      t = build (PLUS_EXPR, TREE_TYPE (ovfl), ovfl, build_int_2 (osize - 1, 0));
      t = build (BIT_AND_EXPR, TREE_TYPE (ovfl), t, build_int_2 (-osize, -1));
      t = build (MODIFY_EXPR, TREE_TYPE (ovfl), ovfl, t);
      expand_expr (t, const0_rtx, VOIDmode, EXPAND_NORMAL);
    }

  t = build (POSTINCREMENT_EXPR, TREE_TYPE (ovfl), ovfl, size_int (osize));
  r = expand_expr (t, addr_rtx, Pmode, EXPAND_NORMAL);
  if (r != addr_rtx)
    emit_move_insn (addr_rtx, r);

  emit_queue ();
  emit_label (lab_over);
}

/* Implement va_arg.  */

rtx
mips_va_arg (valist, type)
     tree valist, type;
{
  HOST_WIDE_INT rsize;
  rtx addr_rtx, r;
  tree t;
  int indirect;

  indirect = function_arg_pass_by_reference (NULL, TYPE_MODE (type), type, 0);
  if (indirect)
    rsize = UNITS_PER_WORD;
  else
    rsize = (int_size_in_bytes (type) + UNITS_PER_WORD - 1) & -UNITS_PER_WORD;

  addr_rtx = gen_reg_rtx (Pmode);

  if (! FLOAT_VARARGS_P)
    {
      t = build (POSTINCREMENT_EXPR, TREE_TYPE (valist), valist,
		 size_int (rsize));
      r = expand_expr (t, addr_rtx, Pmode, EXPAND_NORMAL);
      if (r != addr_rtx)
	emit_move_insn (addr_rtx, r);

      /* flush the POSTINCREMENT */
      emit_queue();
    }
  else
    mips_va_arg_in_save_area (valist, type, rsize, addr_rtx);

  if (indirect)
    {
      r = gen_rtx_MEM (Pmode, addr_rtx);
      set_mem_alias_set (r, get_varargs_alias_set ());
      emit_move_insn (addr_rtx, r);
    }

  return addr_rtx;
}

/* Abort after printing out a specific insn.  */

static void
abort_with_insn (insn, reason)
     rtx insn;
     const char *reason;
{
  error (reason);
  debug_rtx (insn);
  abort ();
}

/* Set up the threshold for data to go into the small data area, instead
   of the normal data area, and detect any conflicts in the switches.  */

void
override_options ()
{
  register int i, start;
  register int regno;
  register enum machine_mode mode;

  mips_section_threshold = g_switch_set ? g_switch_value : MIPS_DEFAULT_GVALUE;

  if (optimize)
    target_flags |= MASK_GPOPT;

  /* Get the architectural level.  It is accepted and printed only.  */
  if (mips_isa_string == 0)
    mips_isa = MIPS_ISA_DEFAULT;

  else if (mips_isa_string != 0
	   && mips_arch_string != 0)
      warning ("The -march option is incompatible to -mipsN and therefore ignored.");

  else if (ISDIGIT (*mips_isa_string))
    {
      mips_isa = atoi (mips_isa_string);
      if (mips_isa < 1
	  || (mips_isa > 4
	      && mips_isa != 32
	      && mips_isa != 64))
	{
	  error ("-mips%d not supported", mips_isa);
	  mips_isa = 1;
	}
    }

  else
    {
      error ("bad value (%s) for -mips switch", mips_isa_string);
      mips_isa = 1;
    }

  /* If no type size setting options (-mlong64,-mint64,-mlong32) were used
     then longs are 64 bits.  */
  if (mips_explicit_type_size_string == NULL)
    target_flags |= MASK_LONG64;

  /* Identify the processor type.  */

  if (mips_arch_string == 0)
    mips_arch_string = "R5900";
  if (mips_tune_string == 0)
    mips_tune_string = "R5900";

  if (mips_cpu_string != 0
      && mips_parse_cpu (mips_cpu_string) == PROCESSOR_DEFAULT)
    error ("bad value (%s) for -mcpu= switch", mips_cpu_string);

  mips_arch = mips_parse_cpu (mips_arch_string);
  if (mips_arch == PROCESSOR_DEFAULT)
    error ("bad value (%s) for -march= switch", mips_arch_string);

  mips_tune = mips_parse_cpu (mips_tune_string);
  if (mips_tune == PROCESSOR_DEFAULT)
    error ("bad value (%s) for -mtune= switch", mips_tune_string);

  if (mips_vu0_string)
    mips_parse_vu0_registers ();

  flag_pcc_struct_return = 0;

  /* This optimization requires a linker that can support a R_MIPS_LO16
     relocation which is not immediately preceded by a R_MIPS_HI16 relocation.
     GNU ld has this support.  */
  if (TARGET_SPLIT_ADDRESSES && optimize && ! flag_pic)
    mips_split_addresses = 1;
  else
    mips_split_addresses = 0;

  /* -mrnames says to use the MIPS software convention for register
     names instead of the hardware names (ie, $a0 instead of $4).
     We do this by switching the names in mips_reg_names, which the
     reg_names points into via the REGISTER_NAMES macro.  */

  if (TARGET_NAME_REGS)
    memcpy (mips_reg_names, mips_sw_reg_names, sizeof (mips_reg_names));

  /* Initialize the high and low values for legitimate floating point
     constants.  Rather than trying to get the accuracy down to the
     last bit, just use approximate ranges.  */
  dfhigh = REAL_VALUE_ATOF ("1.0e300", DFmode);
  dflow = REAL_VALUE_ATOF ("1.0e-300", DFmode);
  sfhigh = REAL_VALUE_ATOF ("1.0e38", SFmode);
  sflow = REAL_VALUE_ATOF ("1.0e-38", SFmode);

  mips_print_operand_punct['?'] = 1;
  mips_print_operand_punct['&'] = 1;
  mips_print_operand_punct['!'] = 1;
  mips_print_operand_punct['*'] = 1;
  mips_print_operand_punct['@'] = 1;
  mips_print_operand_punct['.'] = 1;
  mips_print_operand_punct['('] = 1;
  mips_print_operand_punct[')'] = 1;
  mips_print_operand_punct['['] = 1;
  mips_print_operand_punct[']'] = 1;
  mips_print_operand_punct['<'] = 1;
  mips_print_operand_punct['>'] = 1;
  mips_print_operand_punct['{'] = 1;
  mips_print_operand_punct['}'] = 1;
  mips_print_operand_punct['$'] = 1;
  mips_print_operand_punct['+'] = 1;
  mips_print_operand_punct['~'] = 1;
  mips_print_operand_punct['#'] = 1;
  mips_print_operand_punct['^'] = 1;

  mips_char_to_class['d'] = GR_REGS;
  mips_char_to_class['f'] = (TARGET_HARD_FLOAT ? FP_REGS : NO_REGS);
  mips_char_to_class['e'] = (TARGET_HARD_FLOAT ? FP_ACC_REG : NO_REGS);
  mips_char_to_class['z'] = FP_STATUS_REG;
  mips_char_to_class['h'] = HI_REG;
  mips_char_to_class['l'] = LO_REG;
  mips_char_to_class['u'] = HI1_REG;
  mips_char_to_class['v'] = LO1_REG;
  mips_char_to_class['a'] = HILO_REGS;
  mips_char_to_class['b'] = ALL_REGS;
  mips_char_to_class['B'] = COP0_REGS;
  mips_char_to_class['j'] = VU0_REGS;
  mips_char_to_class['C'] = VU0_REGS;
  mips_char_to_class['Z'] = VU0_ACC_REG;
  mips_char_to_class['Q'] = VU0_Q_REG;
  mips_char_to_class['Y'] = VU0_I_REG;
  mips_char_to_class['R'] = VU0_R_REG;
  mips_char_to_class['A'] = ELIM_REGS;

  /* Set up array to map GCC register number to debug register number.
     Ignore the special purpose register numbers.  */

  for (i = 0; i < FIRST_PSEUDO_REGISTER; i++)
    mips_dbx_regno[i] = -1;

  start = GP_DBX_FIRST - GP_REG_FIRST;
  for (i = GP_REG_FIRST; i <= GP_REG_LAST; i++)
    mips_dbx_regno[i] = i + start;

  start = FP_DBX_FIRST - FP_REG_FIRST;
  for (i = FP_REG_FIRST; i <= FP_REG_LAST; i++)
    mips_dbx_regno[i] = i + start;

  /* Set up array giving whether a given register can hold a given mode.
     Integers are not held in FP registers.  A general register and HI, LO,
     HI1 and LO1 together hold 16 bytes in an integer or a vector mode.  The
     VU0 registers hold those modes and single floats.  */

  for (mode = VOIDmode;
       mode != MAX_MACHINE_MODE;
       mode = (enum machine_mode) ((int)mode + 1))
    {
      register unsigned int size     = GET_MODE_SIZE (mode);
      register enum mode_class class = GET_MODE_CLASS (mode);

      for (regno = 0; regno < FIRST_PSEUDO_REGISTER; regno++)
	{
	  register int temp;

	  if (mode == CCmode)
	    temp = (regno == FPSW_REGNUM);

	  else if (GP_REG_P (regno))
	    temp = (MODE_IN_ONE_GP_REG_P (mode) || (regno & 1) == 0);

	  else if (FP_REG_P (regno))
	    temp = ((TARGET_HARD_FLOAT && class == MODE_FLOAT
		     && size <= UNITS_PER_FPREG)
		    || mode == V4SFmode);

	  else if (MD_REG_P (regno))
	    temp = ((class == MODE_INT
		     && (size <= 4
			 || (size == 8 && ((regno - MD_REG_FIRST) & 1) == 0)
			 || (size == 16 && regno == MD_REG_FIRST)))
		    || (MODE_IN_ONE_GP_REG_P (mode) && size == 16
			&& regno == MD_REG_FIRST));

	  else if (COP0_REG_P (regno))
	    temp = mode == SImode;

	  else if (regno == FPACC_REGNUM)
	    temp = mode == SFmode && TARGET_HARD_FLOAT;

	  else if (regno == VUQ_REGNUM || regno == VUI_REGNUM
		   || regno == VUR_REGNUM)
	    temp = mode == SFmode;

	  else if (regno == VUACC_REGNUM)
	    temp = mode == TImode || mode == V4SFmode;

	  else if (VU_REG_P (regno))
	    temp = mode == TImode || mode == V4SFmode || mode == SFmode;

	  else
	    temp = 0;

	  mips_hard_regno_mode_ok[(int)mode][regno] = temp;
	}
    }

  /* Provide default values for align_*.  */
  if (align_loops == 0)
    align_loops = 8;
  if (align_jumps == 0)
    align_jumps = 8;
  if (align_functions == 0)
    align_functions = 8;

  /* Register global variables with the garbage collector.  */
  ggc_add_rtx_root (branch_cmp, ARRAY_SIZE (branch_cmp));
}

/* Set mips_vu0_first and mips_vu0_last from -mvu0-use-vf<n>-vf<m>.  */

static void
mips_parse_vu0_registers ()
{
  int first, last;
  char c;

  if (sscanf (mips_vu0_string, "vf%d-vf%d%c", &first, &last, &c) != 2
      || first < 0 || last > 31 || first > last)
    error ("bad value (%s) for -mvu0-use- switch", mips_vu0_string);
  else
    {
      mips_vu0_first = first;
      mips_vu0_last = last;
    }
}

/* Implement CONDITIONAL_REGISTER_USAGE.  */

void
mips_conditional_register_usage ()
{
  int regno;

  if (! TARGET_HARD_FLOAT)
    {
      for (regno = FP_REG_FIRST; regno <= FP_REG_LAST; regno++)
	fixed_regs[regno] = call_used_regs[regno] = 1;
      fixed_regs[FPSW_REGNUM] = call_used_regs[FPSW_REGNUM] = 1;
    }

  /* vf0 holds a constant.  */
  for (regno = VU_REG_FIRST; regno <= VU_REG_LAST; regno++)
    if (regno == VU_REG_FIRST
	|| regno < VU_REG_FIRST + mips_vu0_first
	|| regno > VU_REG_FIRST + mips_vu0_last)
      fixed_regs[regno] = call_used_regs[regno] = 1;
}

/* The MIPS debug format wants all automatic variables and arguments
   to be in terms of the virtual frame pointer (stack pointer before
   any adjustment in the function), while the MIPS 3.0 linker wants
   the frame pointer to be the stack pointer after the initial
   adjustment.  So, we do the adjustment here.  The arg pointer (which
   is eliminated) points to the virtual frame pointer, while the frame
   pointer (which may be eliminated) points to the stack pointer after
   the initial adjustments.  */

HOST_WIDE_INT
mips_debugger_offset (addr, offset)
     rtx addr;
     HOST_WIDE_INT offset;
{
  rtx offset2 = const0_rtx;
  rtx reg = eliminate_constant_term (addr, &offset2);

  if (offset == 0)
    offset = INTVAL (offset2);

  if (reg == stack_pointer_rtx || reg == frame_pointer_rtx
      || reg == hard_frame_pointer_rtx)
    {
      HOST_WIDE_INT frame_size = (!current_frame_info.initialized)
				  ? compute_frame_size (get_frame_size ())
				  : current_frame_info.total_size;


      offset = offset - frame_size;
    }

  /* sdbout_parms does not want this to crash for unrecognized cases.  */

  return offset;
}

/* Subroutine of print_operand for %v and %u, which are LETTER.  */

static void
mips_print_vu0_fields (file, op, letter)
     FILE *file;
     rtx op;
     int letter;
{
  int mask = GET_CODE (op) == CONST_INT ? (int) INTVAL (op) : -1;
  int fields = mask;
  int i;

  if ((unsigned int) mask > 15)
    fields = (mask >> (letter == 'v' ? 8 : 4)) & 15;

  if (letter == 'v')
    {
      for (i = 0; i < 4; i++)
	if (fields == 0 || (fields & (1 << i)))
	  putc ("xyzw"[i], file);
    }
  else if (fields > 8)
    {
      output_operand_lossage ("invalid use of %%u or %%v");
      fprintf (stderr, "%x\n", mask);
    }
  else if (fields != 0)
    putc ("xy?z???w"[fields - 1], file);
}

/* A C compound statement to output to stdio stream STREAM the
   assembler syntax for an instruction operand X.  X is an RTL
   expression.

   CODE is a value that can be used to specify one of several ways
   of printing the operand.  It is used when identical operands
   must be printed differently depending on the context.  CODE
   comes from the `%' specification that was used to request
   printing of the operand.  If the specification was just `%DIGIT'
   then CODE is 0; if the specification was `%LTR DIGIT' then CODE
   is the ASCII code for LTR.

   If X is a register, this macro should print the register's name.
   The names can be found in an array `reg_names' whose type is
   `char *[]'.  `reg_names' is initialized from `REGISTER_NAMES'.

   When the machine description has a specification `%PUNCT' (a `%'
   followed by a punctuation character), this macro is called with
   a null pointer for X and the punctuation character for CODE.

   The MIPS specific codes are:

   'X'  X is CONST_INT, prints 32 bits in hexadecimal format = "0x%08x",
   'x'  X is CONST_INT, prints 16 bits in hexadecimal format = "0x%04x",
   'd'  output integer constant in decimal,
   'z'	if the operand is 0, use $0 instead of normal operand.
   'D'  print second part of double-word register or memory operand.
   'L'  print low-order register of double-word register operand.
   'M'  print high-order register of double-word register operand.
   'C'  print part of opcode for a branch condition.
   'F'  print part of opcode for a floating-point branch condition.
   'N'  print part of opcode for a branch condition, inverted.
   'W'  print part of opcode for a floating-point branch condition, inverted.
   'S'  X is CODE_LABEL, print with prefix of "LS" (for embedded switch).
   'B'  print 'z' for EQ, 'n' for NE
   'b'  print 'n' for EQ, 'z' for NE
   'T'  print 'f' for EQ, 't' for NE
   't'  print 't' for EQ, 'f' for NE
   'v'  X is a mask of VU0 fields, print the fields, or all of them for zero.
	The mask may also be in bits 8 to 11.
   'u'  X is a mask with a single VU0 field, print it.  The mask may also be
	in bits 4 to 7.
   'f'  print the letter for a VU0 instruction whose float operand is X: q or
	i for Q and I, a for ACC, x for the vector registers and zero, w for
	one.
   'R'  like %f, but print nothing for the vector registers.
   'G'  print the register of an operand printed with %f, vf0 for zero and
	one.
   '('	Turn on .set noreorder
   ')'	Turn on .set reorder
   '['	Turn on .set noat
   ']'	Turn on .set at
   '<'	Turn on .set nomacro
   '>'	Turn on .set macro
   '{'	Turn on .set volatile (not GAS)
   '}'	Turn on .set novolatile (not GAS)
   '&'	Turn on .set noreorder if filling delay slots
   '*'	Turn on both .set noreorder and .set nomacro if filling delay slots
   '!'	Turn on .set nomacro if filling delay slots
   '#'	Print nop if in a .set noreorder section.
   '?'	Print 'l' if we are to use a branch likely instead of normal branch.
   '@'	Print the name of the assembler temporary register (at or $1).
   '.'	Print the name of the register with a hard-wired zero (zero or $0).
   '^'	Print the name of the pic call-through register (t9 or $25).
   '$'	Print the name of the stack pointer register (sp or $29).
   '+'	Print the name of the gp register (gp or $28).
   '~'	Output an branch alignment to LABEL_ALIGN(NULL).  */

void
print_operand (file, op, letter)
     FILE *file;		/* file to write to */
     rtx op;			/* operand to print */
     int letter;		/* %<letter> or 0 */
{
  register enum rtx_code code;

  if (PRINT_OPERAND_PUNCT_VALID_P (letter))
    {
      switch (letter)
	{
	case '?':
	  if (mips_branch_likely)
	    putc ('l', file);
	  break;

	case '@':
	  fputs (reg_names [GP_REG_FIRST + 1], file);
	  break;

	case '.':
	  fputs (reg_names [GP_REG_FIRST + 0], file);
	  break;

	case '^':
	  fputs (reg_names [GP_REG_FIRST + 25], file);
	  break;

	case '#':
	  if (set_noreorder != 0)
	    fputs ("\n\tnop", file);
	  else if (TARGET_STATS)
	    fputs ("\n\t#nop", file);
	  break;

	case '$':
	  fputs (reg_names[STACK_POINTER_REGNUM], file);
	  break;

	case '+':
	  fputs (reg_names[GP_REG_FIRST + 28], file);
	  break;

	case '&':
	  if (final_sequence != 0 && set_noreorder++ == 0)
	    fputs (".set\tnoreorder\n\t", file);
	  break;

	case '*':
	  if (final_sequence != 0)
	    {
	      if (set_noreorder++ == 0)
		fputs (".set\tnoreorder\n\t", file);

	      if (set_nomacro++ == 0)
		fputs (".set\tnomacro\n\t", file);
	    }
	  break;

	case '!':
	  if (final_sequence != 0 && set_nomacro++ == 0)
	    fputs ("\n\t.set\tnomacro", file);
	  break;

	case '(':
	  if (set_noreorder++ == 0)
	    fputs (".set\tnoreorder\n\t", file);
	  break;

	case ')':
	  if (set_noreorder == 0)
	    error ("internal error: %%) found without a %%( in assembler pattern");

	  else if (--set_noreorder == 0)
	    fputs ("\n\t.set\treorder", file);

	  break;

	case '[':
	  if (set_noat++ == 0)
	    fputs (".set\tnoat\n\t", file);
	  break;

	case ']':
	  if (set_noat == 0)
	    error ("internal error: %%] found without a %%[ in assembler pattern");
	  else if (--set_noat == 0)
	    fputs ("\n\t.set\tat", file);

	  break;

	case '<':
	  if (set_nomacro++ == 0)
	    fputs (".set\tnomacro\n\t", file);
	  break;

	case '>':
	  if (set_nomacro == 0)
	    error ("internal error: %%> found without a %%< in assembler pattern");
	  else if (--set_nomacro == 0)
	    fputs ("\n\t.set\tmacro", file);

	  break;

	case '{':
	  if (set_volatile++ == 0)
	    fprintf (file, "%s.set\tvolatile\n\t", "#");
	  break;

	case '}':
	  if (set_volatile == 0)
	    error ("internal error: %%} found without a %%{ in assembler pattern");
	  else if (--set_volatile == 0)
	    fprintf (file, "\n\t%s.set\tnovolatile", "#");

	  break;

	case '~':
	  {
	    if (align_labels_log > 0)
	      ASM_OUTPUT_ALIGN (file, align_labels_log);
	  }
	break;

	default:
	  error ("PRINT_OPERAND: unknown punctuation '%c'", letter);
	  break;
	}

      return;
    }

  if (! op)
    {
      error ("PRINT_OPERAND null pointer");
      return;
    }

  code = GET_CODE (op);

  if (code == SIGN_EXTEND || code == ZERO_EXTEND)
    op = XEXP (op, 0), code = GET_CODE (op);

  if (letter == 'C')
    switch (code)
      {
      case EQ:	fputs ("eq",  file); break;
      case NE:	fputs ("ne",  file); break;
      case GT:	fputs ("gt",  file); break;
      case GE:	fputs ("ge",  file); break;
      case LT:	fputs ("lt",  file); break;
      case LE:	fputs ("le",  file); break;
      case GTU: fputs ("gtu", file); break;
      case GEU: fputs ("geu", file); break;
      case LTU: fputs ("ltu", file); break;
      case LEU: fputs ("leu", file); break;
      default:
	abort_with_insn (op, "PRINT_OPERAND, invalid insn for %%C");
      }

  else if (letter == 'N')
    switch (code)
      {
      case EQ:	fputs ("ne",  file); break;
      case NE:	fputs ("eq",  file); break;
      case GT:	fputs ("le",  file); break;
      case GE:	fputs ("lt",  file); break;
      case LT:	fputs ("ge",  file); break;
      case LE:	fputs ("gt",  file); break;
      case GTU: fputs ("leu", file); break;
      case GEU: fputs ("ltu", file); break;
      case LTU: fputs ("geu", file); break;
      case LEU: fputs ("gtu", file); break;
      default:
	abort_with_insn (op, "PRINT_OPERAND, invalid insn for %%N");
      }

  else if (letter == 'F')
    switch (code)
      {
      case EQ: fputs ("c1f", file); break;
      case NE: fputs ("c1t", file); break;
      default:
	abort_with_insn (op, "PRINT_OPERAND, invalid insn for %%F");
      }

  else if (letter == 'W')
    switch (code)
      {
      case EQ: fputs ("c1t", file); break;
      case NE: fputs ("c1f", file); break;
      default:
	abort_with_insn (op, "PRINT_OPERAND, invalid insn for %%W");
      }

  else if (letter == 'S')
    {
      char buffer[100];

      ASM_GENERATE_INTERNAL_LABEL (buffer, "LS", CODE_LABEL_NUMBER (op));
      assemble_name (file, buffer);
    }

  else if (letter == 'G'
	   && (op == CONST0_RTX (SFmode) || op == CONST1_RTX (SFmode)))
    fputs (reg_names[VU_REG_FIRST], file);

  else if (letter == 'f' || letter == 'R')
    {
      int regno = -1;

      if (op == CONST0_RTX (SFmode))
	putc ('x', file);
      else if (op == CONST1_RTX (SFmode))
	putc ('w', file);
      else if (register_operand (op, VOIDmode))
	regno = true_regnum (op);

      if (regno == VUQ_REGNUM)
	putc ('q', file);
      else if (regno == VUI_REGNUM)
	putc ('i', file);
      else if (regno == VUACC_REGNUM)
	putc ('a', file);
      else if (letter == 'f' && VU_REG_P (regno))
	putc ('x', file);
    }

  else if (letter == 'H')
    {
      if (code == REG
	  && (REGNO (op) == HI1_REGNUM || REGNO (op) == LO1_REGNUM))
	putc ('1', file);
    }
  /* These print the same for every operand.  */
  else if (letter == 'U')
    ;
  else if (letter == 'Z')
    output_operand_lossage ("invalid use of %%Z");

  else if (letter == 'z' && op == CONST0_RTX (GET_MODE (op)))
    fputs (reg_names[GP_REG_FIRST], file);

  else if (code == REG || code == SUBREG)
    {
      register int regnum;

      if (code == REG)
	regnum = REGNO (op);
      else
	regnum = true_regnum (op);

      if (letter == 'M'
	  || letter == 'D')
	regnum++;

      fprintf (file, "%s", reg_names[regnum]);
    }

  else if (code == MEM)
    {
      if (letter == 'D')
	output_address (plus_constant (XEXP (op, 0), 4));
      else
	output_address (XEXP (op, 0));
    }

  else if (code == CONST_DOUBLE
	   && GET_MODE_CLASS (GET_MODE (op)) == MODE_FLOAT)
    {
      REAL_VALUE_TYPE d;
      char s[30];

      REAL_VALUE_FROM_CONST_DOUBLE (d, op);
      REAL_VALUE_TO_DECIMAL (d, "%.20e", s);
      fprintf (file, s);
    }

  else if (letter == 'v' || letter == 'u')
    mips_print_vu0_fields (file, op, letter);

  else if (letter == 'x' && GET_CODE (op) == CONST_INT)
    fprintf (file, HOST_WIDE_INT_PRINT_HEX, 0xffff & INTVAL(op));

  else if (letter == 'X' && GET_CODE(op) == CONST_INT)
    fprintf (file, HOST_WIDE_INT_PRINT_HEX, INTVAL (op));

  else if (letter == 'd' && GET_CODE(op) == CONST_INT)
    fprintf (file, HOST_WIDE_INT_PRINT_DEC, (INTVAL(op)));

  else if (letter == 'd' || letter == 'x' || letter == 'X')
    output_operand_lossage ("invalid use of %%d, %%x, or %%X");

  else if (letter == 'B')
    fputs (code == EQ ? "z" : "n", file);
  else if (letter == 'b')
    fputs (code == EQ ? "n" : "z", file);
  else if (letter == 'T')
    fputs (code == EQ ? "f" : "t", file);
  else if (letter == 't')
    fputs (code == EQ ? "t" : "f", file);

  else output_addr_const (file, op);
}

/* A C compound statement to output to stdio stream STREAM the
   assembler syntax for an instruction operand that is a memory
   reference whose address is ADDR.  ADDR is an RTL expression.

   On some machines, the syntax for a symbolic address depends on
   the section that the address refers to.  On these machines,
   define the macro `ENCODE_SECTION_INFO' to store the information
   into the `symbol_ref', and then check for it here.  */

void
print_operand_address (file, addr)
     FILE *file;
     rtx addr;
{
  if (!addr)
    error ("PRINT_OPERAND_ADDRESS, null pointer");

  else
    switch (GET_CODE (addr))
      {
      case REG:
	if (REGNO (addr) == ARG_POINTER_REGNUM)
	  abort_with_insn (addr, "arg pointer not eliminated");

	fprintf (file, "0(%s)", reg_names [REGNO (addr)]);
	break;

      case LO_SUM:
	{
	  register rtx arg0 = XEXP (addr, 0);
	  register rtx arg1 = XEXP (addr, 1);

	  if (! mips_split_addresses)
	    abort_with_insn (addr, "PRINT_OPERAND_ADDRESS, Spurious LO_SUM");

	  if (GET_CODE (arg0) != REG)
	    abort_with_insn (addr,
			     "PRINT_OPERAND_ADDRESS, LO_SUM with #1 not REG");

	  fprintf (file, "%%lo(");
	  print_operand_address (file, arg1);
	  fprintf (file, ")(%s)", reg_names [REGNO (arg0)]);
	}
	break;

      case PLUS:
	{
	  register rtx reg = 0;
	  register rtx offset = 0;
	  register rtx arg0 = XEXP (addr, 0);
	  register rtx arg1 = XEXP (addr, 1);

	  if (GET_CODE (arg0) == REG)
	    {
	      reg = arg0;
	      offset = arg1;
	      if (GET_CODE (offset) == REG)
		abort_with_insn (addr, "PRINT_OPERAND_ADDRESS, 2 regs");
	    }

	  else if (GET_CODE (arg1) == REG)
	      reg = arg1, offset = arg0;
	  else if (CONSTANT_P (arg0) && CONSTANT_P (arg1))
	    {
	      output_addr_const (file, addr);
	      break;
	    }
	  else
	    abort_with_insn (addr, "PRINT_OPERAND_ADDRESS, no regs");

	  if (! CONSTANT_P (offset))
	    abort_with_insn (addr, "PRINT_OPERAND_ADDRESS, invalid insn #2");

	  if (REGNO (reg) == ARG_POINTER_REGNUM)
	    abort_with_insn (addr, "arg pointer not eliminated");

	  output_addr_const (file, offset);
	  fprintf (file, "(%s)", reg_names [REGNO (reg)]);
	}
	break;

      case LABEL_REF:
      case SYMBOL_REF:
      case CONST_INT:
      case CONST:
	output_addr_const (file, addr);
	break;

      default:
	abort_with_insn (addr, "PRINT_OPERAND_ADDRESS, invalid insn #1");
	break;
    }
}

/* Target hook for assembling integer objects.  It appears that the Irix
   6 assembler can't handle 64-bit decimal integers, so avoid printing
   such an integer here.  */

static bool
mips_assemble_integer (x, size, aligned_p)
     rtx x;
     unsigned int size;
     int aligned_p;
{
  if (size == 8 && aligned_p)
    {
      fputs ("\t.dword\t", asm_out_file);
      if (HOST_BITS_PER_WIDE_INT < 64 || GET_CODE (x) != CONST_INT)
	output_addr_const (asm_out_file, x);
      else
	print_operand (asm_out_file, x, 'X');
      fputc ('\n', asm_out_file);
      return true;
    }
  return default_assemble_integer (x, size, aligned_p);
}

/* Emit a new filename to a stream.  If this is MIPS ECOFF, watch out
   for .file's that start within a function.  If we are smuggling stabs, try to
   put out a MIPS ECOFF file and a stab.  */

void
mips_output_filename (stream, name)
     FILE *stream;
     const char *name;
{
  static int first_time = 1;
  char ltext_label_name[100];

  /* With DWARF 2, dwarf2out.c outputs the ".file" directives.  */
  if (write_symbols == DWARF2_DEBUG)
    return;

  if (first_time)
    {
      first_time = 0;
      SET_FILE_NUMBER ();
      current_function_file = name;
      ASM_OUTPUT_FILENAME (stream, num_source_filenames, name);
      /* This tells mips-tfile that stabs will follow.  */
    }

  else if (write_symbols == DBX_DEBUG)
    {
      ASM_GENERATE_INTERNAL_LABEL (ltext_label_name, "Ltext", 0);
      fprintf (stream, "%s", ASM_STABS_OP);
      output_quoted_string (stream, name);
      fprintf (stream, ",%d,0,0,%s\n", N_SOL, &ltext_label_name[1]);
    }

  else if (name != current_function_file
      && strcmp (name, current_function_file) != 0)
    {
      SET_FILE_NUMBER ();
      current_function_file = name;
      ASM_OUTPUT_FILENAME (stream, num_source_filenames, name);
    }
}

/* Emit a linenumber.  For encapsulated stabs, we need to put out a stab
   as well as a .loc, since it is possible that MIPS ECOFF might not be
   able to represent the location for inlines that come from a different
   file.  */

void
mips_output_lineno (stream, line)
     FILE *stream;
     int line;
{
  if (write_symbols == DBX_DEBUG)
    {
      ++sym_lineno;
      fprintf (stream, "%sLM%d:\n%s%d,0,%d,%sLM%d\n",
	       LOCAL_LABEL_PREFIX, sym_lineno, ASM_STABN_OP, N_SLINE, line,
	       LOCAL_LABEL_PREFIX, sym_lineno);
    }
  else
    {
      fprintf (stream, "\n\t%s.loc\t%d %d\n",
	       (ignore_line_number) ? "#" : "",
	       num_source_filenames, line);

    }
}

/* Output an ASCII string, in a space-saving way.  */

void
mips_output_ascii (stream, string_param, len)
     FILE *stream;
     const char *string_param;
     size_t len;
{
  size_t i;
  int cur_pos = 17;
  register const unsigned char *string =
    (const unsigned char *)string_param;

  fprintf (stream, "\t.ascii\t\"");
  for (i = 0; i < len; i++)
    {
      register int c = string[i];

      switch (c)
	{
	case '\"':
	case '\\':
	  putc ('\\', stream);
	  putc (c, stream);
	  cur_pos += 2;
	  break;

	case TARGET_NEWLINE:
	  fputs ("\\n", stream);
	  if (i+1 < len
	      && (((c = string[i+1]) >= '\040' && c <= '~')
		  || c == TARGET_TAB))
	    cur_pos = 32767;		/* break right here */
	  else
	    cur_pos += 2;
	  break;

	case TARGET_TAB:
	  fputs ("\\t", stream);
	  cur_pos += 2;
	  break;

	case TARGET_FF:
	  fputs ("\\f", stream);
	  cur_pos += 2;
	  break;

	case TARGET_BS:
	  fputs ("\\b", stream);
	  cur_pos += 2;
	  break;

	case TARGET_CR:
	  fputs ("\\r", stream);
	  cur_pos += 2;
	  break;

	default:
	  if (c >= ' ' && c < 0177)
	    {
	      putc (c, stream);
	      cur_pos++;
	    }
	  else
	    {
	      fprintf (stream, "\\%03o", c);
	      cur_pos += 4;
	    }
	}

      if (cur_pos > 72 && i+1 < len)
	{
	  cur_pos = 17;
	  fprintf (stream, "\"\n\t.ascii\t\"");
	}
    }
  fprintf (stream, "\"\n");
}

/* Generate the call that records the entry of the current function for
   profiling, with the addresses of the function and of the call to it.
   Nothing in the program calls main.  */

void
mips_profile_hook ()
{
  rtx entry, caller;

  if (MAIN_NAME_P (DECL_NAME (current_function_decl)))
    return;

  entry = gen_reg_rtx (Pmode);
  caller = gen_reg_rtx (Pmode);
  emit_insn (gen_call_address (caller));
  entry = force_operand (XEXP (DECL_RTL (current_function_decl), 0), entry);
  emit_library_call (gen_rtx_SYMBOL_REF (Pmode, "sce_prof_record_calledge"),
		     LCT_NORMAL, VOIDmode, 2, entry, Pmode, caller, Pmode);
}

/* Output at beginning of assembler file.  */

void
mips_asm_file_start (stream)
     FILE *stream;
{
  ASM_OUTPUT_SOURCE_FILENAME (stream, main_input_filename);

  /* Generate a special section to describe the ABI switches used to
     produce the resultant binary.  GDB needs this information in order to
     be able to correctly debug these binaries.  See the function
     mips_gdbarch_init() in gdb/mips-tdep.c.

     Note - we use fprintf directly rather than called named_section()
     because in this way we can avoid creating an allocated section.  We
     do not want this section to take up any space in the running
     executable.  */
  fprintf (stream, "\t.section .mdebug.eabi64\n");

  /* Restore the default section.  */
  fprintf (stream, "\t.previous\n");

  asm_out_text_file = stream;

  if (flag_verbose_asm)
    fprintf (stream, "\n%s -G value = %d, Arch = %s, ISA = %d\n",
	     ASM_COMMENT_START,
	     mips_section_threshold, mips_arch_string, mips_isa);
}

/* Emit either a label, .comm, or .lcomm directive, and mark that the symbol
   is used, so that we don't emit an .extern for it in mips_asm_file_end.  */

void
mips_declare_object (stream, name, init_string, final_string, size)
     FILE *stream;
     const char *name;
     const char *init_string;
     const char *final_string;
     int size;
{
  fputs (init_string, stream);		/* "", "\t.comm\t", or "\t.lcomm\t" */
  assemble_name (stream, name);
  fprintf (stream, final_string, size);	/* ":\n", ",%u\n", ",%u\n" */

  if (TARGET_GP_OPT)
    {
      tree name_tree = get_identifier (name);
      TREE_ASM_WRITTEN (name_tree) = 1;
    }
}

/* The mode in which each general register of the mask that
   mips_ti_register_mask returned is saved.  */
static enum machine_mode mips_ti_modes[GP_REG_NUM];

/* The mask of the general registers that are reload registers for 128-bit
   values, and their modes.  */
static long mips_ti_reload_mask;
static enum machine_mode mips_ti_reload_modes[GP_REG_NUM];

/* Implement SELECTED_RELOAD_REGS.  Set mips_ti_reload_mask.  The insns that
   set these registers are not made yet when the frame size is needed.  */

void
mips_selected_reload_regs (chain)
     struct insn_chain *chain;
{
  int i;

  mips_ti_reload_mask = 0;
  for (; chain != 0; chain = chain->next_need_reload)
    for (i = 0; i < chain->n_reloads; i++)
      {
	int regno = chain->rld[i].regno;

	if (regno >= 0
	    && GP_REG_P (regno)
	    && MODE_IN_ONE_GP_REG_P (chain->rld[i].mode)
	    && GET_MODE_SIZE (chain->rld[i].mode) == GET_MODE_SIZE (TImode))
	  {
	    mips_ti_reload_mask |= 1L << (regno - GP_REG_FIRST);
	    mips_ti_reload_modes[regno - GP_REG_FIRST] = chain->rld[i].mode;
	  }
      }
}

/* Subroutine of mips_ti_register_mask.  X is SET or CLOBBER in an insn; ASM_P
   is nonzero for asm.  Note a general register that X sets in a 128-bit mode
   in MASKP.  An asm that clobbers a register may use all of it.  */

static void
mips_note_ti_register (x, asm_p, maskp)
     rtx x;
     int asm_p;
     long *maskp;
{
  rtx reg;
  long bit;

  if (GET_CODE (x) != SET && GET_CODE (x) != CLOBBER)
    return;

  reg = GET_CODE (x) == SET ? SET_DEST (x) : XEXP (x, 0);

  /* During reload a register may still be in a SUBREG.  */
  if (GET_CODE (reg) == SUBREG
      && GET_MODE_SIZE (GET_MODE (reg)) == GET_MODE_SIZE (TImode))
    reg = SUBREG_REG (reg);
  if (GET_CODE (reg) != REG || ! GP_REG_P (REGNO (reg))
      || REGNO (reg) == GP_REG_FIRST + 31)
    return;

  bit = 1L << (REGNO (reg) - GP_REG_FIRST);

  if (GET_CODE (x) == CLOBBER && asm_p)
    mips_ti_modes[REGNO (reg) - GP_REG_FIRST] = TImode;
  else if (GET_MODE_SIZE (GET_MODE (reg)) == GET_MODE_SIZE (TImode)
	   && HARD_REGNO_NREGS (REGNO (reg), GET_MODE (reg)) == 1)
    {
      if (! (*maskp & bit))
	mips_ti_modes[REGNO (reg) - GP_REG_FIRST] = GET_MODE (reg);
    }
  else
    return;

  *maskp |= bit;
}

/* Return the mask of the general registers that hold 128-bit values, and set
   mips_ti_modes.  All of them may if the function has a nonlocal label,
   except for the return address.  */

static long
mips_ti_register_mask ()
{
  long mask = 0;
  rtx insn;
  int i;

  if (current_function_has_nonlocal_label)
    {
      for (i = 0; i < GP_REG_NUM; i++)
	mips_ti_modes[i] = TImode;
      return ~(1L << (GP_REG_LAST - GP_REG_FIRST));
    }

  /* The prologue is made in a sequence.  */
  push_topmost_sequence ();
  insn = get_insns ();
  pop_topmost_sequence ();

  for (; insn; insn = NEXT_INSN (insn))
    if (GET_CODE (insn) == INSN)
      {
	rtx pat = PATTERN (insn);

	if (GET_CODE (pat) == PARALLEL)
	  {
	    int asm_p = asm_noperands (pat) >= 0;

	    for (i = 0; i < XVECLEN (pat, 0); i++)
	      mips_note_ti_register (XVECEXP (pat, 0, i), asm_p, &mask);
	  }
	else
	  mips_note_ti_register (pat, 0, &mask);
      }

  for (i = 0; i < GP_REG_NUM; i++)
    if (mips_ti_reload_mask & ~mask & (1L << i))
      mips_ti_modes[i] = mips_ti_reload_modes[i];

  return mask | mips_ti_reload_mask;
}

/* Return the bytes needed to compute the frame pointer from the current
   stack pointer.

   The stack frame looks like this, from the stack pointer up: the outgoing
   arguments, the local variables, the saved general registers in ascending
   order with a doubleword for each (a quadword for all of them if one holds
   a 16-byte value), the saved floating point registers and, in a function
   with variable arguments, the unnamed argument registers.  */

HOST_WIDE_INT
compute_frame_size (size)
     HOST_WIDE_INT size;	/* # of var. bytes allocated */
{
  unsigned int regno;
  HOST_WIDE_INT total_size;	/* # bytes that the entire frame takes up */
  HOST_WIDE_INT var_size;	/* # bytes that variables take up */
  HOST_WIDE_INT args_size;	/* # bytes that outgoing arguments take up */
  HOST_WIDE_INT gp_reg_size;	/* # bytes needed to store gp regs */
  HOST_WIDE_INT fp_reg_size;	/* # bytes needed to store fp regs */
  long mask;			/* mask of saved gp registers */
  long fmask;			/* mask of saved fp registers */
  long ti_mask;			/* mask of gp registers saved in TImode */
  int num_gp;			/* # of saved gp registers */

  gp_reg_size = 0;
  fp_reg_size = 0;
  mask = 0;
  fmask	= 0;
  ti_mask = mips_ti_register_mask ();
  num_gp = 0;
  var_size = MIPS_STACK_ALIGN (size);
  args_size = MIPS_STACK_ALIGN (current_function_outgoing_args_size);

  /* The MIPS 3.0 linker does not like functions that dynamically
     allocate the stack and have 0 for STACK_DYNAMIC_OFFSET, since it
     looks like we are trying to create a second frame pointer to the
     function, so allocate some stack space to make it happy.  */

  if (args_size == 0 && current_function_calls_alloca)
    args_size = 4 * UNITS_PER_WORD;

  total_size = var_size + args_size;

  /* Calculate space needed for gp registers.  */
  for (regno = GP_REG_FIRST; regno <= GP_REG_LAST; regno++)
    {
      if (MUST_SAVE_REGISTER (regno))
	{
	  long bit = 1L << (regno - GP_REG_FIRST);

	  gp_reg_size += GET_MODE_SIZE (ti_mask & bit ? TImode : gpr_mode);
	  mask |= bit;
	  num_gp++;
	}
    }
  ti_mask &= mask;

  /* We need to restore these for the handler.  */
  if (current_function_calls_eh_return)
    {
      unsigned int i;
      for (i = 0; ; ++i)
	{
	  regno = EH_RETURN_DATA_REGNO (i);
	  if (regno == INVALID_REGNUM)
	    break;
	  gp_reg_size += GET_MODE_SIZE (gpr_mode);
	  mask |= 1L << (regno - GP_REG_FIRST);
	  num_gp++;
	}
    }

  /* Calculate space needed for fp registers.  This loop must iterate over
     the same space as its companion in save_restore_insns.  */
  for (regno = FP_REG_FIRST; regno <= FP_REG_LAST; regno++)
    {
      if (regs_ever_live[regno] && !call_used_regs[regno])
	{
	  fp_reg_size += UNITS_PER_FPREG;
	  fmask |= 1L << (regno - FP_REG_FIRST);
	}
    }

  total_size += MIPS_STACK_ALIGN (gp_reg_size + fp_reg_size);

  /* Add in space reserved on the stack by the callee for storing arguments
     passed in registers.  */
  total_size += MIPS_STACK_ALIGN (current_function_pretend_args_size);

  /* Save other computed information.  */
  current_frame_info.total_size = total_size;
  current_frame_info.var_size = var_size;
  current_frame_info.args_size = args_size;
  current_frame_info.extra_size = 0;
  current_frame_info.gp_reg_size = gp_reg_size;
  current_frame_info.fp_reg_size = fp_reg_size;
  current_frame_info.mask = mask;
  current_frame_info.fmask = fmask;
  current_frame_info.ti_mask = ti_mask;
  current_frame_info.initialized = reload_completed;
  current_frame_info.num_gp = num_gp;
  current_frame_info.num_fp = fp_reg_size / UNITS_PER_FPREG;

  if (mask)
    {
      unsigned long offset = (args_size + var_size
			      + gp_reg_size
			      - GET_MODE_SIZE (mask == ti_mask
					       ? TImode : gpr_mode));
      current_frame_info.gp_sp_offset = offset;
      current_frame_info.gp_save_offset = offset - total_size;
    }
  else
    {
      current_frame_info.gp_sp_offset = 0;
      current_frame_info.gp_save_offset = 0;
    }

  if (fmask)
    {
      unsigned long offset = (args_size + var_size + gp_reg_size
			      + fp_reg_size - UNITS_PER_FPREG);
      current_frame_info.fp_sp_offset = offset;
      current_frame_info.fp_save_offset = offset - total_size;
    }
  else
    {
      current_frame_info.fp_sp_offset = 0;
      current_frame_info.fp_save_offset = 0;
    }

  /* Ok, we're done.  */
  return total_size;
}

#define BITSET_P(VALUE,BIT) (((VALUE) & (1L << (BIT))) != 0)

/* Emit instructions to load the value (SP + OFFSET) into MIPS_TEMP2_REGNUM
   and return an rtl expression for the register.

   This function is a subroutine of save_restore_insns.  It is used when
   OFFSET is too large to add in a single instruction.  */

static rtx
mips_add_large_offset_to_sp (offset)
     HOST_WIDE_INT offset;
{
  rtx reg = gen_rtx_REG (Pmode, MIPS_TEMP2_REGNUM);
  rtx offset_rtx = GEN_INT (offset);

  emit_move_insn (reg, offset_rtx);
  emit_insn (gen_addsi3 (reg, reg, stack_pointer_rtx));
  return reg;
}

/* Make INSN frame related and note that it performs the frame-related
   operation DWARF_PATTERN.  */

static void
mips_annotate_frame_insn (insn, dwarf_pattern)
     rtx insn, dwarf_pattern;
{
  RTX_FRAME_RELATED_P (insn) = 1;
  REG_NOTES (insn) = alloc_EXPR_LIST (REG_FRAME_RELATED_EXPR,
				      dwarf_pattern,
				      REG_NOTES (insn));
}

/* Return a frame-related rtx that stores register REGNO at (SP + OFFSET).
   The expression should only be used to store single registers.  */

static rtx
mips_frame_set (mode, regno, offset)
     enum machine_mode mode;
     int regno;
     int offset;
{
  rtx address = plus_constant (stack_pointer_rtx, offset);
  rtx set = gen_rtx_SET (mode,
			 gen_rtx_MEM (mode, address),
			 gen_rtx_REG (mode, regno));
  RTX_FRAME_RELATED_P (set) = 1;
  return set;
}

/* Emit a move instruction that stores REG in MEM.  Make the instruction
   frame related and note that it stores REG at (SP + OFFSET).  This
   function may be asked to store an FPR pair.  */

static void
mips_emit_frame_related_store (mem, reg, offset)
     rtx mem;
     rtx reg;
     HOST_WIDE_INT offset;
{
  rtx dwarf_expr;

  /* The upper halves of 128-bit registers have their own column.  That of a
     vector is not described.  */
  if (GET_MODE (reg) == TImode)
    dwarf_expr
      = gen_rtx_PARALLEL (VOIDmode,
			  gen_rtvec (2,
				     mips_frame_set (DImode, REGNO (reg),
						     offset),
				     mips_frame_set (DImode,
						     REGNO (reg) + 144,
						     offset
						     + UNITS_PER_WORD)));
  else
    dwarf_expr = mips_frame_set (GET_MODE (reg), REGNO (reg), offset);

  mips_annotate_frame_insn (emit_move_insn (mem, reg), dwarf_expr);
}

/* Emit the insns to save the registers of the frame, for STORE_P, or to
   restore them.

   Other parts of the code assume that MIPS_TEMP1_REGNUM (aka large_reg)
   is not modified within save_restore_insns.  */

static void
save_restore_insns (store_p, large_reg, large_offset)
     int store_p;	/* true if this is prologue */
     rtx large_reg;	/* register holding large offset constant or NULL */
     long large_offset;	/* large constant offset value */
{
  long mask = current_frame_info.mask;
  long fmask = current_frame_info.fmask;
  int regno;
  rtx base_reg_rtx;
  HOST_WIDE_INT base_offset;
  HOST_WIDE_INT start_offset;
  HOST_WIDE_INT end_offset;
  HOST_WIDE_INT ti_offset;
  HOST_WIDE_INT di_offset;
  HOST_WIDE_INT fp_offset;

  if (frame_pointer_needed
      && ! BITSET_P (mask, HARD_FRAME_POINTER_REGNUM - GP_REG_FIRST))
    abort ();

  if (mask == 0 && fmask == 0)
    return;

  /* Pick which pointer to use as a base register.  For small frames, just
     use the stack pointer.  Otherwise use a temporary register, which
     holds the top of the frame in the epilogue.  The prologue points it to
     the first general register and to the last floating point register.  */

  start_offset = current_frame_info.var_size + current_frame_info.args_size;
  end_offset = (start_offset + current_frame_info.gp_reg_size
		+ current_frame_info.fp_reg_size);

  base_reg_rtx = stack_pointer_rtx;
  base_offset = 0;

  if (end_offset > 32768)
    {
      if (large_reg != 0)
	{
	  base_reg_rtx = gen_rtx_REG (Pmode, MIPS_TEMP2_REGNUM);
	  base_offset = large_offset;
	  emit_insn (gen_addsi3 (base_reg_rtx, large_reg, stack_pointer_rtx));
	}
      else if (mask)
	{
	  base_offset = start_offset;
	  base_reg_rtx = mips_add_large_offset_to_sp (base_offset);
	}
    }

  /* Save the general registers in ascending order.  Those that hold 128-bit
     values are at the bottom of the register save area.  */
  ti_offset = start_offset;
  di_offset = start_offset;
  for (regno = GP_REG_FIRST; regno <= GP_REG_LAST; regno++)
    if (BITSET_P (current_frame_info.ti_mask, regno - GP_REG_FIRST))
      di_offset += GET_MODE_SIZE (TImode);

  for (regno = GP_REG_FIRST; regno <= GP_REG_LAST; regno++)
    if (BITSET_P (mask, regno - GP_REG_FIRST))
      {
	int ti_p = BITSET_P (current_frame_info.ti_mask, regno - GP_REG_FIRST);
	enum machine_mode mode
	  = ti_p ? mips_ti_modes[regno - GP_REG_FIRST] : gpr_mode;
	HOST_WIDE_INT offset = ti_p ? ti_offset : di_offset;
	rtx reg_rtx = gen_rtx_REG (mode, regno);
	rtx mem_rtx = gen_rtx_MEM (mode,
				   gen_rtx_PLUS (Pmode, base_reg_rtx,
						 GEN_INT (offset
							  - base_offset)));

	if (! current_function_calls_eh_return)
	  RTX_UNCHANGING_P (mem_rtx) = 1;

	if (store_p)
	  mips_emit_frame_related_store (mem_rtx, reg_rtx, offset);
	else
	  emit_move_insn (reg_rtx, mem_rtx);

	if (ti_p)
	  ti_offset += GET_MODE_SIZE (mode);
	else
	  di_offset += GET_MODE_SIZE (mode);
      }

  /* Save the floating point registers in descending order.  */
  if (fmask)
    {
      fp_offset = current_frame_info.fp_sp_offset;

      if (end_offset > 32768 && large_reg == 0)
	{
	  base_offset = fp_offset;
	  base_reg_rtx = mips_add_large_offset_to_sp (base_offset);
	}

      /* This loop must iterate over the same space as its companion in
	 compute_frame_size.  */
      for (regno = FP_REG_LAST; regno >= FP_REG_FIRST; regno--)
	if (BITSET_P (fmask, regno - FP_REG_FIRST))
	  {
	    rtx reg_rtx = gen_rtx_REG (SFmode, regno);
	    rtx mem_rtx = gen_rtx_MEM (SFmode,
				       gen_rtx_PLUS (Pmode, base_reg_rtx,
						     GEN_INT (fp_offset
							      - base_offset)));
	    if (! current_function_calls_eh_return)
	      RTX_UNCHANGING_P (mem_rtx) = 1;

	    if (store_p)
	      mips_emit_frame_related_store (mem_rtx, reg_rtx, fp_offset);
	    else
	      emit_move_insn (reg_rtx, mem_rtx);

	    fp_offset -= UNITS_PER_FPREG;
	  }
    }
}

/* Set up the stack and frame (if desired) for the function.  */

static void
mips_output_function_prologue (file, size)
     FILE *file;
     HOST_WIDE_INT size ATTRIBUTE_UNUSED;
{
  const char *fnname;
  HOST_WIDE_INT tsize = current_frame_info.total_size;

  ASM_OUTPUT_SOURCE_FILENAME (file, DECL_SOURCE_FILE (current_function_decl));

  if (debug_info_level != DINFO_LEVEL_TERSE && write_symbols == SDB_DEBUG)
    ASM_OUTPUT_SOURCE_LINE (file, DECL_SOURCE_LINE (current_function_decl));

  inside_function = 1;

  /* Get the function name the same way that toplev.c does before calling
     assemble_start_function.  This is needed so that the name used here
     exactly matches the name used in ASM_DECLARE_FUNCTION_NAME.  */
  fnname = XSTR (XEXP (DECL_RTL (current_function_decl), 0), 0);

  if (!flag_inhibit_size_directive)
    {
      fputs ("\t.ent\t", file);
      assemble_name (file, fnname);
      fputs ("\n", file);
    }

  assemble_name (file, fnname);
  fputs (":\n", file);

  if (!flag_inhibit_size_directive)
    {
      /* .frame FRAMEREG, FRAMESIZE, RETREG */
      fprintf (file,
	       "\t.frame\t%s,%ld,%s\t\t# vars= %ld, regs= %d/%d, args= %d, extra= %ld\n",
	       (reg_names[(frame_pointer_needed)
			  ? HARD_FRAME_POINTER_REGNUM : STACK_POINTER_REGNUM]),
	        (long) tsize,
	       reg_names[GP_REG_FIRST + 31],
	       current_frame_info.var_size,
	       current_frame_info.num_gp,
	       current_frame_info.num_fp,
	       current_function_outgoing_args_size,
	       current_frame_info.extra_size);

      /* .mask MASK, GPOFFSET; .fmask FPOFFSET */
      fprintf (file, "\t.mask\t0x%08lx,%ld\n\t.fmask\t0x%08lx,%ld\n",
	       current_frame_info.mask,
	       current_frame_info.gp_save_offset,
	       current_frame_info.fmask,
	       current_frame_info.fp_save_offset);

      /* Require:
	 OLD_SP == *FRAMEREG + FRAMESIZE => can find old_sp from nominated FP reg.
	 HIGHEST_GP_SAVED == *FRAMEREG + FRAMESIZE + GPOFFSET => can find saved regs.  */
    }
}

/* Return nonzero if *PX is a register that FRAME_ADDRESS_REG_P holds for.
   Called via for_each_rtx.  */

static int
mips_frame_address_reg (px, data)
     rtx *px;
     void *data ATTRIBUTE_UNUSED;
{
  return *px && GET_CODE (*px) == REG && FRAME_ADDRESS_REG_P (*px);
}

/* Replace *PX, if it is a register that FRAME_ADDRESS_REG_P holds for or
   its sum with a constant, by its value in terms of the stack or frame
   pointer.  Called via for_each_rtx.  */

static int
mips_replace_frame_address (px, data)
     rtx *px;
     void *data ATTRIBUTE_UNUSED;
{
  rtx reg = *px;
  HOST_WIDE_INT offset = 0;

  if (reg && GET_CODE (reg) == PLUS && GET_CODE (XEXP (reg, 1)) == CONST_INT)
    {
      offset = INTVAL (XEXP (reg, 1));
      reg = XEXP (reg, 0);
    }

  if (! mips_frame_address_reg (&reg, NULL))
    return 0;

  offset += (REGNO (reg) == ARG_POINTER_REGNUM
	     ? current_frame_info.total_size
	     : current_frame_info.gp_sp_offset);

  *px = gen_rtx_PLUS (Pmode,
		      frame_pointer_needed
		      ? hard_frame_pointer_rtx : stack_pointer_rtx,
		      GEN_INT (offset));
  return -1;
}

/* Replace the registers that FRAME_ADDRESS_REG_P holds for in all insns
   of the function and in the locations of its parameters, now that the
   layout of the frame is known.  */

static void
mips_replace_frame_addresses ()
{
  rtx insn, set, sum;
  tree parm;

  /* The prologue is generated in a sequence of its own.  */
  push_topmost_sequence ();

  for (insn = get_insns (); insn; insn = NEXT_INSN (insn))
    if (INSN_P (insn)
	&& for_each_rtx (&PATTERN (insn), mips_frame_address_reg, NULL))
      {
	/* The notes of the insn can share its rtl.  */
	PATTERN (insn) = copy_insn (PATTERN (insn));
	for_each_rtx (&PATTERN (insn), mips_replace_frame_address, NULL);
	INSN_CODE (insn) = -1;

	/* Add an offset that does not fit in the insn in two steps.  */
	set = PATTERN (insn);
	sum = GET_CODE (set) == SET ? SET_SRC (set) : NULL_RTX;
	if (sum && GET_CODE (sum) == PLUS
	    && GET_CODE (XEXP (sum, 1)) == CONST_INT
	    && ! SMALL_INT (XEXP (sum, 1)))
	  {
	    rtx dest = SET_DEST (set);

	    emit_insn_before (gen_rtx_SET (SImode, dest, XEXP (sum, 1)), insn);
	    PATTERN (insn)
	      = gen_rtx_SET (SImode, dest,
			     gen_rtx_PLUS (Pmode, dest, XEXP (sum, 0)));
	  }
      }

  pop_topmost_sequence ();

  for (parm = DECL_ARGUMENTS (current_function_decl); parm;
       parm = TREE_CHAIN (parm))
    {
      rtx home = copy_rtx (DECL_RTL (parm));
      rtx incoming = copy_rtx (DECL_INCOMING_RTL (parm));

      for_each_rtx (&home, mips_replace_frame_address, NULL);
      for_each_rtx (&incoming, mips_replace_frame_address, NULL);
      SET_DECL_RTL (parm, home);
      DECL_INCOMING_RTL (parm) = incoming;
    }
}

/* Expand the prologue into a bunch of separate insns.  */

void
mips_expand_prologue ()
{
  HOST_WIDE_INT tsize;

  /* The sequence of the prologue must not be empty.  */
  emit_note (NULL, NOTE_INSN_DELETED);

  tsize = compute_frame_size (get_frame_size ());
  mips_replace_frame_addresses ();

  if (tsize > 0)
    {
      rtx tsize_rtx = GEN_INT (tsize);
      rtx adjustment_rtx, insn, dwarf_pattern;

      if (tsize > 32767)
	{
	  adjustment_rtx = gen_rtx (REG, Pmode, MIPS_TEMP1_REGNUM);
	  emit_move_insn (adjustment_rtx, tsize_rtx);
	}
      else
	adjustment_rtx = tsize_rtx;

      insn = emit_insn (gen_subsi3 (stack_pointer_rtx, stack_pointer_rtx,
				    adjustment_rtx));

      dwarf_pattern = gen_rtx_SET (Pmode, stack_pointer_rtx,
				   plus_constant (stack_pointer_rtx, -tsize));

      mips_annotate_frame_insn (insn, dwarf_pattern);

      save_restore_insns (1, NULL_RTX, 0L);

      if (frame_pointer_needed)
	{
	  insn = emit_insn (gen_movsi (hard_frame_pointer_rtx,
				       stack_pointer_rtx));
	  RTX_FRAME_RELATED_P (insn) = 1;
	}
    }

  /* If we are profiling, make sure no instructions are scheduled before
     the call to mcount.  */

  if (current_function_profile)
    emit_insn (gen_blockage ());
}

/* Do any necessary cleanup after a function to restore stack, frame,
   and regs.  */

#define RA_MASK 0x80000000L	/* 1 << 31 */

static void
mips_output_function_epilogue (file, size)
     FILE *file ATTRIBUTE_UNUSED;
     HOST_WIDE_INT size ATTRIBUTE_UNUSED;
{
  const char *fnname;

  /* Get the function name the same way that toplev.c does before calling
     assemble_start_function.  This is needed so that the name used here
     exactly matches the name used in ASM_DECLARE_FUNCTION_NAME.  */
  fnname = XSTR (XEXP (DECL_RTL (current_function_decl), 0), 0);

  if (!flag_inhibit_size_directive)
    {
      fputs ("\t.end\t", file);
      assemble_name (file, fnname);
      fputs ("\n", file);
    }

  if (TARGET_STATS)
    {
      int num_gp_regs = current_frame_info.gp_reg_size / 4;
      int num_fp_regs = current_frame_info.fp_reg_size / 8;
      int num_regs = num_gp_regs + num_fp_regs;
      const char *name = fnname;

      if (name[0] == '*')
	name++;

      dslots_load_total += num_regs;

      fprintf (stderr,
	       "%-20s fp=%c leaf=%c alloca=%c setjmp=%c stack=%4ld arg=%3d reg=%2d/%d delay=%3d/%3dL   0/%3dJ refs=%3d/%3d/%3d",
	       name, frame_pointer_needed ? 'y' : 'n',
	       (current_frame_info.mask & RA_MASK) != 0 ? 'n' : 'y',
	       current_function_calls_alloca ? 'y' : 'n',
	       current_function_calls_setjmp ? 'y' : 'n',
	       current_frame_info.total_size,
	       current_function_outgoing_args_size, num_gp_regs, num_fp_regs,
	       dslots_load_total, dslots_load_filled,
	       dslots_jump_filled,
	       num_refs[0], num_refs[1], num_refs[2]);

      fputc ('\n', stderr);
    }

  /* Reset state info for each function, except for current_frame_info,
     which the debugging information of the function still needs.  It is
     computed anew when the next function is reloaded.  */
  inside_function = 0;
  ignore_line_number = 0;
  dslots_load_total = 0;
  dslots_jump_filled = 0;
  dslots_load_filled = 0;
  num_refs[0] = 0;
  num_refs[1] = 0;
  num_refs[2] = 0;
}

/* Expand the epilogue into a bunch of separate insns.  A sibling call
   follows it if SIBCALL_P, and else the return.  */

void
mips_expand_epilogue (sibcall_p)
     int sibcall_p;
{
  HOST_WIDE_INT tsize = current_frame_info.total_size;
  rtx tsize_rtx = GEN_INT (tsize);
  rtx tmp_rtx = (rtx)0;

  if (! sibcall_p && mips_can_use_return_insn ())
    {
      emit_insn (gen_return ());
      return;
    }

  if (tsize > 32767)
    {
      tmp_rtx = gen_rtx_REG (Pmode, MIPS_TEMP1_REGNUM);
      emit_move_insn (tmp_rtx, tsize_rtx);
      tsize_rtx = tmp_rtx;
    }

  if (tsize > 0)
    {
      if (frame_pointer_needed)
	{
	  emit_insn (gen_blockage ());
	  emit_insn (gen_movsi (stack_pointer_rtx, hard_frame_pointer_rtx));
	}

      save_restore_insns (0, tmp_rtx, (long) tsize);

      if (current_function_calls_eh_return)
	{
	  rtx eh_ofs = EH_RETURN_STACKADJ_RTX;
	  emit_insn (gen_addsi3 (eh_ofs, eh_ofs, tsize_rtx));
	  tsize_rtx = eh_ofs;
	}

      emit_insn (gen_blockage ());

      emit_insn (gen_addsi3 (stack_pointer_rtx, stack_pointer_rtx,
			     tsize_rtx));
    }

  if (! sibcall_p)
    emit_jump_insn (gen_return_internal (gen_rtx (REG, Pmode,
						  GP_REG_FIRST + 31)));
}

/* Return nonzero if this function is known to have a null epilogue.
   This allows the optimizer to omit jumps to jumps if no stack
   was created.  */

int
mips_can_use_return_insn ()
{
  if (! reload_completed)
    return 0;

  if (regs_ever_live[31] || current_function_profile)
    return 0;

  if (current_frame_info.initialized)
    return current_frame_info.total_size == 0;

  return compute_frame_size (get_frame_size ()) == 0;
}

/* Returns non-zero if X contains a SYMBOL_REF.  */

static int
symbolic_expression_p (x)
     rtx x;
{
  if (GET_CODE (x) == SYMBOL_REF)
    return 1;

  if (GET_CODE (x) == CONST)
    return symbolic_expression_p (XEXP (x, 0));

  if (GET_RTX_CLASS (GET_CODE (x)) == '1')
    return symbolic_expression_p (XEXP (x, 0));

  if (GET_RTX_CLASS (GET_CODE (x)) == 'c'
      || GET_RTX_CLASS (GET_CODE (x)) == '2')
    return (symbolic_expression_p (XEXP (x, 0))
	    || symbolic_expression_p (XEXP (x, 1)));

  return 0;
}

/* Choose the section to use for the constant rtx expression X that has
   mode MODE.  */

void
mips_select_rtx_section (mode, x)
     enum machine_mode mode;
     rtx x ATTRIBUTE_UNUSED;
{
  /* For hosted applications, always put constants in small data if
     possible, as this gives the best performance.  */

  if (GET_MODE_SIZE (mode) <= (unsigned) mips_section_threshold
      && mips_section_threshold > 0)
    SMALL_DATA_SECTION ();
  else if (flag_pic && symbolic_expression_p (x))
    /* Any expression involving a SYMBOL_REF might need a run-time
       relocation.  (The symbol might be defined in a shared
       library loaded at an unexpected base address.)  So, we must
       put such expressions in the data segment (which is
       writable), rather than the text segment (which is
       read-only).  */
    data_section ();
  else
    READONLY_DATA_SECTION ();
}

/* Choose the section to use for DECL.  RELOC is true if its value contains
   any relocatable expression.

   Some of the logic used here needs to be replicated in
   ENCODE_SECTION_INFO in mips.h so that references to these symbols
   are done correctly.  Specifically, at least all symbols assigned
   here to rom (.text and/or .rodata) must not be referenced via
   ENCODE_SECTION_INFO with %gprel, as the rom might be too far away.

   If you need to make a change here, you probably should check
   ENCODE_SECTION_INFO to see if it needs a similar change.  */

void
mips_select_section (decl, reloc)
     tree decl;
     int reloc;
{
  int size = int_size_in_bytes (TREE_TYPE (decl));

  /* For hosted applications, always put an object in small data if
     possible, as this gives the best performance.  */

  if (size > 0 && size <= mips_section_threshold)
    SMALL_DATA_SECTION ();
  else if (((TREE_CODE (decl) == VAR_DECL
	     && TREE_READONLY (decl) && !TREE_SIDE_EFFECTS (decl)
	     && DECL_INITIAL (decl)
	     && (DECL_INITIAL (decl) == error_mark_node
		 || TREE_CONSTANT (DECL_INITIAL (decl))))
	    /* Deal with calls from output_constant_def_contents.  */
	    || (TREE_CODE (decl) != VAR_DECL
		&& (TREE_CODE (decl) != STRING_CST
		    || !flag_writable_strings)))
	   && ! (flag_pic && reloc))
    READONLY_DATA_SECTION ();
  else
    data_section ();
}

/* Return the register a function returns a value of type VALTYPE in: $f0
   for a single float, and $2 for all else.  */

rtx
mips_function_value (valtype, func)
     tree valtype;
     tree func ATTRIBUTE_UNUSED;
{
  enum machine_mode mode = TYPE_MODE (valtype);
  int unsignedp = TREE_UNSIGNED (valtype);

  /* Since we define PROMOTE_FUNCTION_RETURN, we must promote the mode
     just as PROMOTE_MODE does.  */
  mode = promote_mode (valtype, mode, &unsignedp, 1);

  if (GET_MODE_CLASS (mode) == MODE_FLOAT && GET_MODE_SIZE (mode) <= 4)
    return gen_rtx_REG (mode, FP_RETURN);

  /* A complex value is returned in its parts.  */
  if (mode == SCmode && ! TARGET_SOFT_FLOAT)
    return gen_rtx_PARALLEL
      (VOIDmode,
       gen_rtvec (2,
		  gen_rtx_EXPR_LIST (VOIDmode,
				     gen_rtx_REG (SFmode, FP_RETURN),
				     GEN_INT (0)),
		  gen_rtx_EXPR_LIST (VOIDmode,
				     gen_rtx_REG (SFmode, FP_RETURN + 1),
				     GEN_INT (4))));

  return gen_rtx_REG (mode, GP_RETURN);
}

/* The implementation of FUNCTION_ARG_PASS_BY_REFERENCE.  Return
   nonzero when an argument must be passed by reference.  */

int
function_arg_pass_by_reference (cum, mode, type, named)
     CUMULATIVE_ARGS *cum ATTRIBUTE_UNUSED;
     enum machine_mode mode;
     tree type;
     int named ATTRIBUTE_UNUSED;
{
  int size;

  if (type == NULL_TREE || mode == DImode || mode == DFmode
      || (mode != BLKmode && MODE_IN_ONE_GP_REG_P (mode)))
    return 0;

  size = int_size_in_bytes (type);
  return size == -1 || size > UNITS_PER_WORD;
}

/* Return nonzero if a function returns a value of type TYPE in memory.  */

int
mips_return_in_memory (type)
     tree type;
{
  return TYPE_MODE (type) == BLKmode;
}

/* Return the class to reload X in when CLASS is allowed.  */

enum reg_class
mips_preferred_reload_class (x, class)
     rtx x;
     enum reg_class class;
{
  /* The operand of an addition can also be an eliminable register.  Keep that
     class: reload registers are chosen in the order of the classes.  */
  if (class == ELIM_AND_GR_REGS)
    return class;

  /* A constant is made in a general register, a floating one in a floating
     point register.  */
  if (CONSTANT_P (x) && GET_CODE (x) != CONST_DOUBLE
      && reg_class_subset_p (GR_REGS, class))
    return GR_REGS;

  if (GET_MODE (x) == SFmode && reg_class_subset_p (FP_REGS, class))
    return FP_REGS;

  /* The first field of a vector in a VU0 register becomes a float by way of a
     general register, which can be the source of the move itself.  */
  if (class == FP_REGS && GET_MODE (x) == V4SFmode
      && GET_CODE (x) == REG && VU_REG_P (true_regnum (x)))
    return GR_REGS;

  if (reg_class_subset_p (GR_REGS, class))
    return GR_REGS;

  return class;
}

/* Return the number of consecutive registers of class CLASS needed to hold
   a value of mode MODE.  */

int
mips_class_max_nregs (class, mode)
     enum reg_class class;
     enum machine_mode mode;
{
  int size = GET_MODE_SIZE (mode);

  if (class == FP_REGS
      || (MD_CLASS_P (class) && class != HI_REG && class != HI1_REG))
    return (size + UNITS_PER_FPREG - 1) / UNITS_PER_FPREG;
  if (MODE_IN_ONE_GP_REG_P (mode)
      && class != HI_REG && class != HI1_REG
      && class != VU0_AND_I_REGS && class != VU0_AND_QI_REGS)
    return 1;
  return (size + UNITS_PER_WORD - 1) / UNITS_PER_WORD;
}

/* Return the class of a register that a copy between a register in class
   CLASS and X in mode MODE goes through, or NO_REGS.  IN_P is nonzero for a
   copy from X.  */

enum reg_class
mips_secondary_reload_class (class, mode, x, in_p)
     enum reg_class class;
     enum machine_mode mode ATTRIBUTE_UNUSED;
     rtx x;
     int in_p;
{
  int regno = -1;
  int gp_reg_p;

  if (GET_CODE (x) == REG || GET_CODE (x) == SUBREG)
    regno = true_regnum (x);

  /* The other registers of this class are not allocated.  */
  if (class == ELIM_AND_GR_REGS)
    class = GR_REGS;

  gp_reg_p = GP_REG_P (regno);

  if (MD_REG_P (regno))
    return class == GR_REGS ? NO_REGS : GR_REGS;

  /* The VU0 accumulator is only copied from and to the other registers of
     VU0.  */
  if (regno == VUACC_REGNUM)
    return class == VU0_REGS ? NO_REGS : VU0_REGS;

  /* We can only copy a value to a condition code register from a
     floating point register, and even then we require a scratch
     floating point register.  We can only copy a value out of a
     condition code register into a general register.  */
  if (class == FP_STATUS_REG)
    {
      if (in_p)
	return FP_REGS;
      return gp_reg_p ? NO_REGS : GR_REGS;
    }
  if (regno == FPSW_REGNUM)
    {
      if (! in_p)
	return FP_REGS;
      return class == GR_REGS ? NO_REGS : GR_REGS;
    }

  switch (class)
    {
      /* The accumulator is only copied from and to the floating point
	 registers.  */
    case FP_ACC_REG:
      return FP_REG_P (regno) ? NO_REGS : FP_REGS;

    case VU0_ACC_REG:
      return VU_REG_P (regno) ? NO_REGS : VU0_REGS;

    case FP_REGS:
      return (gp_reg_p || FP_REG_P (regno) || regno == FPACC_REGNUM
	      ? NO_REGS : GR_REGS);

      /* These are only copied from and to the general registers.  */
    case HI_REG:
    case LO_REG:
    case HI1_REG:
    case LO1_REG:
    case HILO0_REGS:
    case HILO1_REGS:
    case HILO_REGS:
    case COP0_REGS:
    case VU0_REGS:
      if (VU_REG_P (regno))
	return NO_REGS;
      /* FALLTHRU */
    case VU0_Q_REG:
    case VU0_I_REG:
    case VU0_R_REG:
    case VU0_QI_REG:
    case VU0_AND_I_REGS:
    case VU0_AND_QI_REGS:
      return gp_reg_p ? NO_REGS : GR_REGS;

    default:
      return NO_REGS;
    }
}

/* Accept any operator that can be used to shift the high half of the
   input value to the lower half, suitable for truncation.  The
   remainder (the lower half of the input, and the upper half of the
   output) will be discarded.  */
int
highpart_shift_operator (x, mode)
     rtx x;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  enum rtx_code code = GET_CODE (x);
  return (code == LSHIFTRT
	  || code == ASHIFTRT
	  || code == ROTATERT
	  || code == ROTATE);
}

/* Return the length of INSN.  LENGTH is the initial length computed by
   attributes in the machine-description file.  */

int
mips_adjust_insn_length (insn, length)
     rtx insn;
     int length;
{
  /* A jump has an unfilled delay slot if it is not part of a sequence.  */
  if (GET_CODE (insn) == JUMP_INSN || GET_CODE (insn) == CALL_INSN)
    length += 4;

  return length;
}

/* Output assembly instructions to peform a conditional branch.

   INSN is the branch instruction.  OPERANDS[0] is the condition.
   OPERANDS[1] is the target of the branch.  OPERANDS[2] is the target
   of the first operand to the condition.  If TWO_OPERANDS_P is
   non-zero the comparison takes two operands; OPERANDS[3] will be the
   second operand.

   If INVERTED_P is non-zero we are to branch if the condition does
   not hold.  If FLOAT_P is non-zero this is a floating-point comparison.

   LENGTH is the length (in bytes) of the sequence we are to generate.
   That tells us whether to generate a simple conditional branch, or a
   reversed conditional branch around a `jr' instruction.  */
const char *
mips_output_conditional_branch (insn,
				operands,
				two_operands_p,
				float_p,
				inverted_p,
				length)
     rtx insn;
     rtx *operands;
     int two_operands_p;
     int float_p;
     int inverted_p;
     int length;
{
  static char buffer[200];
  /* The kind of comparison we are doing.  */
  enum rtx_code code = GET_CODE (operands[0]);
  /* Non-zero if the opcode for the comparison needs a `z' indicating
     that it is a comparision against zero.  */
  int need_z_p;
  /* A string to use in the assembly output to represent the first
     operand.  */
  const char *op1 = "%z2";
  /* A string to use in the assembly output to represent the second
     operand.  Use the hard-wired zero register if there's no second
     operand.  */
  const char *op2 = (two_operands_p ? ",%z3" : ",%.");
  /* The operand-printing string for the comparison.  */
  const char *const comp = (float_p ? "%F0" : "%C0");
  /* The operand-printing string for the inverted comparison.  */
  const char *const inverted_comp = (float_p ? "%W0" : "%N0");

  /* The MIPS processors (for levels of the ISA at least two), have
     "likely" variants of each branch instruction.  These instructions
     annul the instruction in the delay slot if the branch is not
     taken.  */
  mips_branch_likely = (final_sequence && INSN_ANNULLED_BRANCH_P (insn));

  if (!two_operands_p)
    {
      /* To compute whether than A > B, for example, we normally
	 subtract B from A and then look at the sign bit.  But, if we
	 are doing an unsigned comparison, and B is zero, we don't
	 have to do the subtraction.  Instead, we can just check to
	 see if A is non-zero.  Thus, we change the CODE here to
	 reflect the simpler comparison operation.  */
      switch (code)
	{
	case GTU:
	  code = NE;
	  break;

	case LEU:
	  code = EQ;
	  break;

	case GEU:
	  /* A condition which will always be true.  */
	  code = EQ;
	  op1 = "%.";
	  break;

	case LTU:
	  /* A condition which will always be false.  */
	  code = NE;
	  op1 = "%.";
	  break;

	default:
	  /* Not a special case.  */
	  break;
	}
    }

  /* Relative comparisons are always done against zero.  But
     equality comparisons are done between two operands, and therefore
     do not require a `z' in the assembly language output.  */
  need_z_p = (!float_p && code != EQ && code != NE);
  /* For comparisons against zero, the zero is not provided
     explicitly.  */
  if (need_z_p)
    op2 = "";

  /* Begin by terminating the buffer.  That way we can always use
     strcat to add to it.  */
  buffer[0] = '\0';

  switch (length)
    {
    case 4:
    case 8:
      /* Just a simple conditional branch.  */
      if (float_p)
	sprintf (buffer, "%%*b%s%%?\t%%1",
		 inverted_p ? inverted_comp : comp);
      else
	sprintf (buffer, "%%*b%s%s%%?\t%s%s,%%1",
		 inverted_p ? inverted_comp : comp,
		 need_z_p ? "z" : "",
		 op1,
		 op2);
      return buffer;

    case 12:
    case 16:
      {
	/* Generate a reversed conditional branch around ` j'
	   instruction:

		.set noreorder
		.set nomacro
		bc    l
		nop
		j     target
		.set macro
		.set reorder
	     l:

	*/

        rtx orig_target;
	rtx target = gen_label_rtx ();

        output_asm_insn ("%(%<", 0);
        orig_target = operands[1];
        operands[1] = target;
	/* Generate the reversed comparison.  This takes four
	   bytes.  */
	if (float_p)
	  sprintf (buffer, "%%*b%s\t%%1",
		   inverted_p ? comp : inverted_comp);
	else
	  sprintf (buffer, "%%*b%s%s\t%s%s,%%1",
		   inverted_p ? comp : inverted_comp,
		   need_z_p ? "z" : "",
		   op1,
		   op2);
        output_asm_insn (buffer, operands);
        operands[1] = orig_target;

	output_asm_insn ("nop\n\tj\t%1", operands);

        if (length == 16)
	  output_asm_insn ("nop", 0);
        else
          {
            /* Output delay slot instruction.  */
            rtx insn = final_sequence;
            final_scan_insn (XVECEXP (insn, 0, 1), asm_out_file,
                             optimize, 0, 1);
            INSN_DELETED_P (XVECEXP (insn, 0, 1)) = 1;
          }
	output_asm_insn ("%>%)", 0);
        ASM_OUTPUT_INTERNAL_LABEL (asm_out_file, "L",
                                   CODE_LABEL_NUMBER (target));
        return "";
      }

    /* We do not currently use this code.  It handles jumps to
       arbitrary locations, using `jr', even across a 256MB boundary.
       We could add a -mhuge switch, and then use this code instead of
       the `j' alternative above when -mhuge was used.  */

    default:
      abort ();
    }

  /* NOTREACHED */
  return 0;
}

/* Return the processor CPU_STRING names, or PROCESSOR_DEFAULT if it is not
   one of this port.  */

static enum processor_type
mips_parse_cpu (cpu_string)
     const char *cpu_string;
{
  const char *p = cpu_string;

  if (*p == 'r' || *p == 'R')
    p++;

  return strcmp (p, "5900") == 0 ? PROCESSOR_R5900 : PROCESSOR_DEFAULT;
}

/* Implement TARGET_SCHED_ISSUE_RATE.  */

static int
mips_issue_rate ()
{
  return 2;
}

/* Return nonzero if INSN adds to REG as the VU0 accumulator or copies it from
   there.  */

static int
mips_vu0_acc_use_p (insn, reg)
     rtx insn, reg;
{
  int i;
  rtx op;

  if (recog_memoized (insn) < 0)
    return 0;

  if (GET_CODE (reg) == REG && REGNO (reg) == VUACC_REGNUM)
    {
      op = single_set (insn);
      if (op != 0
	  && GET_CODE (SET_SRC (op)) == REG
	  && REGNO (SET_SRC (op)) == VUACC_REGNUM)
	return 1;
    }

  extract_insn (insn);
  for (i = 0; i < recog_data.n_operands; i++)
    if (recog_data.constraints[i][0] == 'Z')
      {
	op = recog_data.operand[i];
	if (rtx_equal_p (op, reg)
	    || (GET_CODE (op) == REG
		&& GET_CODE (reg) == REG
		&& REGNO (op) == REGNO (reg)))
	  return 1;
      }

  return 0;
}

/* Implement TARGET_SCHED_ADJUST_COST.  The result of a multiply in HI and LO
   takes four cycles, but the next one can add to it after one cycle.  The same
   is true of VU0 and its accumulator.  */

static int
mips_adjust_cost (insn, link, dep_insn, cost)
     rtx insn;
     rtx link;
     rtx dep_insn;
     int cost;
{
  if (recog_memoized (dep_insn) >= 0
      && get_attr_type (dep_insn) == TYPE_IMADD)
    {
      rtx set = single_set (insn);

      if (REG_NOTE_KIND (link) != 0
	  || set == 0
	  || GET_MODE (SET_DEST (set)) != DImode
	  || recog_memoized (insn) < 0
	  || get_attr_type (insn) != TYPE_IMADD)
	return 4;
    }

  if (recog_memoized (dep_insn) >= 0
      && get_attr_type (dep_insn) == TYPE_VFMAC)
    return (REG_NOTE_KIND (link) == 0
	    && mips_vu0_acc_use_p (insn, SET_DEST (single_set (dep_insn)))
	    ? 1 : 4);

  return cost;
}

/* Return nonzero if a set of pseudo REGNO right after a call stays with the
   call.  */

int
mips_keep_pseudo_with_call_p (regno)
     int regno;
{
  int i;

  if (regno >= 288 && regno < 288 + N_REG_CLASSES * N_REG_CLASSES * 4)
    return regno % 4 == 0;

  if (regno > 160 && regno < 160 + N_REG_CLASSES * 4)
    return regno % 4 == 0;

  if (regno >= 3848)
    regno -= 24;
  if (regno >= 3824 && regno < 3824 + FIRST_PSEUDO_REGISTER / 8)
    for (i = 0; i < 8; i++)
      if (fixed_regs[(regno - 3824) * 8 + i])
	return 1;

  /* The number of registers that are not fixed.  */
  return regno == 3872 - 24;
}

/* Called by for_each_rtx.  Return nonzero if *X is register HI1.  */

static int
mips_hi1_p (x, data)
     rtx *x;
     void *data ATTRIBUTE_UNUSED;
{
  return *x != 0 && GET_CODE (*x) == REG && REGNO (*x) == HI1_REGNUM;
}

/* Return nonzero if INSN is a multiply or multiply-add that uses HI and LO for
   its operand or result.  */

static int
mips_sched_hilo_p (insn)
     rtx insn;
{
  return (get_attr_type (insn) == TYPE_IMADD
	  || get_attr_type (insn) == TYPE_IMACC);
}

/* Return the pipelines that INSN may use: 1 for pipeline 0, 2 for pipeline 1,
   3 for either, or 0 if INSN is not a single instruction.  */

static int
mips_sched_pipes (insn)
     rtx insn;
{
  if (recog_memoized (insn) < 0)
    return 0;

  switch (get_attr_type (insn))
    {
    case TYPE_LOAD:
    case TYPE_STORE:
    case TYPE_XFER:
    case TYPE_VXFER:
      return 2;

    case TYPE_FMOVE:
    case TYPE_FADD:
    case TYPE_FMUL:
    case TYPE_FMADD:
    case TYPE_FDIV:
    case TYPE_FABS:
    case TYPE_FNEG:
    case TYPE_FCMP:
    case TYPE_FCVT:
    case TYPE_FSQRT:
    case TYPE_FRSQRT:
    case TYPE_FACC:
    case TYPE_SIMD:
    case TYPE_SIMDMUL:
    case TYPE_SIMDDIV:
    case TYPE_SA:
    case TYPE_VFMAC:
    case TYPE_VDIV:
    case TYPE_VRSQRT:
    case TYPE_VU0:
      return 1;

    case TYPE_MULTI:
    case TYPE_UNKNOWN:
      return 0;

    /* The second multiply unit belongs to pipeline 1.  Only the insns whose
       result is in HI1 and LO1 or a sum with them are taken to use it.  */
    case TYPE_IMACC:
    case TYPE_IMADD:
      return for_each_rtx (&PATTERN (insn), mips_hi1_p, 0) ? 2 : 1;

    default:
      return 3;
    }
}

/* Return nonzero if INSN moves a floating point value to or from a floating
   point register, or stores a floating point constant.  */

static int
mips_fp_move_insn_p (insn)
     rtx insn;
{
  rtx set = single_set (insn);
  rtx dest, src;

  if (set == 0 || GET_MODE (SET_DEST (set)) != SFmode)
    return 0;

  dest = SET_DEST (set);
  src = SET_SRC (set);
  return ((GET_CODE (dest) == REG && FP_REG_P (REGNO (dest)))
	  || (GET_CODE (src) == REG
	      ? FP_REG_P (REGNO (src)) : GET_CODE (dest) == MEM));
}

/* Return nonzero if INSN is a 128-bit register operation.  */

static int
mips_sched_simd_p (insn)
     rtx insn;
{
  switch (get_attr_type (insn))
    {
    case TYPE_SIMD:
    case TYPE_SIMDMUL:
    case TYPE_SIMDDIV:
      return 1;

    default:
      return 0;
    }
}

/* Return nonzero if INSN uses VU0.  */

static int
mips_sched_vu0_p (insn)
     rtx insn;
{
  switch (get_attr_type (insn))
    {
    case TYPE_VFMAC:
    case TYPE_VDIV:
    case TYPE_VRSQRT:
    case TYPE_VU0:
    case TYPE_VXFER:
      return 1;

    default:
      return 0;
    }
}

/* Return nonzero if INSN is a floating point operation.  */

static int
mips_sched_fp_p (insn)
     rtx insn;
{
  switch (get_attr_type (insn))
    {
    case TYPE_FMOVE:
    case TYPE_FADD:
    case TYPE_FMUL:
    case TYPE_FMADD:
    case TYPE_FDIV:
    case TYPE_FABS:
    case TYPE_FNEG:
    case TYPE_FCMP:
    case TYPE_FCVT:
    case TYPE_FSQRT:
    case TYPE_FRSQRT:
    case TYPE_FACC:
      return 1;

    default:
      return 0;
    }
}

/* Return nonzero if insns A and B can be issued in the same cycle after
   reload.  */

static int
mips_sched_pair_p (a, b)
     rtx a, b;
{
  int pipes_a = mips_sched_pipes (a);
  int pipes_b = mips_sched_pipes (b);

  if (pipes_a == 0 || pipes_b == 0)
    return 0;

  /* 128-bit register operations need both integer units.  */
  if (((pipes_a == 3 || mips_sched_hilo_p (a))
       && mips_sched_simd_p (b))
      || ((pipes_b == 3 || mips_sched_hilo_p (b))
	  && mips_sched_simd_p (a)))
    return 0;

  if (mips_sched_vu0_p (a) && mips_sched_vu0_p (b))
    return 0;

  /* A floating point register is also accessed through pipeline 0 if that has
     a floating point operation.  */
  if (pipes_a + pipes_b == 3
      && mips_sched_fp_p (pipes_a == 2 ? b : a)
      && mips_fp_move_insn_p (pipes_a == 2 ? a : b))
    return 0;

  return pipes_a != pipes_b || pipes_a == 3;
}

/* Before reload, the 64-bit products that are in HI and LO or in HI1 and LO1,
   as far as they have uses in the block, the number of these register pairs,
   and the number of uses that are not scheduled yet.  The result of a 128-bit
   multiply or divide takes both register pairs.  When there are not enough of
   them, no further multiply or divide is scheduled until all products are
   used, or if a use needs that insn, until it has waited for MAX_PRODUCT_WAIT
   cycles in which nothing was scheduled.  */

#define MAX_PRODUCT_WAIT 42

static rtx mips_sched_products[2];
static int mips_sched_n_products;
static int mips_sched_n_pairs;
static int mips_sched_n_uses;

/* The VU0 insn that left a result that is used from the accumulator, if no
   such use is scheduled yet.  No other insn like it is scheduled before one,
   unless it has waited as long.  */

static rtx mips_sched_acc_insn;

/* The insns that wait, and for how long.  */

static struct mips_sched_wait
{
  rtx insn;
  int cycles;
} *mips_sched_waits;
static int mips_sched_n_waits;
static int mips_sched_max_waits;

/* Implement TARGET_SCHED_INIT.  */

static void
mips_sched_init (file, verbose, max_ready)
     FILE *file ATTRIBUTE_UNUSED;
     int verbose ATTRIBUTE_UNUSED;
     int max_ready ATTRIBUTE_UNUSED;
{
  mips_sched_n_products = mips_sched_n_pairs = 0;
  mips_sched_n_uses = mips_sched_n_waits = 0;
  mips_sched_acc_insn = NULL_RTX;
}

/* Return nonzero if an insn of the region uses the result of INSN as the VU0
   accumulator.  If USER is not 0 it must be USER.  */

static int
mips_sched_acc_used_p (insn, user)
     rtx insn, user;
{
  rtx link;

  if (recog_memoized (insn) < 0 || get_attr_type (insn) != TYPE_VFMAC)
    return 0;

  for (link = INSN_DEPEND (insn); link; link = XEXP (link, 1))
    if (REG_NOTE_KIND (link) == 0
	&& (user == 0 || XEXP (link, 0) == user)
	&& mips_vu0_acc_use_p (XEXP (link, 0),
			       SET_DEST (single_set (insn))))
      return 1;

  return 0;
}

/* Return the number of register pairs in which INSN leaves a product, a sum of
   products or a quotient: one for 64 bits in HI and LO, two for a 128-bit
   operation, and none for other insns.  */

static int
mips_sched_product_pairs (insn)
     rtx insn;
{
  if (recog_memoized (insn) < 0)
    return 0;

  switch (get_attr_type (insn))
    {
    case TYPE_IMADD:
      return 1;

    case TYPE_SIMDMUL:
    case TYPE_SIMDDIV:
      return 2;

    default:
      return 0;
    }
}

/* Return the number of insns of the region that use the result of INSN, or if
   USER is not 0, whether USER is one of them.  */

static int
mips_sched_product_uses (insn, user)
     rtx insn, user;
{
  rtx link;
  int n = 0;

  for (link = INSN_DEPEND (insn); link; link = XEXP (link, 1))
    if (REG_NOTE_KIND (link) == 0
	&& (user == 0 || XEXP (link, 0) == user))
      n++;

  return n;
}

/* Implement TARGET_SCHED_VARIABLE_ISSUE.  Before reload nothing is issued
   after a 128-bit multiply or divide in the same cycle.  */

static int
mips_sched_variable_issue (file, verbose, insn, more)
     FILE *file ATTRIBUTE_UNUSED;
     int verbose ATTRIBUTE_UNUSED;
     rtx insn;
     int more;
{
  int i, pairs, uses;

  if (reload_completed)
    return more - 1;

  mips_sched_n_waits = 0;
  for (i = 0; i < mips_sched_n_products; i++)
    mips_sched_n_uses -= mips_sched_product_uses (mips_sched_products[i],
						  insn);
  if (mips_sched_n_uses == 0)
    mips_sched_n_products = mips_sched_n_pairs = 0;

  if (mips_sched_acc_used_p (insn, NULL_RTX))
    mips_sched_acc_insn = insn;
  else if (mips_sched_acc_insn != 0
	   && mips_sched_acc_used_p (mips_sched_acc_insn, insn))
    mips_sched_acc_insn = NULL_RTX;

  pairs = mips_sched_product_pairs (insn);
  if (pairs != 0
      && (uses = mips_sched_product_uses (insn, NULL_RTX)) != 0)
    {
      if (mips_sched_n_pairs + pairs > (int) ARRAY_SIZE (mips_sched_products))
	mips_sched_n_products = mips_sched_n_pairs = mips_sched_n_uses = 0;
      mips_sched_products[mips_sched_n_products++] = insn;
      mips_sched_n_pairs += pairs;
      mips_sched_n_uses += uses;
    }

  return pairs == 2 ? 0 : more - 1;
}

/* Return nonzero if the products in HI and LO keep INSN from being scheduled.
   A multiply-add in HI and LO uses one of the products and does not wait.  A
   128-bit one waits for the other uses of the product.  */

static int
mips_sched_product_conflict_p (insn)
     rtx insn;
{
  int i, pairs, uses;

  if (recog_memoized (insn) < 0)
    return 0;

  pairs = mips_sched_product_pairs (insn);
  if (pairs == 2)
    {
      uses = mips_sched_n_uses;
      for (i = 0; i < mips_sched_n_products; i++)
	uses -= mips_sched_product_uses (mips_sched_products[i], insn);
      if (uses == 0)
	return 0;
    }
  else if (mips_sched_n_pairs != (int) ARRAY_SIZE (mips_sched_products)
	   || (get_attr_type (insn) != TYPE_IMUL
	       && get_attr_type (insn) != TYPE_IDIV
	       && (pairs == 0
		   || GET_CODE (SET_SRC (single_set (insn))) != MULT)))
    return 0;

  return 1;
}

/* Implement TARGET_SCHED_DELAY_INSN.  */

static int
mips_sched_delay_insn (insn)
     rtx insn;
{
  int i;

  if ((mips_sched_n_pairs == 0 || ! mips_sched_product_conflict_p (insn))
      && (mips_sched_acc_insn == 0
	  || ! mips_sched_acc_used_p (insn, NULL_RTX)
	  || mips_sched_acc_used_p (mips_sched_acc_insn, insn)))
    return 0;

  for (i = 0; i < mips_sched_n_waits; i++)
    if (mips_sched_waits[i].insn == insn)
      return mips_sched_waits[i].cycles++ < MAX_PRODUCT_WAIT;

  if (i == mips_sched_max_waits)
    {
      mips_sched_max_waits = 2 * mips_sched_max_waits + 8;
      mips_sched_waits
	= (struct mips_sched_wait *) xrealloc (mips_sched_waits,
					       (mips_sched_max_waits
						* sizeof *mips_sched_waits));
    }
  mips_sched_waits[i].insn = insn;
  mips_sched_waits[i].cycles = 1;
  mips_sched_n_waits++;
  return 1;
}

/* Implement TARGET_SCHED_REORDER.  Before reload the function units decide
   what is issued in a cycle.  After reload give the first insn of the ready
   list, which is the last element of READY, a partner: the first insn that
   can be issued with it, but if the first insn can use either pipeline, one
   that cannot, if there is any.  If there is none, issue one insn.  */

static int
mips_sched_reorder (file, verbose, ready, n_readyp, clock)
     FILE *file ATTRIBUTE_UNUSED;
     int verbose ATTRIBUTE_UNUSED;
     rtx *ready;
     int *n_readyp;
     int clock ATTRIBUTE_UNUSED;
{
  int first = *n_readyp - 1;
  int partner = -1;
  int either_p;
  int i;
  rtx insn;

  if (! reload_completed)
    return mips_issue_rate ();

  either_p = mips_sched_pipes (ready[first]) == 3;

  for (i = first - 1; i >= 0; i--)
    if (mips_sched_pair_p (ready[first], ready[i]))
      {
	if (! either_p || mips_sched_pipes (ready[i]) != 3)
	  {
	    partner = i;
	    break;
	  }
	if (partner < 0)
	  partner = i;
      }

  if (partner < 0)
    return 1;

  insn = ready[partner];
  ready[partner] = ready[first - 1];
  ready[first - 1] = insn;
  return mips_issue_rate ();
}

/* Cover function for UNIQUE_SECTION: small objects go to .gnu.linkonce.s,
   read-only ones to .gnu.linkonce.r, others to .gnu.linkonce.d and functions
   to .gnu.linkonce.t.  */

void
mips_unique_section (decl, reloc)
     tree decl;
     int reloc;
{
  int len, size, sec;
  const char *name, *prefix;
  char *string;
  static const char *const prefixes[4][2] = {
    { ".text.", ".gnu.linkonce.t." },
    { ".rodata.", ".gnu.linkonce.r." },
    { ".data.", ".gnu.linkonce.d." },
    { ".sdata.", ".gnu.linkonce.s." }
  };

  STRIP_NAME_ENCODING (name, IDENTIFIER_POINTER (DECL_ASSEMBLER_NAME (decl)));
  size = int_size_in_bytes (TREE_TYPE (decl));

  /* Determine the base section we are interested in:
     0=text, 1=rodata, 2=data, 3=sdata, [4=bss].  */
  if (TREE_CODE (decl) == FUNCTION_DECL)
    sec = 0;
  else if (DECL_INITIAL (decl) == 0
           || DECL_INITIAL (decl) == error_mark_node)
    sec = 2;
  /* Always put an object in small data if possible, as this gives the best
     performance.  */
  else if (size > 0 && size <= mips_section_threshold)
    sec = 3;
  else if (DECL_READONLY_SECTION (decl, reloc))
    sec = 1;
  else
    sec = 2;

  prefix = prefixes[sec][DECL_ONE_ONLY (decl)];
  len = strlen (name) + strlen (prefix);
  string = alloca (len + 1);
  sprintf (string, "%s%s", prefix, name);

  DECL_SECTION_NAME (decl) = build_string (len, string);
}

/* Return the number of consecutive hard registers from REGNO that hold a
   value of mode MODE.  */

unsigned int
mips_hard_regno_nregs (regno, mode)
    int regno;
    enum machine_mode mode;
{
  /* The floating point registers, HI and LO have 32 bits each.  */
  if (FP_REG_P (regno) || MD_REG_P (regno))
    return ((GET_MODE_SIZE (mode) + UNITS_PER_FPREG - 1) / UNITS_PER_FPREG);
  if (VU_REG_P (regno) || regno == VUACC_REGNUM
      || (mode != VOIDmode && mode != BLKmode && MODE_IN_ONE_GP_REG_P (mode)))
    return 1;
  return ((GET_MODE_SIZE (mode) + UNITS_PER_WORD - 1) / UNITS_PER_WORD);
}

/* Return nonzero if OP is an operand of a multimedia instruction: a register
   or zero, for which $0 is used.  */

int
vector_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return (register_operand (op, mode)
	  || op == const0_rtx
	  || op == CONST0_RTX (mode));
}

/* Return nonzero if OP is a source operand for a move of 16 bytes that are not
   floats.  Any integer constant is one, though the wide ones come from memory
   at first.  */

int
wide_move_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return (general_operand (op, mode)
	  || GET_CODE (op) == CONST_INT
	  || (GET_CODE (op) == CONST_DOUBLE && GET_MODE (op) == VOIDmode));
}

/* Return nonzero if OP is a register or any integer constant.  */

int
register_or_int_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return GET_CODE (op) == CONST_INT || register_operand (op, mode);
}

/* Return nonzero if OP is a float operand of a VU0 instruction: a register or
   zero, for which vf0 is used.  */

int
vu0_float_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return register_operand (op, mode) || op == CONST0_RTX (mode);
}

/* Return nonzero if OP is a destination mask of a VU0 instruction.  */

int
vu0_dest_operand (op, mode)
     rtx op;
     enum machine_mode mode ATTRIBUTE_UNUSED;
{
  return (GET_CODE (op) == CONST_INT
	  && (unsigned HOST_WIDE_INT) INTVAL (op) < 16);
}

/* Return nonzero if OP is a mask with a single field.  */

int
vu0_field_operand (op, mode)
     rtx op;
     enum machine_mode mode;
{
  return (vu0_dest_operand (op, mode)
	  && exact_log2 (INTVAL (op)) >= 0);
}

/* Built-in functions for the multimedia and the VU0 instructions.  */

/* How a built-in function is expanded.  Its types are the modes of the
   operands of its insn.  */

enum mips5900_builtin_kind
{
  /* The result is operand 0, the arguments are the other operands.  */
  B_VALUE,
  /* There is no result, the arguments are the operands.  */
  B_VOID,
  /* Like B_VALUE, but the first argument is a destination mask, and the last
     one has the fields that it leaves out.  */
  B_MASK,
  /* The insn sets HI and LO, operand 0, from the arguments.  */
  B_MD_SET,
  /* The insn sets a part of HI and LO, operand 0, from the argument.  The
     last operand is their former value.  */
  B_MD_WRITE,
  /* The result is operand 0, made from HI and LO, operand 1.  */
  B_MD_READ,
  /* The result is operand 0, the arguments are the next two.  Operand 3 is HI
     and LO, which the insn sets.  */
  B_MD_MULT,
  /* Likewise, but the insn also uses HI and LO as operand 4.  */
  B_MD_MADD,
  /* Like B_VALUE, but not supported.  */
  B_ERROR
};

static const struct mips5900_builtin
{
  const char *name;
  enum insn_code icode;
  enum mips5900_builtin_kind kind;
} mips5900_builtins[] =
{
#define BUILTIN(NAME, KIND) \
  { "__builtin_mips5900_" #NAME, CODE_FOR_mips5900_##NAME, KIND }

  BUILTIN (pabsh, B_VALUE),
  BUILTIN (pabsw, B_VALUE),
  BUILTIN (paddb, B_VALUE),
  BUILTIN (paddh, B_VALUE),
  BUILTIN (paddsb, B_VALUE),
  BUILTIN (paddsh, B_VALUE),
  BUILTIN (paddsw, B_VALUE),
  BUILTIN (paddub, B_VALUE),
  BUILTIN (padduh, B_VALUE),
  BUILTIN (padduw, B_VALUE),
  BUILTIN (paddw, B_VALUE),
  BUILTIN (padsbh, B_VALUE),
  BUILTIN (pand, B_VALUE),
  BUILTIN (pceqb, B_VALUE),
  BUILTIN (pceqh, B_VALUE),
  BUILTIN (pceqw, B_VALUE),
  BUILTIN (pcgtb, B_VALUE),
  BUILTIN (pcgth, B_VALUE),
  BUILTIN (pcgtw, B_VALUE),
  BUILTIN (pcpyh, B_VALUE),
  BUILTIN (pcpyld, B_VALUE),
  BUILTIN (pcpyud, B_VALUE),
  BUILTIN (pdivbw, B_MD_SET),
  BUILTIN (pdivuw, B_MD_SET),
  BUILTIN (pdivw, B_MD_SET),
  BUILTIN (pexch, B_VALUE),
  BUILTIN (pexcw, B_VALUE),
  BUILTIN (pexeh, B_VALUE),
  BUILTIN (pexew, B_VALUE),
  BUILTIN (pext5, B_VALUE),
  BUILTIN (pextlb, B_VALUE),
  BUILTIN (pextlh, B_VALUE),
  BUILTIN (pextlw, B_VALUE),
  BUILTIN (pextub, B_VALUE),
  BUILTIN (pextuh, B_VALUE),
  BUILTIN (pextuw, B_VALUE),
  BUILTIN (phmadh, B_MD_MULT),
  BUILTIN (phmsbh, B_MD_MULT),
  BUILTIN (pinteh, B_VALUE),
  BUILTIN (pinth, B_VALUE),
  BUILTIN (plzcw, B_VALUE),
  BUILTIN (pmaddh, B_MD_MADD),
  BUILTIN (pmadduw, B_MD_MADD),
  BUILTIN (pmaddw, B_MD_MADD),
  BUILTIN (pmaxh, B_VALUE),
  BUILTIN (pmaxw, B_VALUE),
  BUILTIN (pmfhi, B_MD_READ),
  BUILTIN (pmfhl_lh, B_MD_READ),
  BUILTIN (pmfhl_lw, B_MD_READ),
  BUILTIN (pmfhl_sh, B_MD_READ),
  BUILTIN (pmfhl_slw, B_MD_READ),
  BUILTIN (pmfhl_uw, B_MD_READ),
  BUILTIN (pmflo, B_MD_READ),
  BUILTIN (pminh, B_VALUE),
  BUILTIN (pminw, B_VALUE),
  BUILTIN (pmsubh, B_MD_MADD),
  BUILTIN (pmsubw, B_MD_MADD),
  BUILTIN (pmthi, B_MD_WRITE),
  BUILTIN (pmthl_lw, B_MD_WRITE),
  BUILTIN (pmtlo, B_MD_WRITE),
  BUILTIN (pmulth, B_MD_MULT),
  BUILTIN (pmultuw, B_MD_MULT),
  BUILTIN (pmultw, B_MD_MULT),
  BUILTIN (pnor, B_VALUE),
  BUILTIN (por, B_VALUE),
  BUILTIN (ppac5, B_VALUE),
  BUILTIN (ppacb, B_VALUE),
  BUILTIN (ppach, B_VALUE),
  BUILTIN (ppacw, B_VALUE),
  BUILTIN (prevh, B_VALUE),
  BUILTIN (prot3w, B_VALUE),
  BUILTIN (psllh, B_VALUE),
  BUILTIN (psllvw, B_VALUE),
  BUILTIN (psllw, B_VALUE),
  BUILTIN (psrah, B_VALUE),
  BUILTIN (psravw, B_VALUE),
  BUILTIN (psraw, B_VALUE),
  BUILTIN (psrlh, B_VALUE),
  BUILTIN (psrlvw, B_VALUE),
  BUILTIN (psrlw, B_VALUE),
  BUILTIN (psubb, B_VALUE),
  BUILTIN (psubh, B_VALUE),
  BUILTIN (psubsb, B_VALUE),
  BUILTIN (psubsh, B_VALUE),
  BUILTIN (psubsw, B_VALUE),
  BUILTIN (psubub, B_VALUE),
  BUILTIN (psubuh, B_VALUE),
  BUILTIN (psubuw, B_VALUE),
  BUILTIN (psubw, B_VALUE),
  BUILTIN (pxor, B_VALUE),
  BUILTIN (mfsa, B_VALUE),
  BUILTIN (mtsa, B_VOID),
  BUILTIN (mtsab, B_VOID),
  BUILTIN (mtsah, B_VOID),
  BUILTIN (qfsrv, B_VALUE),
  BUILTIN (vabs, B_MASK),
  BUILTIN (vadd, B_MASK),
  BUILTIN (vaddbc, B_MASK),
  BUILTIN (vaddf, B_MASK),
  BUILTIN (vclip, B_VOID),
  BUILTIN (vdiv, B_VALUE),
  BUILTIN (vftoi0, B_MASK),
  BUILTIN (vftoi4, B_MASK),
  BUILTIN (vftoi12, B_MASK),
  BUILTIN (vftoi15, B_MASK),
  BUILTIN (vitof0, B_VALUE),
  BUILTIN (vitof4, B_VALUE),
  BUILTIN (vitof12, B_VALUE),
  BUILTIN (vitof15, B_VALUE),
  BUILTIN (vmadd, B_MASK),
  BUILTIN (vmaddbc, B_MASK),
  BUILTIN (vmaddf, B_MASK),
  BUILTIN (vmax, B_MASK),
  BUILTIN (vmaxbc, B_MASK),
  BUILTIN (vmaxf, B_MASK),
  BUILTIN (vmini, B_MASK),
  BUILTIN (vminibc, B_MASK),
  BUILTIN (vminif, B_MASK),
  BUILTIN (vmove, B_MASK),
  BUILTIN (vmr32, B_MASK),
  BUILTIN (vmsub, B_MASK),
  BUILTIN (vmsubbc, B_MASK),
  BUILTIN (vmsubf, B_MASK),
  BUILTIN (vmul, B_MASK),
  BUILTIN (vmulbc, B_MASK),
  BUILTIN (vmulf, B_MASK),
  BUILTIN (vnop, B_VOID),
  BUILTIN (vopmula, B_VALUE),
  BUILTIN (vopmsub, B_VALUE),
  BUILTIN (vrget, B_MASK),
  BUILTIN (vrinit, B_VALUE),
  BUILTIN (vrnext, B_MASK),
  BUILTIN (vrsqrt, B_VALUE),
  BUILTIN (vsqrt, B_VALUE),
  BUILTIN (vsub, B_MASK),
  BUILTIN (vsubbc, B_MASK),
  BUILTIN (vsubf, B_MASK),
  BUILTIN (vwaitq, B_VALUE),
  BUILTIN (vgetf, B_VALUE),
  BUILTIN (vpromotef, B_VALUE),

  /* This changes R, but does not have its value as an argument.  Its types are
     those of vrinit.  */
  { "__builtin_mips5900_vrxor", CODE_FOR_mips5900_vrinit, B_ERROR }

#undef BUILTIN
};

/* The pseudo that has HI and LO after the last insn of a built-in function
   that sets them, or 0.  The insns follow each other in the order in which
   they are expanded, whatever the control flow is.  */

static rtx mips5900_md_reg;

/* Implement INIT_EXPANDERS.  */

void
mips_init_expanders ()
{
  mips5900_md_reg = 0;
  mips_ti_reload_mask = 0;
}

/* Return the number of arguments of the built-in function D, and set *FIRST
   to the operand that is the first one.  */

static int
mips5900_builtin_args (d, first)
     const struct mips5900_builtin *d;
     int *first;
{
  int n = insn_data[(int) d->icode].n_operands;

  *first = d->kind != B_VOID;
  switch (d->kind)
    {
    case B_VOID:
      return n;

    case B_VALUE:
    case B_MASK:
    case B_MD_SET:
    case B_ERROR:
      return n - 1;

    case B_MD_READ:
    case B_MD_WRITE:
    case B_MD_MULT:
      return n - 2;

    case B_MD_MADD:
      return n - 3;
    }

  abort ();
}

/* Implement TARGET_INIT_BUILTINS.  */

static void
mips5900_init_builtins ()
{
  size_t i;

  ggc_add_rtx_root (&mips5900_md_reg, 1);

  for (i = 0; i < ARRAY_SIZE (mips5900_builtins); i++)
    {
      const struct mips5900_builtin *d = &mips5900_builtins[i];
      const struct insn_operand_data *operand;
      tree args = void_list_node;
      tree result = void_type_node;
      int first, n;

      n = mips5900_builtin_args (d, &first);
      operand = insn_data[(int) d->icode].operand;
      while (--n >= 0)
	args = tree_cons (NULL_TREE,
			  type_for_mode (operand[first + n].mode, 0), args);
      if (d->kind != B_VOID && d->kind != B_MD_SET && d->kind != B_MD_WRITE)
	result = type_for_mode (operand[0].mode, 0);

      builtin_function (d->name, build_function_type (result, args), i,
			BUILT_IN_MD, NULL);
    }
}

/* Return the pseudo that has HI and LO.  */

static rtx
mips5900_current_md_reg ()
{
  if (mips5900_md_reg == 0)
    {
      warning ("hilo register being used uninitialized.");
      mips5900_md_reg = gen_reg_rtx (V4SImode);
    }

  return mips5900_md_reg;
}

/* Implement TARGET_EXPAND_BUILTIN.  */

static rtx
mips5900_expand_builtin (exp, target, subtarget, mode, ignore)
     tree exp;
     rtx target;
     rtx subtarget ATTRIBUTE_UNUSED;
     enum machine_mode mode ATTRIBUTE_UNUSED;
     int ignore ATTRIBUTE_UNUSED;
{
  tree fndecl = TREE_OPERAND (TREE_OPERAND (exp, 0), 0);
  const struct mips5900_builtin *d
    = &mips5900_builtins[DECL_FUNCTION_CODE (fndecl)];
  const struct insn_operand_data *operand
    = insn_data[(int) d->icode].operand;
  tree args = TREE_OPERAND (exp, 1);
  rtx op[7];
  rtx result = const0_rtx;
  rtx pat;
  int first, n, i;

  if (d->kind == B_ERROR)
    {
      error ("`%s' is not supported", d->name);
      return const0_rtx;
    }

  /* All arguments are expanded before one is loaded into a register.  */
  n = mips5900_builtin_args (d, &first);
  for (i = first; i < first + n; i++, args = TREE_CHAIN (args))
    op[i] = expand_expr (TREE_VALUE (args), NULL_RTX, VOIDmode, 0);

  if (d->kind == B_MASK && op[1] == GEN_INT (15))
    {
      /* No fields are left out.  */
      op[1] = const0_rtx;
      op[n] = gen_rtx_REG (V4SFmode, VU_REG_FIRST);
    }

  switch (d->kind)
    {
    case B_VALUE:
    case B_MASK:
      if (target == 0
	  || GET_MODE (target) != operand[0].mode
	  || ! (*operand[0].predicate) (target, operand[0].mode))
	target = gen_reg_rtx (operand[0].mode);
      op[0] = result = target;
      break;

    case B_MD_WRITE:
      op[2] = mips5900_md_reg ? mips5900_md_reg : const0_rtx;
      /* FALLTHRU */

    case B_MD_SET:
      op[0] = mips5900_md_reg = gen_reg_rtx (V4SImode);
      break;

    case B_MD_READ:
      op[1] = mips5900_current_md_reg ();
      op[0] = result = gen_reg_rtx (operand[0].mode);
      break;

    case B_MD_MULT:
      op[0] = result = gen_reg_rtx (operand[0].mode);
      op[3] = mips5900_md_reg = gen_reg_rtx (V4SImode);
      break;

    case B_MD_MADD:
      op[3] = op[4] = mips5900_current_md_reg ();
      op[0] = result = gen_reg_rtx (operand[0].mode);
      break;

    default:
      /* vnop has no operands, but it takes the number of a pseudo.  */
      if (n == 0)
	gen_reg_rtx (SImode);
      break;
    }

  for (i = first; i < first + n; i++)
    if (! (*operand[i].predicate) (op[i], operand[i].mode))
      op[i] = copy_to_mode_reg (operand[i].mode, op[i]);

  switch (insn_data[(int) d->icode].n_operands)
    {
    case 0:
      pat = GEN_FCN (d->icode) (NULL_RTX);
      break;
    case 1:
      pat = GEN_FCN (d->icode) (op[0]);
      break;
    case 2:
      pat = GEN_FCN (d->icode) (op[0], op[1]);
      break;
    case 3:
      pat = GEN_FCN (d->icode) (op[0], op[1], op[2]);
      break;
    case 4:
      pat = GEN_FCN (d->icode) (op[0], op[1], op[2], op[3]);
      break;
    case 5:
      pat = GEN_FCN (d->icode) (op[0], op[1], op[2], op[3], op[4]);
      break;
    case 6:
      pat = GEN_FCN (d->icode) (op[0], op[1], op[2], op[3], op[4], op[5]);
      break;
    case 7:
      pat = GEN_FCN (d->icode) (op[0], op[1], op[2], op[3], op[4], op[5],
				op[6]);
      break;
    default:
      abort ();
    }

  if (pat)
    emit_insn (pat);
  return result;
}
