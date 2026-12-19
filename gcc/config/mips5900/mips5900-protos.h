/* Prototypes of target machine for GNU compiler.  MIPS R5900 version.
   Copyright (C) 1989, 1990, 1991, 1992, 1993, 1994, 1995, 1996, 1997, 1998,
   1999, 2001, 2002 Free Software Foundation, Inc.
   Contributed by A. Lichnewsky (lich@inria.inria.fr).
   Changed by Michael Meissner	(meissner@osf.org).
   64 bit r4000 support by Ian Lance Taylor (ian@cygnus.com) and
   Brendan Eich (brendan@microunity.com).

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

#ifndef GCC_MIPS5900_PROTOS_H
#define GCC_MIPS5900_PROTOS_H

extern HOST_WIDE_INT	compute_frame_size PARAMS ((HOST_WIDE_INT));
extern void		mips_asm_file_start PARAMS ((FILE *));
extern int		mips_can_use_return_insn PARAMS ((void));
extern void		mips_declare_object PARAMS ((FILE *, const char *,
						     const char *,
						     const char *, int));
extern void		mips_expand_epilogue PARAMS ((int));
extern int		mips_keep_pseudo_with_call_p PARAMS ((int));
extern void		mips_expand_prologue PARAMS ((void));
extern void		mips_output_filename PARAMS ((FILE *, const char *));
extern void		mips_output_lineno PARAMS ((FILE *, int));
extern void		mips_output_ascii PARAMS ((FILE *, const char *,
						   size_t));
extern struct rtx_def  *mips_function_value PARAMS ((tree, tree));

extern unsigned int	mips_hard_regno_nregs PARAMS ((int,
						       enum machine_mode));
extern int              mips_return_in_memory PARAMS ((tree));

extern struct rtx_def  *function_arg PARAMS ((CUMULATIVE_ARGS *,
					      enum machine_mode, tree, int));
extern void		init_cumulative_args PARAMS ((CUMULATIVE_ARGS *, tree));
extern void		function_arg_advance PARAMS ((CUMULATIVE_ARGS *,
						      enum machine_mode,
						      tree, int));
extern int		function_arg_pass_by_reference
				PARAMS ((CUMULATIVE_ARGS *,
					 enum machine_mode, tree, int));
extern void		mips_setup_incoming_varargs PARAMS ((CUMULATIVE_ARGS *,
							     enum machine_mode,
							     tree, int *,
							     int));
extern void		mips_encode_section_info PARAMS ((tree, int));
extern void		mips_conditional_register_usage PARAMS ((void));
extern tree		mips_build_va_list PARAMS ((void));
extern void		mips_va_start PARAMS ((int, tree, rtx));
extern struct rtx_def  *mips_va_arg PARAMS ((tree, tree));
extern void		mips_select_section PARAMS ((tree, int));
extern void		mips_unique_section PARAMS ((tree, int));

extern void		expand_block_move PARAMS ((rtx *));
extern void		gen_conditional_move PARAMS ((rtx *));
extern void		mips_gen_conditional_trap PARAMS ((rtx *));
extern int		mips_address_cost PARAMS ((rtx));
extern void		mips_count_memory_refs PARAMS ((rtx, int));
extern HOST_WIDE_INT	mips_debugger_offset PARAMS ((rtx, HOST_WIDE_INT));
extern void		mips_profile_hook PARAMS ((void));
extern int		mips_check_split PARAMS ((rtx, enum machine_mode));
extern const char      *mips_move_1word PARAMS ((rtx *, rtx, int));
extern const char      *mips_move_2words PARAMS ((rtx *, rtx));
extern const char      *mips_move_4words PARAMS ((rtx *, rtx));
extern const char      *output_block_move PARAMS ((rtx, rtx *, int,
						   enum block_move_type));
extern void		override_options PARAMS ((void));
extern void		mips_init_expanders PARAMS ((void));
struct insn_chain;
extern void		mips_selected_reload_regs PARAMS ((struct insn_chain *));
extern void		print_operand_address PARAMS ((FILE *, rtx));
extern void		print_operand PARAMS ((FILE *, rtx, int));
extern int		double_memory_operand PARAMS ((rtx,enum machine_mode));
extern const char       *mips_output_conditional_branch PARAMS ((rtx, rtx *,
								 int, int, int,
								 int));
extern int              mips_adjust_insn_length PARAMS ((rtx, int));
extern struct rtx_def  *mips_legitimize_address PARAMS ((rtx,
							 enum machine_mode));
extern enum reg_class	mips_preferred_reload_class PARAMS ((rtx,
							     enum reg_class));
extern int		mips_class_max_nregs PARAMS ((enum reg_class,
						      enum machine_mode));
extern int		mips_register_move_cost PARAMS ((enum machine_mode,
							 enum reg_class,
							 enum reg_class));
extern int		mips_load_const_di PARAMS ((rtx, HOST_WIDE_INT, int));
extern int		mips_const_ok PARAMS ((rtx));
extern int		pic_address_needs_scratch PARAMS ((rtx));
extern int		mips_same_extension_p PARAMS ((rtx, rtx));
extern int		mips_extra_constraint PARAMS ((rtx, int));
extern enum reg_class	mips_secondary_reload_class PARAMS ((enum reg_class,
							     enum machine_mode,
							     rtx, int));
extern void		mips_select_rtx_section PARAMS ((enum machine_mode,
							 rtx));
extern int		se_arith_operand PARAMS ((rtx, enum machine_mode));
extern int              mips_legitimate_address_p PARAMS ((enum machine_mode,
							   rtx, int));

#ifdef RTX_CODE
extern rtx		gen_int_relational PARAMS ((enum rtx_code, rtx, rtx,
						    rtx,int *));
extern void		gen_conditional_branch PARAMS ((rtx *, enum rtx_code));
#endif

#endif /* ! GCC_MIPS5900_PROTOS_H */
