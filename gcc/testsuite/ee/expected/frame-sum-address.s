	.file	1 "frame-sum-address.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "frame-sum-address.c"
	.ent	f1
f1:
	.frame	$sp,544,$31		# vars= 480, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,544
	sd	$17,496($sp)
	sd	$18,512($sp)
	move	$17,$4
	sd	$16,480($sp)
	move	$18,$6
	move	$16,$5
	sd	$31,528($sp)
	.set	noreorder
	.set	nomacro
	jal	init
	move	$4,$sp
	.set	macro
	.set	reorder

	li	$2,160			# 0xa0
	sll	$16,$16,2
	mult	$17,$17,$2
	addu	$18,$18,$16
	lw	$2,296($sp)
	ld	$31,528($sp)
	ld	$16,480($sp)
	addu	$17,$17,4
	addu	$4,$sp,$17
	lw	$3,136($4)
	ld	$17,496($sp)
	addu	$3,$3,1
	sw	$3,136($18)
	ld	$18,512($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,544
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,480,$31		# vars= 480, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,160			# 0xa0
	subu	$sp,$sp,480
	mult	$4,$4,$2
	sll	$5,$5,2
	addu	$6,$6,$5
	addu	$4,$4,4
	addu	$3,$sp,$4
	lw	$2,136($3)
	#nop
	addu	$2,$2,1
	sw	$2,136($6)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,480
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(sn) # high
	li	$4,4			# 0x4
	addiu	$2,$2,%lo(sn) # low
	lui	$5,%hi(ga+16) # high
	lh	$3,18($2)
	#nop
	movn	$4,$0,$3
	addu	$2,$2,$4
	lw	$3,48($2)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,%lo(ga+16)($5)
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(sn) # high
	li	$2,4			# 0x4
	movz	$2,$0,$4
	addiu	$3,$3,%lo(sn) # low
	addu	$3,$3,$2
	lui	$4,%hi(ga+16) # high
	lw	$2,48($3)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,%lo(ga+16)($4)
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,480,$31		# vars= 480, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,160			# 0xa0
	subu	$sp,$sp,480
	mult	$4,$4,$2
	lui	$5,%hi(ga+16) # high
	addu	$4,$4,4
	addu	$2,$sp,$4
	lw	$3,136($2)
	#nop
	sw	$3,%lo(ga+16)($5)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,480
	.set	macro
	.set	reorder

	.end	f5
