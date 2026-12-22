	.file	1 "pre-split-args.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-split-args.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(gp) # high
	lui	$9,%hi(gf) # high
	lw	$3,%lo(gp)($2)
	lui	$7,%hi(gi) # high
	l.s	$f1,%lo(gf)($9)
	lui	$2,%hi(ga) # high
	l.s	$f0,4($3)
	addiu	$2,$2,%lo(ga) # low
	sll	$3,$4,2
	lw	$6,%lo(gi)($7)
	mul.s	$f0,$f0,$f1
	addu	$3,$3,$2
	ori	$8,$5,0x1
	slt	$4,$4,$6
	cvt.w.s $f1,$f0
	s.s	$f1,0($3)
	.p2align 3
$L6:
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$0,$L6
	l.s	$f0,%lo(gf)($9)
	lw	$2,%lo(gi)($7)
	cvt.w.s $f1,$f0
	mfc1	$4,$f1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L8
	lui	$3,%hi(gs+8) # high
	.set	macro
	.set	reorder

	lw	$2,%lo(gs+8)($3)
	#nop
	mult	$2,$4,$2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L9
	move	$2,$8
	.set	macro
	.set	reorder

	b	$L14
	.p2align 2
$L8:
	mult	$2,$5,$4
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L14
	move	$2,$8
	.set	macro
	.set	reorder

$L9:
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L14
	move	$2,$8
	.set	macro
	.set	reorder

	li.d	$3,2.50000000000000000000e-1
	lui	$2,%hi(gd) # high
	sd	$3,%lo(gd)($2)
	move	$2,$8
$L14:
	j	$31
	.end	f1
