	.file	1 "loops-O0.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	sum
	.ent	sum
sum:
	.frame	$fp,16,$31		# vars= 8, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sw	$fp,8($sp)
	move	$fp,$sp
	sw	$4,16($fp)
	sw	$5,20($fp)
	sw	$0,0($fp)
	sw	$0,4($fp)
$L2:
	lw	$2,4($fp)
	lw	$3,20($fp)
	slt	$2,$2,$3
	bne	$2,$0,$L5
	j	$L3
$L5:
	lw	$2,4($fp)
	move	$3,$2
	sll	$2,$3,2
	lw	$3,16($fp)
	addu	$2,$2,$3
	lw	$3,0($fp)
	lw	$2,0($2)
	addu	$3,$3,$2
	sw	$3,0($fp)
$L4:
	lw	$2,4($fp)
	addu	$3,$2,1
	sw	$3,4($fp)
	j	$L2
$L3:
	lw	$3,0($fp)
	move	$2,$3
	j	$L1
$L1:
	move	$sp,$fp
	lw	$fp,8($sp)
	addu	$sp,$sp,16
	j	$31
	.end	sum
	.align	2
	.globl	fill
	.ent	fill
fill:
	.frame	$fp,8,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,8
	sw	$fp,0($sp)
	move	$fp,$sp
	sw	$4,8($fp)
	sw	$5,12($fp)
	sw	$6,16($fp)
$L7:
	lw	$2,12($fp)
	addu	$3,$2,-1
	move	$2,$3
	sw	$2,12($fp)
	li	$3,-1			# 0xffffffff
	bne	$2,$3,$L9
	j	$L8
$L9:
	lw	$2,8($fp)
	lhu	$3,16($fp)
	sh	$3,0($2)
	addu	$2,$2,2
	sw	$2,8($fp)
	j	$L7
$L8:
$L6:
	move	$sp,$fp
	lw	$fp,0($sp)
	addu	$sp,$sp,8
	j	$31
	.end	fill
	.align	2
	.globl	nested
	.ent	nested
nested:
	.frame	$fp,24,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$fp,16($sp)
	move	$fp,$sp
	sw	$4,24($fp)
	sw	$0,8($fp)
	sw	$0,0($fp)
$L11:
	lw	$2,0($fp)
	slt	$3,$2,10
	bne	$3,$0,$L14
	j	$L12
$L14:
	.set	noreorder
	nop
	.set	reorder
	lw	$2,0($fp)
	sw	$2,4($fp)
$L15:
	lw	$2,4($fp)
	slt	$3,$2,10
	bne	$3,$0,$L18
	j	$L13
$L18:
	lw	$3,4($fp)
	lw	$2,0($fp)
	move	$4,$2
	sll	$2,$4,2
	move	$5,$3
	sll	$4,$5,2
	addu	$4,$4,$3
	sll	$3,$4,3
	lw	$4,24($fp)
	addu	$3,$3,$4
	addu	$2,$2,$3
	lw	$3,8($fp)
	lw	$2,0($2)
	addu	$3,$3,$2
	sw	$3,8($fp)
$L17:
	lw	$2,4($fp)
	addu	$3,$2,1
	sw	$3,4($fp)
	j	$L15
$L16:
$L13:
	lw	$2,0($fp)
	addu	$3,$2,1
	sw	$3,0($fp)
	j	$L11
$L12:
	lw	$3,8($fp)
	move	$2,$3
	j	$L10
$L10:
	move	$sp,$fp
	lw	$fp,16($sp)
	addu	$sp,$sp,24
	j	$31
	.end	nested
	.align	2
	.globl	scan
	.ent	scan
scan:
	.frame	$fp,16,$31		# vars= 8, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sw	$fp,8($sp)
	move	$fp,$sp
	sw	$4,16($fp)
	sw	$0,0($fp)
$L20:
	lw	$2,16($fp)
	lb	$3,0($2)
	li	$2,120			# 0x00000078
	bne	$3,$2,$L22
	lw	$2,0($fp)
	addu	$3,$2,1
	sw	$3,0($fp)
$L23:
$L22:
	lw	$2,16($fp)
	lb	$3,0($2)
	addu	$2,$2,1
	sw	$2,16($fp)
	bne	$3,$0,$L24
	j	$L21
$L24:
	j	$L20
$L21:
	lw	$3,0($fp)
	move	$2,$3
	j	$L19
$L19:
	move	$sp,$fp
	lw	$fp,8($sp)
	addu	$sp,$sp,16
	j	$31
	.end	scan
