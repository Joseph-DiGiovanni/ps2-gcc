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
	.frame	$sp,96,$31		# vars= 0, regs= 10/1, args= 0, extra= 0
	.mask	0x800f0000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,96
	sd	$18,32($sp)
	sd	$17,16($sp)
	lui	$18,%hi(__fixsfdi) # high
	sd	$31,64($sp)
	addu	$17,$16,4
	sd	$19,48($sp)
	sd	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$16
	s.s	$f20,80($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	move	$16,$17
	addu	$17,$16,4
$L4:
	addiu	$2,$18,%lo(__fixsfdi) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$16
	sd	$2,0($19)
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
	move	$8,$0
	.set	noreorder
	.set	nomacro
	blez	$4,$L13
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$9,%hi(gf) # high
	sll	$2,$8,2
	.p2align 3
$L15:
	cvt.w.s $f0,$f12
	mfc1	$7,$f0
	addu	$2,$2,$5
	lw	$3,0($2)
	#nop
	mult	$2,$3,$7
	addu	$6,$2,$6
	andi	$2,$6,0x4
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L8
	addu	$2,$7,$8
	.set	macro
	.set	reorder

	xor	$6,$6,$2
$L8:
	addu	$8,$8,1
	slt	$2,$8,$4
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L15
	sll	$2,$8,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L14
	l.s	$f0,%lo(gf)($9)
	.set	macro
	.set	reorder

	.p2align 2
$L13:
	lui	$9,%hi(gf) # high
	l.s	$f0,%lo(gf)($9)
$L14:
	cvt.w.s $f1,$f0
	mfc1	$2,$f1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	f2
