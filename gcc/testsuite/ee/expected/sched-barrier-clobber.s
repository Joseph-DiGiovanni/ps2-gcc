	.file	1 "sched-barrier-clobber.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,24($sp)
	sd	$17,8($sp)
	lui	$16,%hi($LPBX2) # high
	sd	$18,16($sp)
	addiu	$16,$16,%lo($LPBX2) # low
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $16
	.set reorder
	.set at
	sll	$6,$6,24
	l.s	$f12,4($5)
	sra	$6,$6,24
	lui	$15,%hi(ga) # high
	addiu	$15,$15,%lo(ga) # low
	sll	$6,$6,2
	addu	$6,$6,$15
	move	$17,$7
	l.s	$f13,0($6)
	move	$18,$5
	.set	noreorder
	.set	nomacro
	jal	e
	addu	$16,$16,8
	.set	macro
	.set	reorder

	srl	$15,$17,1
	andi	$7,$17,0x1
	.set	noreorder
	.set	nomacro
	bltz	$17,$L3
	or	$7,$7,$15
	.set	macro
	.set	reorder

	mtc1	$17,$f1
	cvt.s.w $f1,$f1
	l.s	$f0,8($18)
$L4:
	lui	$14,%hi(gi) # high
	sub.s	$f0,$f0,$f1
	cvt.w.s $f1,$f0
	mfc1	$15,$f1
	sw	$15,%lo(gi)($14)
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,16
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L3:
	mtc1	$7,$f1
	cvt.s.w $f1,$f1
	add.s	$f1,$f1,$f1
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $16
	.set reorder
	.set at
	.set	noreorder
	.set	nomacro
	b	$L4
	l.s	$f0,8($18)
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	g
	.ent	g
g:
	.frame	$sp,48,$31		# vars= 0, regs= 4/1, args= 0, extra= 0
	.mask	0x80070000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,48
	sd	$16,0($sp)
	li	$15,-1			# 0xffffffffffffffff
	sd	$17,8($sp)
	sd	$18,16($sp)
	addu	$16,$5,-1
	sd	$31,24($sp)
	s.s	$f20,32($sp)
	.set	noreorder
	.set	nomacro
	beq	$16,$15,$L11
	move	$2,$0
	.set	macro
	.set	reorder

	sll	$15,$16,2
	li	$18,-1			# 0xffffffffffffffff
	addu	$17,$15,$4
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,24
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
$L9:
	mtc1	$2,$f20
	lwc1	$f12,0($17)
	cvt.s.w $f20,$f20
	cvt.s.w $f12,$f12
	.set	noreorder
	.set	nomacro
	jal	e
	mov.s	$f13,$f20
	.set	macro
	.set	reorder

	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$14,$15,32
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $14
	.set reorder
	.set at
	add.s	$f20,$f20,$f0
	addu	$17,$17,-4
	addu	$16,$16,-1
	cvt.w.s $f0,$f20
	.set	noreorder
	.set	nomacro
	bne	$16,$18,$L9
	mfc1	$2,$f0
	.set	macro
	.set	reorder

	addu	$15,$15,40
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
$L11:
	lui	$15,%hi($LPBX2) # high
	addiu	$15,$15,%lo($LPBX2) # low
	addu	$15,$15,48
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	l.s	$f20,32($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	g
	.size	g, .-g
	.align	2
	.p2align 3,,7
	.ent	_GLOBAL__I_fGCOV
_GLOBAL__I_fGCOV:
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

	.end	_GLOBAL__I_fGCOV
	.size	_GLOBAL__I_fGCOV, .-_GLOBAL__I_fGCOV
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_fGCOV
	.data
	.align	4
$LPBX0:
	.dword	0x0
	.word	$LPBX1
	.word	$LPBX2
	.dword	0x7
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
	.space	56
	.previous
