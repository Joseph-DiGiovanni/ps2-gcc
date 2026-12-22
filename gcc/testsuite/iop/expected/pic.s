	.file	1 "pic.c"
	.abicalls
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	p
	.text
	.ent	p
p:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	la	$2,x
	j	$31
	.end	p
	.align	2
	.globl	load
	.text
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	sll	$3,$4,2
	lw	$2,x
	lw	$3,tab($3)
	#nop
	addu	$2,$2,$3
	lw	$3,tab+12
	lb	$4,s($4)
	addu	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	load
	.align	2
	.globl	store
	.text
	.ent	store
store:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	sll	$4,$4,2
	sw	$5,x
	sw	$5,tab($4)
	sb	$5,s+2
	j	$31
	.end	store
	.align	2
	.globl	many
	.text
	.ent	many
many:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 24, extra= 8
	.mask	0x90010000,-8
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,48
	.cprestore 24
	sw	$16,32($sp)
	move	$16,$4
	li	$5,1			# 0x00000001
	li	$6,2			# 0x00000002
	li	$7,3			# 0x00000003
	li	$2,4			# 0x00000004
	sw	$2,16($sp)
	li	$2,5			# 0x00000005
	sw	$31,40($sp)
	sw	$28,36($sp)
	sw	$2,20($sp)
	la	$25,g
	jal	$31,$25
	move	$4,$16
	move	$5,$4
	move	$6,$4
	move	$7,$4
	move	$16,$2
	sw	$4,16($sp)
	sw	$4,20($sp)
	la	$25,g
	jal	$31,$25
	addu	$2,$16,$2
	lw	$31,40($sp)
	lw	$16,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	many
	.align	2
	.globl	ptr
	.text
	.ent	ptr
ptr:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 16, extra= 8
	.mask	0x90000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,32
	.cprestore 16
	lw	$2,fp
	sw	$31,28($sp)
	sw	$28,24($sp)
	move	$25,$2
	jal	$31,$25
	lw	$31,28($sp)
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	ptr
	.sdata
	.align	2
$LC0:
	.ascii	"%f %d\000"
	.text
	.align	2
	.globl	var
	.text
	.ent	var
var:
	.frame	$sp,40,$31		# vars= 0, regs= 2/0, args= 24, extra= 8
	.mask	0x90000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,40
	.cprestore 24
	li	$2,3			# 0x00000003
	mfc1	$6,$f12
	mfc1	$7,$f13
	la	$4,$LC0
	sw	$31,36($sp)
	sw	$28,32($sp)
	sw	$2,16($sp)
	la	$25,v
	jal	$31,$25
	lw	$31,36($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,40
	.set	macro
	.set	reorder

	.end	var
	.align	2
	.globl	leaf
	.text
	.ent	leaf
leaf:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 8
	.mask	0x10000000,-8
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,32
	.cprestore 0
	sll	$2,$4,2
	addu	$3,$sp,8
	addu	$2,$3,$2
	sw	$28,24($sp)
	sw	$4,0($2)
	li	$2,3			# 0x00000003
	subu	$2,$2,$4
	sll	$2,$2,2
	addu	$3,$3,$2
	lw	$2,0($3)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	leaf
	.align	2
	.globl	frame
	.text
	.ent	frame
frame:
	.frame	$sp,40032,$31		# vars= 40000, regs= 2/0, args= 16, extra= 8
	.mask	0x90000000,-4
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,40032
	.cprestore 16
	li	$13,40028			# 0x00009c5c
	addu	$13,$13,$sp
	addu	$4,$sp,24
	sw	$31,0($13)
	sw	$28,-4($13)
	la	$25,v
	jal	$31,$25
	li	$12,40032			# 0x00009c60
	addu	$13,$12,$sp
	lw	$31,-4($13)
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
	.text
	.ent	fact
fact:
	.frame	$sp,40,$31		# vars= 0, regs= 3/0, args= 16, extra= 8
	.mask	0x90010000,-8
	.fmask	0x00000000,0
	.set	noreorder
	.cpload	$25
	.set	reorder
	subu	$sp,$sp,40
	.cprestore 16
	sw	$16,24($sp)
	move	$16,$4
	slt	$2,$16,2
	sw	$31,32($sp)
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L10
	sw	$28,28($sp)
	.set	macro
	.set	reorder

	addu	$4,$16,-1
	la	$25,fact
	jal	$31,$25
	mult	$16,$2
	mflo	$2
	#nop
	j	$L11
$L10:
	li	$2,1			# 0x00000001
$L11:
	lw	$31,32($sp)
	lw	$16,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,40
	.set	macro
	.set	reorder

	.end	fact

	.extern	fp, 4
	.extern	x, 4
