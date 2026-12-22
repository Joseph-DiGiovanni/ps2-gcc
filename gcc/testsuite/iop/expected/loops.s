	.file	1 "loops.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	sum
	.ent	sum
sum:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$6,$0
	.set	noreorder
	.set	nomacro
	blez	$5,$L3
	move	$3,$6
	.set	macro
	.set	reorder

$L5:
	lw	$2,0($4)
	addu	$6,$6,1
	addu	$3,$3,$2
	slt	$2,$6,$5
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	addu	$4,$4,4
	.set	macro
	.set	reorder

$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	sum
	.align	2
	.globl	fill
	.ent	fill
fill:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L12
	addu	$2,$5,-1
	.set	macro
	.set	reorder

	li	$3,-1			# 0xffffffff
$L10:
	sh	$6,0($4)
	addu	$2,$2,-1
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L10
	addu	$4,$4,2
	.set	macro
	.set	reorder

$L12:
	j	$31
	.end	fill
	.align	2
	.globl	nested
	.ent	nested
nested:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$8,$0
	move	$5,$8
$L17:
	slt	$2,$5,10
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L16
	move	$6,$5
	.set	macro
	.set	reorder

	sll	$7,$5,2
	addu	$2,$7,$5
	sll	$2,$2,3
	addu	$3,$2,$4
$L21:
	addu	$2,$7,$3
	lw	$2,0($2)
	addu	$6,$6,1
	addu	$8,$8,$2
	slt	$2,$6,10
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L21
	addu	$3,$3,40
	.set	macro
	.set	reorder

$L16:
	addu	$5,$5,1
	slt	$2,$5,10
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L17
	move	$2,$8
	.set	macro
	.set	reorder

	j	$31
	.end	nested
	.align	2
	.globl	scan
	.ent	scan
scan:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	li	$5,120			# 0x00000078
$L25:
	lb	$3,0($4)
	#nop
	bne	$3,$5,$L27
	addu	$2,$2,1
$L27:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L25
	addu	$4,$4,1
	.set	macro
	.set	reorder

	j	$31
	.end	scan
