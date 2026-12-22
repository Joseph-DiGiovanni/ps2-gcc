	.file	1 "profile-arcs-main.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	main
	.ent	main
main:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lui	$15,%hi($LPBX2) # high
	sd	$16,0($sp)
	sd	$31,16($sp)
	sd	$17,8($sp)
	addiu	$16,$15,%lo($LPBX2) # low
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $16
	.set reorder
	.set at
	.set	noreorder
	.set	nomacro
	jal	g
	li	$17,3			# 0x3
	.set	macro
	.set	reorder

	addu	$14,$16,8
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L3
	addu	$15,$16,16
	.set	macro
	.set	reorder

	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $14
	.set reorder
	.set at
	.set	noreorder
	.set	nomacro
	jal	g
	li	$4,1			# 0x1
	.set	macro
	.set	reorder

	addu	$17,$2,1
	addu	$15,$16,24
$L3:
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	jal	__bb_exit_func
	lui	$15,%hi($LPBX2) # high
	move	$2,$17
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,32
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	main
	.size	main, .-main
	.align	2
	.p2align 3,,7
	.ent	_GLOBAL__I_mainGCOV
_GLOBAL__I_mainGCOV:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	lui	$4,%hi($LPBX0) # high
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	jal	__bb_init_func
	addiu	$4,$4,%lo($LPBX0) # low
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_GLOBAL__I_mainGCOV
	.size	_GLOBAL__I_mainGCOV, .-_GLOBAL__I_mainGCOV
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_mainGCOV
	.data
	.align	4
$LPBX0:
	.dword	0x0
	.word	$LPBX1
	.word	$LPBX2
	.dword	0x5
	.word	0
	.word	0
	.dword	0x58
	.word	0
	.word	0
	.word	0
	.dword	0x0
$LPBX1:
	.section	.bss
$LPBX2:
	.align	4
	.space	40
	.previous
