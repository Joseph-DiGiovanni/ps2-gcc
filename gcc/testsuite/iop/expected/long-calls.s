	.file	1 "long-calls.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	many
	.ent	many
many:
	.frame	$sp,40,$31		# vars= 0, regs= 3/0, args= 24, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,40
	sw	$16,24($sp)
	move	$16,$4
	li	$5,1			# 0x00000001
	li	$6,2			# 0x00000002
	li	$7,3			# 0x00000003
	li	$2,4			# 0x00000004
	sw	$2,16($sp)
	li	$2,5			# 0x00000005
	sw	$17,28($sp)
	la	$17,g
	sw	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$17
	sw	$2,20($sp)
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$4
	move	$6,$4
	move	$7,$4
	move	$16,$2
	sw	$4,16($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$17
	sw	$4,20($sp)
	.set	macro
	.set	reorder

	addu	$2,$16,$2
	lw	$31,32($sp)
	lw	$17,28($sp)
	lw	$16,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,40
	.set	macro
	.set	reorder

	.end	many
	.align	2
	.globl	ptr
	.ent	ptr
ptr:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	lw	$2,fp
	subu	$sp,$sp,24
	sw	$31,16($sp)
	jal	$31,$2
	lw	$31,16($sp)
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	ptr
	.rdata
	.align	2
$LC0:
	.ascii	"%f %d\000"
	.text
	.align	2
	.globl	var
	.ent	var
var:
	.frame	$sp,32,$31		# vars= 0, regs= 1/0, args= 24, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,3			# 0x00000003
	mfc1	$6,$f12
	mfc1	$7,$f13
	la	$4,$LC0
	sw	$2,16($sp)
	la	$2,v
	sw	$31,24($sp)
	jal	$31,$2
	lw	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	var
	.align	2
	.globl	leaf
	.ent	leaf
leaf:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sll	$2,$4,2
	addu	$2,$sp,$2
	sw	$4,0($2)
	li	$2,3			# 0x00000003
	subu	$2,$2,$4
	sll	$2,$2,2
	addu	$2,$sp,$2
	lw	$2,0($2)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	leaf
	.align	2
	.globl	frame
	.ent	frame
frame:
	.frame	$sp,40024,$31		# vars= 40000, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	li	$12,40024			# 0x00009c58
	subu	$sp,$sp,$12
	addu	$13,$12,$sp
	la	$2,v
	sw	$31,-8($13)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$4,$sp,16
	.set	macro
	.set	reorder

	li	$12,40024			# 0x00009c58
	addu	$13,$12,$sp
	lw	$31,-8($13)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,$12
	.set	macro
	.set	reorder

	.end	frame
	.align	2
	.globl	fact
	.ent	fact
fact:
	.frame	$sp,24,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80010000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$16,16($sp)
	move	$16,$4
	slt	$2,$16,2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L7
	sw	$31,20($sp)
	.set	macro
	.set	reorder

	la	$2,fact
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$4,$16,-1
	.set	macro
	.set	reorder

	mult	$16,$2
	mflo	$2
	#nop
	j	$L8
$L7:
	li	$2,1			# 0x00000001
$L8:
	lw	$31,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	fact
