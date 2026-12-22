	.file	1 "profile-arcs.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	sd	$31,8($sp)
	slt	$15,$4,4
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L2
	move	$16,$4
	.set	macro
	.set	reorder

	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	jal	g
	.set	noreorder
	.set	nomacro
	b	$L10
	lui	$15,%hi($LPBX2) # high
	.set	macro
	.set	reorder

$L2:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,8
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	slt	$15,$4,10
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L11
	move	$2,$16
	.set	macro
	.set	reorder

	b	$L6
$L9:
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,24
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
$L6:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,16
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	addu	$16,$16,$2
	slt	$15,$16,10
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L9
	lui	$15,%hi($LPBX2) # high
	.set	macro
	.set	reorder

	move	$2,$16
$L11:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,32
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	lui	$15,%hi($LPBX2) # high
$L10:
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,40
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$16,0($sp)
	ld	$31,8($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	slt	$15,$4,4
	movn	$5,$4,$15
	move	$2,$5
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,48
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 7/0, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$18,16($sp)
	sd	$19,24($sp)
	sd	$20,32($sp)
	sd	$21,40($sp)
	sd	$31,48($sp)
	move	$17,$4
	move	$18,$5
	move	$16,$0
	.set	noreorder
	.set	nomacro
	blez	$5,$L31
	move	$2,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(a) # high
	addiu	$20,$15,%lo(a) # low
	li	$19,2			# 0x2
	li	$21,4			# 0x4
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,56
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sll	$15,$16,2
$L33:
	addu	$15,$15,$17
	lw	$14,0($15)
	andi	$15,$14,0x1
	.set	noreorder
	.set	nomacro
	beql	$15,$0,$L20
	sll	$15,$16,2
	.set	macro
	.set	reorder

	sll	$15,$14,2
	addu	$15,$15,$20
	lw	$15,0($15)
	addu	$2,$2,$15
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	.set	noreorder
	.set	nomacro
	b	$L32
	addu	$15,$15,64
	.set	macro
	.set	reorder

$L20:
	addu	$15,$15,$17
	lw	$14,0($15)
	.set	noreorder
	.set	nomacro
	beq	$14,$19,$L24
	slt	$15,$14,3
	.set	macro
	.set	reorder

	beq	$15,$0,$L28
	.set	noreorder
	.set	nomacro
	beql	$14,$0,$L23
	addu	$2,$2,-1
	.set	macro
	.set	reorder

	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	.set	noreorder
	.set	nomacro
	b	$L32
	addu	$15,$15,80
	.set	macro
	.set	reorder

$L28:
	.set	noreorder
	.set	nomacro
	beq	$14,$21,$L15
	lui	$15,%hi($LPBX2) # high
	.set	macro
	.set	reorder

	addiu	$15,$15,%lo($LPBX2) # low
	.set	noreorder
	.set	nomacro
	b	$L32
	addu	$15,$15,88
	.set	macro
	.set	reorder

$L23:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	.set	noreorder
	.set	nomacro
	b	$L32
	addu	$15,$15,96
	.set	macro
	.set	reorder

$L24:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,72
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$2
	.set	macro
	.set	reorder

	sll	$15,$2,1
	addu	$2,$15,$2
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,104
$L32:
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	addu	$16,$16,1
	slt	$15,$16,$18
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L33
	sll	$15,$16,2
	.set	macro
	.set	reorder

$L31:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,112
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
$L15:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,120
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$31,48($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.ent	_GLOBAL__I_f1GCOV
_GLOBAL__I_f1GCOV:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	lui	$4,%hi($LPBX0) # high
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

	.end	_GLOBAL__I_f1GCOV
	.size	_GLOBAL__I_f1GCOV, .-_GLOBAL__I_f1GCOV
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_f1GCOV
	.data
	.align	4
$LPBX0:
	.dword	0x0
	.word	$LPBX1
	.word	$LPBX2
	.dword	0x10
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
	.space	128
	.previous
