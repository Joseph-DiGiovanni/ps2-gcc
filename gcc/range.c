/* Live range splitting.
   Copyright (C) 1999, 2002 Free Software Foundation, Inc.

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

/* This pass runs after the first scheduling pass and before local
   register allocation.  For each innermost loop, it gives the pseudo
   registers used in the loop (and also live outside of it) a new pseudo
   register for the duration of the loop, so that the register allocators
   can put the value in a different hard register inside the loop than
   outside of it.  The value is copied into the new register at the start
   of the range if it is live there, and back at the end if it is live
   after the range.

   Each range is bracketed by a NOTE_INSN_RANGE_BEG and a
   NOTE_INSN_RANGE_END note, which point to a RANGE_INFO rtx describing
   the range and the registers substituted within it.  The debug output
   uses them to describe where a variable lives in each range.  */

#include "config.h"
#include "system.h"
#include "rtl.h"
#include "tree.h"
#include "tm_p.h"
#include "flags.h"
#include "hard-reg-set.h"
#include "basic-block.h"
#include "regs.h"
#include "function.h"
#include "insn-config.h"
#include "recog.h"
#include "expr.h"
#include "output.h"
#include "toplev.h"
#include "range.h"

/* Unique number of the next range, counted over the whole file.  */
static int range_max_unique;

/* Information gathered about one innermost loop.  */
typedef struct range_loop_def
{
  rtx start;			/* first insn of the range */
  rtx loop_beg;			/* the NOTE_INSN_LOOP_BEG */
  rtx loop_end;			/* the NOTE_INSN_LOOP_END */
  int depth;			/* # of loops containing the loop */
  rtx info;			/* the RANGE_INFO, once accepted */
  struct range_loop_def *next;
} *range_loop;

/* Per register information about a range being considered.  */
static int *range_refs;
static int *range_sets;
static int *range_deaths;
static int *range_live_length;
static int *range_n_calls;
static int *range_order;

/* Registers referenced within the current loop, and the registers in the
   order of their first reference within the range.  */
static regset range_inner;

/* Pseudo registers set only once, to a constant, before the end of the
   current range, and the insn up to which they have been looked for.  */
static regset range_constant;
static rtx range_constant_end;
static int *range_regs;
static int range_num_regs;

static FILE *range_file;

/* The basic block of each insn, indexed by uid; insns made since it was
   computed have no block.  */
static basic_block *range_insn_block;
static int range_max_uid;

#define RANGE_BLOCK(INSN) \
  (INSN_UID (INSN) < range_max_uid ? range_insn_block[INSN_UID (INSN)] : 0)

static void range_printf		PARAMS ((const char *, ...));
static void range_compute_blocks PARAMS ((void));
static range_loop find_ranges	 PARAMS ((rtx));
static rtx range_block_insn	 PARAMS ((rtx, int));
static int range_inner_end_p	 PARAMS ((rtx));
static void range_live_before	 PARAMS ((rtx, regset, int));
static void range_mark_set	 PARAMS ((rtx, regset));
static void range_update_live	 PARAMS ((rtx, regset));
static void range_print_live	 PARAMS ((const char *, regset, int));
static int range_bad_jumps	 PARAMS ((range_loop));
static int range_label_used_p	 PARAMS ((rtx, rtx));
static int range_bad_labels	 PARAMS ((range_loop));
static void range_mark_inner	 PARAMS ((rtx));
static void range_count_refs	 PARAMS ((rtx, int));
static void range_count_sets	 PARAMS ((rtx, int));
static void range_scan_regs	 PARAMS ((range_loop));
static int range_compare_regs	 PARAMS ((const PTR,
					       const PTR));
static void range_find_constants PARAMS ((rtx));
static int range_consider	 PARAMS ((range_loop));
static void range_find_decl	 PARAMS ((int, tree *, tree *));
static void range_find_decl_1 PARAMS ((tree, rtx, tree *, tree *));
static rtx range_replace_regs	 PARAMS ((rtx, rtx *));
static void range_split	 PARAMS ((range_loop));
static int range_copies_between_blocks_p PARAMS ((range_loop));
static void range_emit_copies	 PARAMS ((range_loop));
static void range_update_regs	 PARAMS ((range_loop));

/* Write to the dump file, if there is one.  */

static void
range_printf VPARAMS ((const char *format, ...))
{
  VA_OPEN (ap, format);
  VA_FIXEDARG (ap, const char *, format);

  if (range_file)
    vfprintf (range_file, format, ap);

  VA_CLOSE (ap);
}

/* Record the basic block of each insn.  */

static void
range_compute_blocks ()
{
  int i;

  if (range_insn_block)
    free (range_insn_block);
  range_max_uid = get_max_uid ();
  range_insn_block = (basic_block *) xcalloc (range_max_uid,
					      sizeof (basic_block));
  for (i = 0; i < n_basic_blocks; i++)
    {
      basic_block bb = BASIC_BLOCK (i);
      rtx insn;

      for (insn = bb->head; ; insn = NEXT_INSN (insn))
	{
	  range_insn_block[INSN_UID (insn)] = bb;
	  if (insn == bb->end)
	    break;
	}
    }
}

/* Return the first insn at or after INSN (if FORWARD) or at or before
   INSN that belongs to a basic block, or NULL_RTX.  */

static rtx
range_block_insn (insn, forward)
     rtx insn;
     int forward;
{
  for (; insn; insn = forward ? NEXT_INSN (insn) : PREV_INSN (insn))
    if (RANGE_BLOCK (insn))
      return insn;
  return NULL_RTX;
}

/* Return nonzero if INSN is the end of an innermost loop, in the scope in
   which the loop starts.  */

static int
range_inner_end_p (insn)
     rtx insn;
{
  int scope = 0;

  if (GET_CODE (insn) != NOTE
      || NOTE_LINE_NUMBER (insn) != NOTE_INSN_LOOP_END)
    return 0;

  while ((insn = PREV_INSN (insn)) != 0)
    if (GET_CODE (insn) == NOTE)
      switch (NOTE_LINE_NUMBER (insn))
	{
	case NOTE_INSN_LOOP_BEG:
	  return scope == 0;
	case NOTE_INSN_LOOP_END:
	  return 0;
	case NOTE_INSN_BLOCK_BEG:
	  scope--;
	  break;
	case NOTE_INSN_BLOCK_END:
	  scope++;
	  break;
	default:
	  break;
	}
  return 0;
}

/* Mark in LIVE the registers set or clobbered by X.  */

static void
range_mark_set (x, live)
     rtx x;
     regset live;
{
  rtx dest;
  int regno, i;

  if (GET_CODE (x) == PARALLEL)
    {
      for (i = XVECLEN (x, 0) - 1; i >= 0; i--)
	range_mark_set (XVECEXP (x, 0, i), live);
      return;
    }

  if (GET_CODE (x) != SET && GET_CODE (x) != CLOBBER)
    return;

  dest = SET_DEST (x);
  while (GET_CODE (dest) == SUBREG || GET_CODE (dest) == ZERO_EXTRACT
	 || GET_CODE (dest) == SIGN_EXTRACT
	 || GET_CODE (dest) == STRICT_LOW_PART)
    dest = XEXP (dest, 0);

  if (GET_CODE (dest) != REG)
    return;

  regno = REGNO (dest);
  if (regno < FIRST_PSEUDO_REGISTER)
    {
      i = HARD_REGNO_NREGS (regno, GET_MODE (dest));
      while (--i >= 0)
	SET_REGNO_REG_SET (live, regno + i);
    }
  else
    SET_REGNO_REG_SET (live, regno);
}

/* Update LIVE, the registers live before INSN, to the registers live
   after it.  */

static void
range_update_live (insn, live)
     rtx insn;
     regset live;
{
  rtx note;

  for (note = REG_NOTES (insn); note; note = XEXP (note, 1))
    if (REG_NOTE_KIND (note) == REG_DEAD
	&& GET_CODE (XEXP (note, 0)) == REG)
      {
	int regno = REGNO (XEXP (note, 0));
	int i = (regno < FIRST_PSEUDO_REGISTER
		 ? HARD_REGNO_NREGS (regno, GET_MODE (XEXP (note, 0))) : 1);
	while (--i >= 0)
	  CLEAR_REGNO_REG_SET (live, regno + i);
      }

  range_mark_set (PATTERN (insn), live);
}

/* Store in LIVE the registers live just before INSN: those live at the
   start of the basic block INSN is in, updated by the insns of the block
   before INSN.  If INSN is between blocks, use the last block before it
   (the registers live at its end, as far as its insns tell), or if NEXT,
   the first one after it (the registers live at its start).  */

static void
range_live_before (insn, live, next)
     rtx insn;
     regset live;
     int next;
{
  rtx x;
  basic_block bb;

  CLEAR_REG_SET (live);

  /* Between the blocks, the end of a range found before them gives the
     registers live at the end of that range.  */
  if (! next)
    for (x = insn; x && ! RANGE_BLOCK (x); x = PREV_INSN (x))
      if (GET_CODE (x) == NOTE
	  && NOTE_LINE_NUMBER (x) == NOTE_INSN_RANGE_END)
	{
	  COPY_REG_SET (live, RANGE_INFO_LIVE_END (NOTE_RANGE_INFO (x)));
	  return;
	}
      else if (range_inner_end_p (x))
	{
	  /* Likewise with an innermost loop that is no range.  */
	  next = 1;
	  break;
	}

  x = range_block_insn (insn, next);
  if (x == NULL_RTX)
    return;

  bb = RANGE_BLOCK (x);
  COPY_REG_SET (live, bb->global_live_at_start);
  if (x != insn && next)
    return;

  for (x = bb->head; x != insn; x = NEXT_INSN (x))
    if (INSN_P (x))
      range_update_live (x, live);
}

/* Print the pseudo registers in LIVE after MSG.  If CONSTANT, mark the
   registers which hold a constant.  */

static void
range_print_live (msg, live, constant)
     const char *msg;
     regset live;
     int constant;
{
  int i;

  range_printf ("%s", msg);
  EXECUTE_IF_SET_IN_REG_SET (live, FIRST_PSEUDO_REGISTER, i,
    {
      range_printf (" %d", i);
      if (constant && REGNO_REG_SET_P (range_constant, i))
	range_printf (" [constant]");
    });
  range_printf ("\n");
}

/* Find the innermost loops of the function whose first insn is F that
   can become a live range, in the order of their NOTE_INSN_LOOP_END.  */

static range_loop
find_ranges (f)
     rtx f;
{
  range_loop first = 0, *last = &first;
  rtx *stack;
  int *inner, *scope;
  int depth = 0, max_depth = 0, scope_depth = 0;
  rtx insn;

  for (insn = f; insn; insn = NEXT_INSN (insn))
    if (GET_CODE (insn) == NOTE
	&& NOTE_LINE_NUMBER (insn) == NOTE_INSN_LOOP_BEG)
      max_depth++;

  stack = (rtx *) alloca ((max_depth + 1) * sizeof (rtx));
  inner = (int *) alloca ((max_depth + 1) * sizeof (int));
  scope = (int *) alloca ((max_depth + 1) * sizeof (int));

  for (insn = f; insn; insn = NEXT_INSN (insn))
    {
      if (GET_CODE (insn) != NOTE)
	continue;

      if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_LOOP_BEG)
	{
	  if (depth > 0)
	    inner[depth - 1] = 1;
	  stack[depth] = insn;
	  inner[depth] = 0;
	  scope[depth] = scope_depth;
	  depth++;
	}
      else if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_BLOCK_BEG)
	scope_depth++;
      else if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_BLOCK_END)
	scope_depth--;
      else if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_LOOP_END && depth > 0)
	{
	  rtx beg = stack[--depth];
	  rtx next, prev, start;
	  range_loop r;

	  if (inner[depth])
	    continue;

	  /* The loop must end in the scope in which it starts.  */
	  if (scope[depth] != scope_depth)
	    continue;

	  /* The loop must start with its label, or a jump to its test.  */
	  for (next = NEXT_INSN (beg);
	       next != insn && GET_CODE (next) == NOTE;
	       next = NEXT_INSN (next))
	    ;
	  if (GET_CODE (next) != CODE_LABEL
	      && ! (GET_CODE (next) == JUMP_INSN && simplejump_p (next)))
	    continue;

	  /* Extend the range back over the insns that precede the loop
	     in the same basic block and scope.  */
	  start = beg;
	  for (prev = PREV_INSN (beg); prev; prev = PREV_INSN (prev))
	    {
	      if (GET_CODE (prev) == NOTE)
		{
		  int kind = NOTE_LINE_NUMBER (prev);
		  if (kind == NOTE_INSN_BLOCK_BEG
		      || kind == NOTE_INSN_BLOCK_END
		      || kind == NOTE_INSN_LOOP_END
		      || kind == NOTE_INSN_FUNCTION_BEG
		      || kind == NOTE_INSN_EH_REGION_BEG
		      || kind == NOTE_INSN_EH_REGION_END
		      || kind == NOTE_INSN_DELETED_LABEL)
		    break;
		}
	      else if (GET_CODE (prev) == INSN)
		start = prev;
	      else
		break;
	    }

	  r = (range_loop) xmalloc (sizeof (struct range_loop_def));
	  r->start = start;
	  r->loop_beg = beg;
	  r->loop_end = insn;
	  r->depth = depth;
	  r->info = NULL_RTX;
	  r->next = 0;
	  *last = r;
	  last = &r->next;
	}
    }

  return first;
}

/* Return nonzero if the range has a jump whose target is not known.  */

static int
range_bad_jumps (r)
     range_loop r;
{
  rtx insn;
  int bad = 0;

  for (insn = r->start; insn != r->loop_end; insn = NEXT_INSN (insn))
    if (GET_CODE (insn) == JUMP_INSN
	&& JUMP_LABEL (insn) == NULL_RTX
	&& GET_CODE (PATTERN (insn)) != RETURN
	&& GET_CODE (PATTERN (insn)) != ADDR_VEC
	&& GET_CODE (PATTERN (insn)) != ADDR_DIFF_VEC)
      {
	range_printf ("Jump to indeterminate label in inner loop\n");
	if (range_file)
	  print_rtl (range_file, PATTERN (insn));
	range_printf ("\n");
	bad = 1;
      }

  return bad;
}

/* Return nonzero if insn INSN uses the label LABEL.  */

static int
range_label_used_p (label, insn)
     rtx label, insn;
{
  return (GET_CODE (insn) == JUMP_INSN
	  && (JUMP_LABEL (insn) == label
	      || reg_mentioned_p (label, PATTERN (insn))));
}

/* Return nonzero if the range is entered or left other than at its
   ends: a label in the range used from outside of it, or a jump to a
   label outside of the range.  */

static int
range_bad_labels (r)
     range_loop r;
{
  int first = get_first_label_num ();
  int n = max_label_num () - first;
  rtx *labels = (rtx *) alloca (n * sizeof (rtx));
  char *inside = (char *) alloca (n);
  int in_range = 0;
  int bad = 0;
  rtx insn, x;
  int i;

  /* The labels of the function by number, and whether each is in the
     range.  */
  memset (labels, 0, n * sizeof (rtx));
  for (insn = get_insns (); insn; insn = NEXT_INSN (insn))
    {
      if (insn == r->start)
	in_range = 1;
      else if (insn == r->loop_end)
	in_range = 0;

      if (GET_CODE (insn) == CODE_LABEL)
	{
	  labels[CODE_LABEL_NUMBER (insn) - first] = insn;
	  inside[CODE_LABEL_NUMBER (insn) - first] = in_range;
	}
    }

  for (i = 0; i < n; i++)
    {
      rtx label = labels[i];

      if (label == 0)
	continue;

      if (inside[i])
	{
	  int refs = 0;

	  for (x = r->start; x != r->loop_end; x = NEXT_INSN (x))
	    if (INSN_P (x)
		&& range_label_used_p (label, x))
	      refs++;

	  if (refs != LABEL_NUSES (label))
	    {
	      range_printf ("label %d had %d references, only %d were in loop.\n",
			    CODE_LABEL_NUMBER (label), LABEL_NUSES (label),
			    refs);
	      bad = 1;
	    }
	}
      else
	{
	  for (x = r->start; x != r->loop_end; x = NEXT_INSN (x))
	    if (GET_CODE (x) == JUMP_INSN && JUMP_LABEL (x) == label)
	      break;

	  if (x != r->loop_end)
	    {
	      range_printf ("label %d was outside of the loop.\n",
			    CODE_LABEL_NUMBER (label));
	      bad = 1;
	    }
	}
    }

  return bad;
}

/* Record in RANGE_INNER the pseudo registers referenced in X.  */

static void
range_mark_inner (x)
     rtx x;
{
  const char *fmt;
  int i, j;

  if (GET_CODE (x) == REG)
    {
      if (REGNO (x) >= FIRST_PSEUDO_REGISTER)
	SET_REGNO_REG_SET (range_inner, REGNO (x));
      return;
    }

  fmt = GET_RTX_FORMAT (GET_CODE (x));
  for (i = GET_RTX_LENGTH (GET_CODE (x)) - 1; i >= 0; i--)
    {
      if (fmt[i] == 'e')
	range_mark_inner (XEXP (x, i));
      else if (fmt[i] == 'E')
	for (j = 0; j < XVECLEN (x, i); j++)
	  range_mark_inner (XVECEXP (x, i, j));
    }
}

/* Note a reference to register X in the range.  */

#define RANGE_NOTE_REG(REGNO)				\
  do {							\
    if (range_order[REGNO] < 0)				\
      {							\
	range_order[REGNO] = range_num_regs;		\
	range_regs[range_num_regs++] = (REGNO);		\
      }							\
  } while (0)

/* Count the references to pseudo registers in X, with weight WEIGHT.  */

static void
range_count_refs (x, weight)
     rtx x;
     int weight;
{
  enum rtx_code code;
  const char *fmt;
  int i, j;

  code = GET_CODE (x);
  switch (code)
    {
    case LABEL_REF:
    case SYMBOL_REF:
    case CONST_INT:
    case CONST:
    case CONST_DOUBLE:
    case PC:
    case CC0:
    case ADDR_VEC:
    case ADDR_DIFF_VEC:
    case ASM_INPUT:
      return;

    case REG:
      if (REGNO (x) >= FIRST_PSEUDO_REGISTER)
	{
	  RANGE_NOTE_REG (REGNO (x));
	  range_refs[REGNO (x)] += weight;
	}
      return;

    case SET:
    case CLOBBER:
      range_count_sets (x, weight);
      return;

    default:
      break;
    }

  fmt = GET_RTX_FORMAT (code);
  for (i = 0; i < GET_RTX_LENGTH (code); i++)
    {
      if (fmt[i] == 'e')
	range_count_refs (XEXP (x, i), weight);
      else if (fmt[i] == 'E')
	for (j = 0; j < XVECLEN (x, i); j++)
	  range_count_refs (XVECEXP (x, i, j), weight);
    }
}

/* Count the references in X, a SET or CLOBBER.  */

static void
range_count_sets (x, weight)
     rtx x;
     int weight;
{
  rtx dest = SET_DEST (x);
  int use_dest = 0;

  if (GET_CODE (x) == SET)
    range_count_refs (SET_SRC (x), weight);

  if (GET_CODE (dest) == MEM)
    {
      range_count_refs (XEXP (dest, 0), weight);
      return;
    }

  while (GET_CODE (dest) == SUBREG || GET_CODE (dest) == ZERO_EXTRACT
	 || GET_CODE (dest) == SIGN_EXTRACT
	 || GET_CODE (dest) == STRICT_LOW_PART)
    {
      if (GET_CODE (dest) != SUBREG)
	{
	  use_dest = 1;
	  for (; GET_CODE (dest) != MEM && GET_CODE (dest) != REG
	       && GET_CODE (dest) != SUBREG; dest = XEXP (dest, 0))
	    ;
	  continue;
	}
      dest = SUBREG_REG (dest);
    }

  if (GET_CODE (dest) == REG && REGNO (dest) >= FIRST_PSEUDO_REGISTER)
    {
      RANGE_NOTE_REG (REGNO (dest));
      range_sets[REGNO (dest)]++;
      range_refs[REGNO (dest)] += weight;
      if (use_dest)
	range_refs[REGNO (dest)] += weight;
    }
  else if (GET_CODE (dest) == MEM)
    range_count_refs (XEXP (dest, 0), weight);
}

/* Gather the per register information for range R.  */

static void
range_scan_regs (r)
     range_loop r;
{
  regset live = BITMAP_XMALLOC ();
  regset after = BITMAP_XMALLOC ();
  basic_block cur;
  int nesting = r->depth;
  rtx insn, note;
  int i;

  /* Count the references, sets and deaths.  */
  for (insn = r->start; insn != r->loop_end; insn = NEXT_INSN (insn))
    {
      if (GET_CODE (insn) == NOTE)
	{
	  if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_LOOP_BEG)
	    nesting++;
	  else if (NOTE_LINE_NUMBER (insn) == NOTE_INSN_LOOP_END)
	    nesting--;
	}
      else if (INSN_P (insn))
	{
	  range_count_refs (PATTERN (insn), optimize_size ? 1 : nesting + 2);
	  for (note = REG_NOTES (insn); note; note = XEXP (note, 1))
	    if (REG_NOTE_KIND (note) == REG_DEAD
		&& GET_CODE (XEXP (note, 0)) == REG
		&& REGNO (XEXP (note, 0)) >= FIRST_PSEUDO_REGISTER)
	      range_deaths[REGNO (XEXP (note, 0))]++;
	}
    }

  /* Count the insns and calls each register is live across.  The live
     registers are taken from the start of each block the scan enters;
     the scan starts out in block 0, so a range starting in a later
     block counts from the start of that block, not from the start of
     the range.  */
  range_live_before (r->start, live, 0);
  cur = BASIC_BLOCK (0);
  for (insn = r->start; insn != r->loop_end; insn = NEXT_INSN (insn))
    {
      basic_block bb = RANGE_BLOCK (insn);

      if (bb && (bb != cur || bb->head == insn))
	{
	  COPY_REG_SET (live, bb->global_live_at_start);
	  cur = bb;
	}

      if (! INSN_P (insn))
	continue;

      COPY_REG_SET (after, live);
      range_update_live (insn, after);

      for (i = 0; i < range_num_regs; i++)
	{
	  int regno = range_regs[i];
	  if (REGNO_REG_SET_P (live, regno) || REGNO_REG_SET_P (after, regno))
	    range_live_length[regno]++;
	  if (GET_CODE (insn) == CALL_INSN
	      && REGNO_REG_SET_P (live, regno)
	      && REGNO_REG_SET_P (after, regno))
	    range_n_calls[regno]++;
	}

      COPY_REG_SET (live, after);
    }

  BITMAP_XFREE (live);
  BITMAP_XFREE (after);
}

/* Record in *PDECL and *PBLOCK each variable in the chain of BLOCKs
   BLOCK and their subblocks whose rtl is REG, and the block it is
   declared in.  */

static void
range_find_decl_1 (block, reg, pdecl, pblock)
     tree block;
     rtx reg;
     tree *pdecl;
     tree *pblock;
{
  tree t;

  for (; block; block = BLOCK_CHAIN (block))
    {
      for (t = BLOCK_VARS (block); t; t = TREE_CHAIN (t))
	if (TREE_CODE (t) == VAR_DECL && DECL_RTL (t) == reg)
	  {
	    *pdecl = t;
	    *pblock = block;
	  }

      range_find_decl_1 (BLOCK_SUBBLOCKS (block), reg, pdecl, pblock);
    }
}

/* Find the user variable held in pseudo register REGNO, and the block it
   is declared in.  If several variables are, as after inlining, the last
   one declared wins: the parameters come first, then the variables of
   the blocks, each block before its subblocks.  */

static void
range_find_decl (regno, pdecl, pblock)
     int regno;
     tree *pdecl;
     tree *pblock;
{
  rtx reg = regno_reg_rtx[regno];
  tree t;

  *pdecl = *pblock = NULL_TREE;
  if (! REG_USERVAR_P (reg))
    return;

  for (t = DECL_ARGUMENTS (current_function_decl); t; t = TREE_CHAIN (t))
    if (DECL_RTL (t) == reg)
      {
	*pdecl = t;
	*pblock = DECL_INITIAL (current_function_decl);
      }

  range_find_decl_1 (DECL_INITIAL (current_function_decl), reg,
		     pdecl, pblock);
}

/* Compare two registers of a range for qsort: the one with more
   references first, then the one with the higher number.  */

static int
range_compare_regs (v1p, v2p)
     const PTR v1p;
     const PTR v2p;
{
  int r1 = *(int *)v1p, r2 = *(int *)v2p;

  if (range_refs[r1] != range_refs[r2])
    return range_refs[r2] - range_refs[r1];
  return r2 - r1;
}

/* Add to RANGE_CONSTANT the pseudo registers set only once, to a
   constant, by an insn before STOP.  The ranges are considered in the
   order of their ends, so each call goes on from the insn where the
   one before stopped.  */

static void
range_find_constants (stop)
     rtx stop;
{
  rtx insn, set;

  for (insn = range_constant_end; insn != stop; insn = NEXT_INSN (insn))
    if (INSN_P (insn)
	&& (set = single_set (insn)) != NULL_RTX
	&& GET_CODE (SET_DEST (set)) == REG
	&& REGNO (SET_DEST (set)) >= FIRST_PSEUDO_REGISTER
	&& REG_N_SETS (REGNO (SET_DEST (set))) == 1
	&& CONSTANT_P (SET_SRC (set)))
      SET_REGNO_REG_SET (range_constant, REGNO (SET_DEST (set)));
  range_constant_end = stop;
}

/* Decide whether loop R becomes a live range, and if so, make its
   notes.  Return nonzero if it does.  */

static int
range_consider (r)
     range_loop r;
{
  regset live_start = BITMAP_XMALLOC ();
  regset live_end = BITMAP_XMALLOC ();
  rtx insn, next;
  int bad, i, n;
  int ninsns = 0, ncalls = 0;
  int printed = 0;
  rtvec regs;
  bitmap bstart, bend;
  basic_block bb_start, bb_end;

  range_printf ("\nPossible range from %d to %d (inner range %d to %d)\n",
		INSN_UID (r->start), INSN_UID (r->loop_end),
		INSN_UID (r->loop_beg), INSN_UID (r->loop_end));

  range_find_constants (r->loop_end);
  range_live_before (r->start, live_start, 0);
  next = NEXT_INSN (r->loop_end);
  if (next)
    range_live_before (next, live_end, 1);

  range_print_live ("Live at start: ", live_start, 1);
  range_print_live ("Live at end:   ", live_end, 0);

  if (range_bad_jumps (r))
    {
      BITMAP_XFREE (live_start);
      BITMAP_XFREE (live_end);
      return 0;
    }

  bad = range_bad_labels (r);
  printed = bad;

  /* The registers referenced within the loop.  */
  CLEAR_REG_SET (range_inner);
  for (insn = r->loop_beg; insn != r->loop_end; insn = NEXT_INSN (insn))
    if (INSN_P (insn))
      range_mark_inner (PATTERN (insn));

  for (insn = r->start; insn != r->loop_end; insn = NEXT_INSN (insn))
    if (INSN_P (insn))
      {
	ninsns++;
	if (GET_CODE (insn) == CALL_INSN)
	  ncalls++;
      }

  range_num_regs = 0;
  range_scan_regs (r);

  for (i = FIRST_PSEUDO_REGISTER; i < max_reg_num (); i++)
    if (REGNO_REG_SET_P (range_inner, i))
      {
	if (REG_BASIC_BLOCK (i) >= 0)
	  {
	    range_printf ("Skipping %d due to being used in a single basic block\n",
			  i);
	    CLEAR_REGNO_REG_SET (range_inner, i);
	    printed = 1;
	  }
	else if (REG_N_REFS (i) <= range_refs[i]
		 || REG_N_SETS (i) <= range_sets[i])
	  {
	    range_printf ("Skipping %d due to being used only in range\n", i);
	    CLEAR_REGNO_REG_SET (range_inner, i);
	    printed = 1;
	  }
      }

  n = 0;
  for (i = 0; i < range_num_regs; i++)
    if (REGNO_REG_SET_P (range_inner, range_regs[i]))
      n++;

  if (n == 0)
    range_printf ("No registers found in loop\n");

  if (printed)
    range_printf ("\n");

  if (n == 0 || bad)
    {
      for (i = 0; i < range_num_regs; i++)
	{
	  int regno = range_regs[i];
	  range_order[regno] = -1;
	  range_refs[regno] = range_sets[regno] = range_deaths[regno] = 0;
	  range_live_length[regno] = range_n_calls[regno] = 0;
	}
      BITMAP_XFREE (live_start);
      BITMAP_XFREE (live_end);
      return 0;
    }

  /* The registers referenced most often come first.  */
  qsort (range_regs, range_num_regs, sizeof (int), range_compare_regs);

  regs = rtvec_alloc (n);
  n = 0;
  for (i = 0; i < range_num_regs; i++)
    {
      int regno = range_regs[i];

      if (REGNO_REG_SET_P (range_inner, regno))
	{
	  int flags = 0;
	  tree decl, block;

	  /* A constant copied in at the start of the range.  */
	  if (REGNO_REG_SET_P (live_start, regno))
	    {
	      flags |= LIVE_RANGE_COPYIN;
	      if (REGNO_REG_SET_P (range_constant, regno))
		flags |= LIVE_RANGE_CONST;
	    }
	  if (REGNO_REG_SET_P (live_end, regno))
	    flags |= LIVE_RANGE_COPYOUT;

	  range_find_decl (regno, &decl, &block);
	  RTVEC_ELT (regs, n++)
	    = gen_rtx_RANGE_REG (VOIDmode, regno, -1, range_refs[regno],
				 range_sets[regno], range_deaths[regno],
				 flags, range_live_length[regno],
				 range_n_calls[regno], decl, block);
	}

      range_order[regno] = -1;
      range_refs[regno] = range_sets[regno] = range_deaths[regno] = 0;
      range_live_length[regno] = range_n_calls[regno] = 0;
    }

  bstart = BITMAP_OBSTACK_ALLOC (&flow_obstack);
  bend = BITMAP_OBSTACK_ALLOC (&flow_obstack);
  bitmap_copy (bstart, live_start);
  bitmap_copy (bend, live_end);

  bb_start = RANGE_BLOCK (range_block_insn (r->start, 1));
  bb_end = RANGE_BLOCK (range_block_insn (r->loop_end, 0));
  r->info = gen_rtx_RANGE_INFO (VOIDmode, NULL_RTX, NULL_RTX, regs,
				ncalls, ninsns, range_max_unique++,
				bb_start->index, bb_end->index,
				r->depth, bstart, bend, 0, 0);

  RANGE_INFO_NOTE_START (r->info) = emit_note_before (NOTE_INSN_RANGE_BEG,
						      r->start);
  RANGE_INFO_NOTE_END (r->info) = emit_note_after (NOTE_INSN_RANGE_END,
						   r->loop_end);
  NOTE_RANGE_INFO (RANGE_INFO_NOTE_START (r->info)) = r->info;
  NOTE_RANGE_INFO (RANGE_INFO_NOTE_END (r->info)) = r->info;

  BITMAP_XFREE (live_start);
  BITMAP_XFREE (live_end);
  return 1;
}

/* Replace in X the registers that have a copy in MAP.  */

static rtx
range_replace_regs (x, map)
     rtx x;
     rtx *map;
{
  enum rtx_code code;
  const char *fmt;
  int i, j;

  if (x == 0)
    return x;

  code = GET_CODE (x);
  if (code == REG)
    {
      if (REGNO (x) >= FIRST_PSEUDO_REGISTER && map[REGNO (x)])
	return map[REGNO (x)];
      return x;
    }

  fmt = GET_RTX_FORMAT (code);
  for (i = GET_RTX_LENGTH (code) - 1; i >= 0; i--)
    {
      if (fmt[i] == 'e')
	XEXP (x, i) = range_replace_regs (XEXP (x, i), map);
      else if (fmt[i] == 'E')
	for (j = 0; j < XVECLEN (x, i); j++)
	  XVECEXP (x, i, j) = range_replace_regs (XVECEXP (x, i, j), map);
    }

  return x;
}

/* Give the registers of range R their new pseudo registers.  */

static void
range_split (r)
     range_loop r;
{
  rtx info = r->info;
  /* The operands of an asm with several outputs are shared, so that the
     new registers are looked up too.  */
  int nregs = max_reg_num () + RANGE_INFO_NUM_REGS (info);
  rtx *map = (rtx *) alloca (nregs * sizeof (rtx));
  rtx insn;
  int i;

  memset (map, 0, nregs * sizeof (rtx));
  for (i = 0; i < RANGE_INFO_NUM_REGS (info); i++)
    {
      int regno = RANGE_REG_PSEUDO (info, i);
      rtx old = regno_reg_rtx[regno];
      rtx new = gen_reg_rtx (GET_MODE (old));

      REG_USERVAR_P (new) = REG_USERVAR_P (old);
      REG_LOOP_TEST_P (new) = REG_LOOP_TEST_P (old);
      RTX_UNCHANGING_P (new) = RTX_UNCHANGING_P (old);
      RANGE_REG_COPY (info, i) = REGNO (new);
      map[regno] = new;
    }

  for (insn = RANGE_INFO_NOTE_START (info);
       insn != RANGE_INFO_NOTE_END (info);
       insn = NEXT_INSN (insn))
    if (INSN_P (insn))
      {
	rtx note;

	/* A note that is one of the registers is renamed with it.  The
	   registers within the value of a REG_EQUAL or REG_EQUIV note keep
	   their names.  Such a value varies, and
	   local-alloc makes an equivalence only of a value that does
	   not.  */
	PATTERN (insn) = range_replace_regs (PATTERN (insn), map);
	for (note = REG_NOTES (insn); note; note = XEXP (note, 1))
	  if (REG_NOTE_KIND (note) != REG_NONNEG
	      && XEXP (note, 0) && GET_CODE (XEXP (note, 0)) == REG)
	    XEXP (note, 0) = range_replace_regs (XEXP (note, 0), map);
      }
}

/* Return nonzero if range R has copies that are not within a basic block:
   copies out, or copies in at the start of the loop.  */

static int
range_copies_between_blocks_p (r)
     range_loop r;
{
  rtx info = r->info;
  int i;

  for (i = 0; i < RANGE_INFO_NUM_REGS (info); i++)
    if ((RANGE_REG_COPY_FLAGS (info, i) & LIVE_RANGE_COPYOUT)
	|| ((RANGE_REG_COPY_FLAGS (info, i) & LIVE_RANGE_COPYIN)
	    && r->start == r->loop_beg))
      return 1;

  return 0;
}

/* Give the registers of range R their copies.  The copies in follow the
   start note of the range and the copies out precede its end note, in
   the order of the registers.  */

static void
range_emit_copies (r)
     range_loop r;
{
  rtx info = r->info;
  rtx last_in = RANGE_INFO_NOTE_START (info);
  rtx last_out = RANGE_INFO_NOTE_END (info);
  int i;

  for (i = 0; i < RANGE_INFO_NUM_REGS (info); i++)
    {
      int flags = RANGE_REG_COPY_FLAGS (info, i);
      rtx old = regno_reg_rtx[RANGE_REG_PSEUDO (info, i)];
      rtx new = regno_reg_rtx[RANGE_REG_COPY (info, i)];
      rtx seq;

      if (flags & LIVE_RANGE_COPYIN)
	{
	  start_sequence ();
	  emit_move_insn (new, old);
	  seq = gen_sequence ();
	  end_sequence ();
	  last_in = emit_insn_after (seq, last_in);
	  /* The copy gets a REG_EQUAL note of its own source, which dies
	     there.  */
	  REG_NOTES (last_in)
	    = gen_rtx_EXPR_LIST (REG_EQUAL, old,
				 gen_rtx_EXPR_LIST (REG_DEAD, old,
						    REG_NOTES (last_in)));
	}

      if (flags & LIVE_RANGE_COPYOUT)
	{
	  start_sequence ();
	  emit_move_insn (old, new);
	  seq = gen_sequence ();
	  end_sequence ();
	  last_out = emit_insn_before (seq, last_out);
	  REG_NOTES (last_out) = gen_rtx_EXPR_LIST (REG_DEAD, new,
						    REG_NOTES (last_out));
	}
    }
}

/* Note which registers range R split and made, and print them.  */

static void
range_update_regs (r)
     range_loop r;
{
  rtx info = r->info;
  int i;

  range_printf (":: range #%d start, %d calls, loop depth %d\n",
		RANGE_INFO_UNIQUE (info), RANGE_INFO_NCALLS (info),
		RANGE_INFO_LOOP_DEPTH (info));

  for (i = 0; i < RANGE_INFO_NUM_REGS (info); i++)
    {
      int old = RANGE_REG_PSEUDO (info, i);
      int new = RANGE_REG_COPY (info, i);
      int flags = RANGE_REG_COPY_FLAGS (info, i);
      tree decl = RANGE_REG_SYMBOL_NODE (info, i);

      REG_LIVE_RANGE (new) = REG_LIVE_RANGE_COPY;
      REG_LIVE_RANGE (old) = REG_LIVE_RANGE_CANDIDATE;

      range_printf (":: reg %d, copy %d, %d ref(s), %d set(s), %d death(s), %d live length, %d calls",
		    old, new, RANGE_REG_REFS (info, i),
		    RANGE_REG_SETS (info, i), RANGE_REG_DEATHS (info, i),
		    RANGE_REG_LIVE_LENGTH (info, i),
		    RANGE_REG_N_CALLS (info, i));
      if (flags & LIVE_RANGE_COPYIN)
	range_printf (", copyin");
      if (flags & LIVE_RANGE_CONST)
	range_printf (", const");
      if (flags & LIVE_RANGE_COPYOUT)
	range_printf (", copyout");
      if (REG_USERVAR_P (regno_reg_rtx[old]))
	{
	  if (decl && DECL_NAME (decl))
	    range_printf (", user [%s]",
			  IDENTIFIER_POINTER (DECL_NAME (decl)));
	  else
	    range_printf (", user");

	  /* The debugger is told where the variable lives in each range,
	     the last range first.  */
	  if (decl && LIVE_RANGE_GDB_P)
	    DECL_LIVE_RANGE_RTL (decl)
	      = gen_rtx_INSN_LIST (VOIDmode, RANGE_INFO_NOTE_START (info),
				   DECL_LIVE_RANGE_RTL (decl));
	}
      if (REG_POINTER (regno_reg_rtx[old]))
	range_printf (", ptr");
      range_printf ("\n");
    }
  range_printf ("\n");
}

/* Undo the live range whose RANGE_INFO is INFO, except for the copies that
   are marked in KEEP: delete the copy insns, give the insns within the range
   back the original pseudo registers, and take the registers out of the
   range.  */

void
undo_live_range (info, keep)
     rtx info;
     const char *keep;
{
  rtx *map = (rtx *) alloca (max_reg_num () * sizeof (rtx));
  rtx insn, set;
  rtvec regs;
  int i, n = 0;

  memset (map, 0, max_reg_num () * sizeof (rtx));
  for (i = 0; i < RANGE_INFO_NUM_REGS (info); i++)
    {
      int old = RANGE_REG_PSEUDO (info, i);
      int new = RANGE_REG_COPY (info, i);

      if (keep[new])
	{
	  n++;
	  continue;
	}

      map[new] = regno_reg_rtx[old];
      REG_N_REFS (new) = REG_N_SETS (new) = REG_N_DEATHS (new) = 0;
      REG_LIVE_LENGTH (new) = REG_N_CALLS_CROSSED (new) = 0;
      REG_LIVE_RANGE (new) = 0;
      reg_renumber[new] = -1;
    }

  for (insn = NEXT_INSN (RANGE_INFO_NOTE_START (info));
       insn != RANGE_INFO_NOTE_END (info);
       insn = NEXT_INSN (insn))
    if (INSN_P (insn))
      {
	rtx note;

	/* The copies in and out of the range.  */
	if ((set = single_set (insn)) != NULL_RTX
	    && GET_CODE (SET_DEST (set)) == REG
	    && GET_CODE (SET_SRC (set)) == REG
	    && ((map[REGNO (SET_DEST (set))]
		 && map[REGNO (SET_DEST (set))] == SET_SRC (set))
		|| (map[REGNO (SET_SRC (set))]
		    && map[REGNO (SET_SRC (set))] == SET_DEST (set))))
	  {
	    PUT_CODE (insn, NOTE);
	    NOTE_LINE_NUMBER (insn) = NOTE_INSN_DELETED;
	    NOTE_SOURCE_FILE (insn) = 0;
	    continue;
	  }

	PATTERN (insn) = range_replace_regs (PATTERN (insn), map);
	for (note = REG_NOTES (insn); note; note = XEXP (note, 1))
	  if (REG_NOTE_KIND (note) != REG_NONNEG
	      && XEXP (note, 0) && GET_CODE (XEXP (note, 0)) == REG)
	    XEXP (note, 0) = range_replace_regs (XEXP (note, 0), map);
      }

  regs = rtvec_alloc (n);
  for (i = RANGE_INFO_NUM_REGS (info) - 1; i >= 0; i--)
    if (keep[RANGE_REG_COPY (info, i)])
      RTVEC_ELT (regs, --n) = RANGE_INFO_REGS_REG (info, i);
  XVEC (info, 2) = regs;
}

/* Split the live ranges of the pseudo registers used in the innermost
   loops of the function whose first insn is F.  Write a report to FILE
   if it is nonzero.  Return nonzero if there is a split one.  The basic
   blocks and the life information are out of date then.  */

static int
range_split_all (f)
     rtx f;
{
  range_loop ranges, r, next;
  int nregs = max_reg_num ();
  int nranges = 0, between = 0;
  int i;

  if (current_function_has_nonlocal_label)
    {
      range_printf ("Function has nonlocal label, skipping live range splitting\n");
      return 0;
    }
  if (current_function_has_nonlocal_goto)
    {
      range_printf ("Function has nonlocal goto, skipping live range splitting\n");
      return 0;
    }
  if (current_function_calls_setjmp)
    {
      range_printf ("Function has calls setjmp, skipping live range splitting\n");
      return 0;
    }

  ranges = find_ranges (f);
  if (ranges == 0)
    return 0;

  range_compute_blocks ();

  range_refs = (int *) xcalloc (nregs, sizeof (int));
  range_sets = (int *) xcalloc (nregs, sizeof (int));
  range_deaths = (int *) xcalloc (nregs, sizeof (int));
  range_live_length = (int *) xcalloc (nregs, sizeof (int));
  range_n_calls = (int *) xcalloc (nregs, sizeof (int));
  range_order = (int *) xmalloc (nregs * sizeof (int));
  range_regs = (int *) xmalloc (nregs * sizeof (int));
  for (i = 0; i < nregs; i++)
    range_order[i] = -1;
  range_inner = BITMAP_XMALLOC ();
  range_constant = BITMAP_XMALLOC ();
  range_constant_end = get_insns ();

  for (r = ranges; r; r = r->next)
    nranges += range_consider (r);

  free (range_refs);
  free (range_sets);
  free (range_deaths);
  free (range_live_length);
  free (range_n_calls);
  free (range_order);
  free (range_regs);
  BITMAP_XFREE (range_inner);
  BITMAP_XFREE (range_constant);
  free (range_insn_block);
  range_insn_block = 0;

  if (nranges != 0)
    {
      /* Make the new registers, use them within the ranges, and copy the
	 values in and out.  */
      no_new_pseudos = 0;
      for (r = ranges; r; r = r->next)
	if (r->info)
	  range_split (r);
      for (r = ranges; r; r = r->next)
	if (r->info)
	  {
	    if (range_copies_between_blocks_p (r))
	      between = 1;
	    range_emit_copies (r);
	  }

      /* Mark the start of each of the old blocks if there are new insns
	 between them.  These notes keep line number notes apart that the
	 second scheduling pass would combine.  */
      if (between)
	for (i = 0; i < n_basic_blocks; i++)
	  {
	    rtx head = BLOCK_HEAD (i);

	    if (PREV_INSN (head) != 0
		&& GET_CODE (PREV_INSN (head)) == NOTE
		&& (NOTE_LINE_NUMBER (PREV_INSN (head))
		    == NOTE_INSN_FUNCTION_BEG))
	      head = PREV_INSN (head);
	    emit_note_before (NOTE_INSN_LIVE, head);
	  }
      no_new_pseudos = 1;

      /* Update the register information.  */
      max_regno = max_reg_num ();
      allocate_reg_info (max_regno, FALSE, FALSE);
      for (r = ranges; r; r = r->next)
	if (r->info)
	  range_update_regs (r);
    }

  for (r = ranges; r; r = next)
    {
      next = r->next;
      free (r);
    }

  return nranges != 0 && between;
}

/* Split the live ranges of the function whose first insn is F, and compute
   its basic blocks and the life information again.  Write a report to FILE
   if it is nonzero.

   The edges between the new basic blocks have no probabilities, so the
   notes of the branches go too.  */

void
live_range (f, file)
     rtx f;
     FILE *file;
{
  int split;
  rtx insn;

  range_file = file;

  /* The passes since life analysis have changed the number of references of
     registers and the blocks that they are used in.  */
  recompute_reg_usage (f, ! optimize_size);
  split = range_split_all (f);

  for (insn = f; insn; insn = NEXT_INSN (insn))
    if (GET_CODE (insn) == JUMP_INSN)
      {
	rtx note = find_reg_note (insn, REG_BR_PROB, NULL_RTX);

	if (note)
	  remove_note (insn, note);
      }

  find_basic_blocks (f, max_reg_num (), file);
  if (split)
    {
      struct loops loops;

      cleanup_cfg (CLEANUP_EXPENSIVE);
      find_basic_blocks (f, max_reg_num (), file);
      flow_loops_find (&loops, LOOP_TREE);
      flow_loops_free (&loops);
    }
  life_analysis (f, file, PROP_DEATH_NOTES | PROP_REG_INFO);
}
