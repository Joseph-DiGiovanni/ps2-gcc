	.file	1 "pre-libcall-args.i"
gcc2_compiled.:
__gnu_compiled_c:
	.data
	.align	3
	.type	 labels.3,@object
labels.3:
	.word	$L3
	.word	$L4
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall-args.c"
	.ent	f1
f1:
	.frame	$sp,80,$31		# vars= 0, regs= 8/1, args= 0, extra= 0
	.mask	0x80070000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,80
	sd	$17,16($sp)
	sd	$31,48($sp)
	lui	$17,%hi(__fixsfdi) # high
	sd	$18,32($sp)
	sd	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$16
	s.s	$f20,64($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	addu	$16,$16,4
$L4:
	addiu	$2,$17,%lo(__fixsfdi) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$16
	sd	$2,0($18)
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$0
	.set	noreorder
	.set	nomacro
	blez	$4,$L12
	move	$6,$0
	.set	macro
	.set	reorder

	cvt.w.s $f0,$f12
	mfc1	$8,$f0
	.p2align 3
$L13:
	lw	$2,0($5)
	#nop
	mult	$3,$2,$8
	addu	$6,$3,$6
	andi	$3,$6,0x4
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L8
	addu	$2,$8,$7
	.set	macro
	.set	reorder

	xor	$6,$6,$2
$L8:
	addu	$7,$7,1
	slt	$2,$7,$4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	addu	$5,$5,4
	.set	macro
	.set	reorder

$L12:
	lui	$2,%hi(gf) # high
	l.s	$f0,%lo(gf)($2)
	#nop
	cvt.w.s $f1,$f0
	mfc1	$2,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	f2
