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
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$20,64($sp)
	sd	$19,48($sp)
	lui	$20,%hi(fptosi) # high
	sd	$18,32($sp)
	move	$19,$5
	sd	$17,16($sp)
	move	$18,$4
	sd	$16,0($sp)
	move	$17,$0
	sd	$31,80($sp)
	.set	noreorder
	.set	nomacro
	blez	$18,$L12
	move	$16,$0
	.set	macro
	.set	reorder

	addiu	$2,$20,%lo(fptosi) # low
	jal	$31,$2
	move	$4,$2
	move	$5,$19
	.p2align 3
$L13:
	lw	$2,0($5)
	#nop
	mult	$3,$2,$4
	addu	$16,$3,$16
	andi	$3,$16,0x4
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L8
	addu	$2,$4,$17
	.set	macro
	.set	reorder

	xor	$16,$16,$2
$L8:
	addu	$17,$17,1
	slt	$2,$17,$18
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L13
	addu	$5,$5,4
	.set	macro
	.set	reorder

$L12:
	lui	$2,%hi(gf) # high
	l.s	$f12,%lo(gf)($2)
	addiu	$2,$20,%lo(fptosi) # low
	jal	$31,$2
	addu	$2,$16,$2
	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
