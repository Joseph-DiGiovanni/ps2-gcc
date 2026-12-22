	.file	1 "loops-O1.c"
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
	move	$3,$0
	.set	noreorder
	.set	nomacro
	blez	$5,$L3
	move	$6,$3
	.set	macro
	.set	reorder

	sll	$2,$3,2
$L7:
	addu	$2,$2,$4
	lw	$2,0($2)
	#nop
	addu	$6,$6,$2
	addu	$3,$3,1
	slt	$2,$3,$5
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L7
	sll	$2,$3,2
	.set	macro
	.set	reorder

$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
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
	beq	$5,$0,$L13
	addu	$2,$5,-1
	.set	macro
	.set	reorder

	li	$3,-1			# 0xffffffff
$L11:
	sh	$6,0($4)
	addu	$2,$2,-1
	.set	noreorder
	.set	nomacro
	bne	$2,$3,$L11
	addu	$4,$4,2
	.set	macro
	.set	reorder

$L13:
	j	$31
	.end	fill
	.align	2
	.globl	nested
	.ent	nested
nested:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$6,$0
	move	$5,$6
$L18:
	slt	$2,$5,10
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L17
	move	$3,$5
	.set	macro
	.set	reorder

	sll	$7,$5,2
	sll	$2,$3,2
$L25:
	addu	$2,$2,$3
	sll	$2,$2,3
	addu	$2,$2,$4
	addu	$2,$7,$2
	lw	$2,0($2)
	#nop
	addu	$6,$6,$2
	addu	$3,$3,1
	slt	$2,$3,10
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L25
	sll	$2,$3,2
	.set	macro
	.set	reorder

$L17:
	addu	$5,$5,1
	slt	$2,$5,10
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	move	$2,$6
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
	move	$3,$0
	li	$5,120			# 0x00000078
$L27:
	lb	$2,0($4)
	#nop
	bne	$2,$5,$L32
	addu	$3,$3,1
$L32:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L27
	addu	$4,$4,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	scan
