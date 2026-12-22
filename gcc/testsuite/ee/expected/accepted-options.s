	.file	1 "accepted-options.c"
	.section .mdebug.eabi64
	.previous

 # -G value = 8, Arch = R5900, ISA = 3
 # GNU C version 3.2-ee-040921 (ee)
 #	compiled by GNU C version 3.2.2 20030222 (Red Hat Linux 3.2.2-5).
 # options passed:  -lang-c -O2 -fdelay-postincrement -fgcse-libcall -frcsp
 # -Wlongjmp-clobbers -fverbose-asm
 # options enabled:  -fdefer-pop -fomit-frame-pointer
 # -foptimize-sibling-calls -fcse-follow-jumps -fcse-skip-blocks
 # -fexpensive-optimizations -fthread-jumps -fstrength-reduce -fpeephole
 # -fforce-mem -ffunction-cse -fkeep-static-consts -fcaller-saves
 # -freg-struct-return -fdelayed-branch -fgcse -fgcse-lm -fgcse-sm
 # -frerun-cse-after-loop -frerun-loop-opt -fdelete-null-pointer-checks
 # -fschedule-insns -fschedule-insns2 -fsched-interblock -fsched-spec
 # -fbranch-count-reg -freorder-blocks -fcprop-registers -fcommon
 # -fverbose-asm -fgnu-linker -fregmove -foptimize-register-move
 # -fargument-alias -fstrict-aliasing -fmerge-constants
 # -fzero-initialized-in-bss -fident -fpeephole2 -fguess-branch-probability
 # -fmath-errno -ftrapping-math -fgcse-libcall -frcsp -flive-range
 # -flive-range-gdb -fdelay-postincrement -mlong64 -msplit-addresses
 # -mgpOPT -mgpopt -mhandle-ee-div-pipeline-bug -mtune=R5900 -march=R5900
 # -mno-flush-func_flush_cache -mflush-func=_flush_cache

	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)	 # * p
	lw	$15,0($5)	 # * q
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
