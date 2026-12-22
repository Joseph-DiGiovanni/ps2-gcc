	.file	1 "live-range-unroll.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.text
	.file	2 "live-range-unroll.c"
	.ent	f1
f1:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	lui	$2,%hi(sn+16) # high
	sd	$16,0($sp)
	move	$4,$5
	sw	$0,%lo(sn+16)($2)
	li	$16,6			# 0x6
	sd	$31,16($sp)
	move	$2,$4
	lh	$5,gs
	.p2align 3
$L28:
	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	e2
	addu	$16,$16,-8
	.set	macro
	.set	reorder

	lh	$5,gs
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$4,$2
	.set	macro
	.set	reorder

	lh	$5,gs
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$4,$2
	.set	macro
	.set	reorder

	lh	$5,gs
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$16,$L28
	lh	$5,gs
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	li	$2,8			# 0x8
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,64,$31		# vars= 0, regs= 6/1, args= 0, extra= 0
	.mask	0x80030000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,64
	li	$4,1			# 0x1
	sd	$17,16($sp)
	s.s	$f20,48($sp)
	move	$17,$5
	sd	$16,0($sp)
	mov.s	$f20,$f12
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	eb
	li	$16,1			# 0x1
	.set	macro
	.set	reorder

	move	$3,$2
	.set	noreorder
	.set	nomacro
	beql	$3,$0,$L31
	li	$3,1000			# 0x3e8
	.set	macro
	.set	reorder

	li	$2,10			# 0xa
	.set	noreorder
	.set	nomacro
	beql	$3,$2,$L55
	lui	$2,%hi(gfa) # high
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L54
	lui	$2,%hi(sn+24) # high
	.set	macro
	.set	reorder

	.p2align 2
$L31:
	lw	$4,0($17)
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	lw	$2,8($4)
	#nop
	div	$0,$2,$3
	mflo	$2
	#nop
	#nop
	addu	$2,$2,1
	sll	$2,$2,16
	sra	$16,$2,16
	lui	$2,%hi(gfa) # high
$L55:
	s.s	$f20,%lo(gfa)($2)
	lui	$2,%hi(sn+24) # high
$L54:
	mul.s	$f12,$f20,$f20
	ld	$3,%lo(sn+24)($2)
	lhu	$4,si
	sd	$3,gl
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L43
	move	$2,$0
	.set	macro
	.set	reorder

	move	$2,$0
	.p2align 3
$L43:
	subu	$2,$4,$2
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L47
	move	$2,$0
	.set	macro
	.set	reorder

	li	$2,1			# 0x1
$L47:
	subu	$2,$4,$2
	sll	$2,$2,16
	move	$2,$0
	subu	$2,$4,$2
	sll	$2,$2,16
	sra	$16,$2,16
	mtc1	$16,$f0
	cvt.s.w	$f0,$f0
	add.s	$f0,$f12,$f0
	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	l.s	$f20,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f2
	.section	.sbss
si:
	.align	2
	.space	4
	.previous
	.section	.bss
sn:
	.align	3
	.space	96
	.previous

	.extern	gl, 8
	.extern	gfa, 32
	.extern	gs, 2
