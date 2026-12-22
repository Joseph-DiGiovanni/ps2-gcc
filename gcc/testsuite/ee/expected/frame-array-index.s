	.file	1 "frame-array-index.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "frame-array-index.c"
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 16, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	move	$16,$4
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	addu	$16,$16,$sp
	ld	$31,32($sp)
	lb	$2,-1($16)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,144,$31		# vars= 112, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$16,112($sp)
	move	$16,$4
	sd	$31,128($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	addu	$16,$16,$sp
	ld	$31,128($sp)
	lbu	$2,2($16)
	ld	$16,112($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,160,$31		# vars= 112, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,160
	sd	$16,112($sp)
	sd	$17,128($sp)
	move	$16,$4
	move	$17,$5
	sd	$31,144($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	lbu	$3,0($17)
	addu	$16,$16,$sp
	ld	$31,144($sp)
	sb	$3,-1($16)
	ld	$17,128($sp)
	ld	$16,112($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,160
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,144,$31		# vars= 112, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$16,112($sp)
	move	$16,$4
	sd	$31,128($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	addu	$4,$16,$sp
	ld	$31,128($sp)
	move	$16,$4
	lb	$2,1($4)
	lb	$3,-1($16)
	ld	$16,112($sp)
	addu	$2,$3,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,144,$31		# vars= 112, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$16,112($sp)
	move	$16,$4
	sd	$31,128($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	lb	$3,0($16)
	ld	$31,128($sp)
	addu	$3,$3,$sp
	ld	$16,112($sp)
	lb	$2,-1($3)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,432,$31		# vars= 400, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,432
	sd	$16,400($sp)
	move	$16,$4
	sd	$31,416($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	li	$3,100			# 0x64
	ld	$31,416($sp)
	mult	$16,$16,$3
	addu	$16,$16,1
	addu	$3,$sp,$16
	lb	$2,0($3)
	ld	$16,400($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,432
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,1600,$31		# vars= 1600, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,400			# 0x190
	subu	$sp,$sp,1600
	mult	$3,$4,$2
	lui	$6,%hi(gp) # high
	sll	$5,$5,2
	addu	$4,$3,$sp
	lw	$3,%lo(gp)($6)
	lw	$2,4($4)
	addu	$3,$3,$5
	addu	$2,$2,1
	sw	$2,32($3)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,1600
	.set	macro
	.set	reorder

	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,576,$31		# vars= 576, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,192			# 0xc0
	lui	$3,%hi(gp) # high
	mult	$4,$4,$2
	lw	$6,%lo(gp)($3)
	subu	$sp,$sp,576
	sll	$5,$5,2
	addu	$6,$6,$5
	addu	$4,$4,4
	addu	$3,$sp,$4
	lw	$2,32($3)
	#nop
	addu	$2,$2,1
	sw	$2,32($6)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,576
	.set	macro
	.set	reorder

	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,608,$31		# vars= 576, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,608
	sd	$16,576($sp)
	move	$16,$4
	sd	$31,592($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	li	$3,192			# 0xc0
	ld	$31,592($sp)
	mult	$2,$16,$3
	addu	$16,$2,$sp
	lw	$2,44($16)
	ld	$16,576($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,608
	.set	macro
	.set	reorder

	.end	f9
	.p2align 3
	.globl	f10
	.ent	f10
f10:
	.frame	$sp,816,$31		# vars= 768, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,816
	sd	$17,784($sp)
	sd	$16,768($sp)
	move	$17,$5
	move	$16,$4
	sd	$31,800($sp)
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	g
	addu	$5,$sp,576
	.set	macro
	.set	reorder

	li	$3,192			# 0xc0
	addu	$2,$16,2
	mult	$16,$16,$3
	sll	$2,$2,2
	addu	$3,$sp,$2
	ld	$31,800($sp)
	lw	$5,608($3)
	addu	$2,$16,4
	addu	$3,$sp,$2
	addu	$16,$16,$17
	lw	$2,32($3)
	lw	$4,36($16)
	addu	$2,$2,$5
	ld	$17,784($sp)
	ld	$16,768($sp)
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,816
	.set	macro
	.set	reorder

	.end	f10
