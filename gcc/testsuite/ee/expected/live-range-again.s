	.file	1 "live-range-again.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "live-range-again.c"
	.ent	f1
f1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,24
	subu	$sp,$sp,16
	sra	$4,$4,24
	slt	$2,$2,3
	or	$5,$5,$4
	move	$6,$4
	sll	$5,$5,16
	move	$8,$6
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L22
	sra	$5,$5,16
	.set	macro
	.set	reorder

	lui	$2,%hi(gp) # high
	li	$6,-4			# 0xfffffffffffffffc
	lw	$5,%lo(gp)($2)
	.p2align 3
$L6:
	l.s	$f0,0($5)
	mtc1	$8,$f1
	cvt.s.w	$f1,$f1
	lw	$3,4($5)
	add.s	$f0,$f0,$f0
	and	$3,$3,$6
	mul.s	$f0,$f0,$f1
	cvt.w.s $f1,$f0
	mfc1	$2,$f1
	#nop
	andi	$2,$2,0x3
	or	$3,$3,$2
	.set	noreorder
	.set	nomacro
	b	$L6
	sw	$3,4($5)
	.set	macro
	.set	reorder

	.p2align 3
$L22:
	bne	$5,$0,$L13
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L13
	move	$5,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(gi) # high
	lui	$3,%hi(ga) # high
	lw	$4,%lo(gi)($2)
	addiu	$7,$3,%lo(ga) # low
	.p2align 3
$L25:
	sll	$2,$5,2
	addu	$2,$2,$7
	li	$5,2			# 0x2
	sw	$4,0($2)
	sltu	$3,$5,$6
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L25
	nop
	.set	macro
	.set	reorder

$L13:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f1
