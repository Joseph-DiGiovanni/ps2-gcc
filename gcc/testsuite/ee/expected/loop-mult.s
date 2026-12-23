	.file	1 "loop-mult.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L9
	li	$2,7			# 0x7
	.set	macro
	.set	reorder

	mult	$4,$2
	.p2align 3,,7
$L8:
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L8
	mult	$4,$2
	.set	macro
	.set	reorder

	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	sd	$2,gl
$L9:
	j	$31
	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$5,gi
	li	$3,5			# 0x5
	li	$6,-3			# 0xfffffffffffffffd
	.p2align 3,,7
$L14:
	div	$0,$4,$3
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L14
	mult	$2,$6
	.set	macro
	.set	reorder

	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,gl
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,-1
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L22
	li	$2,65536			# 0x10000
	.set	macro
	.set	reorder

	ori	$2,$2,0x1170
	mult	$4,$2
	.p2align 3,,7
$L21:
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L21
	mult	$4,$2
	.set	macro
	.set	reorder

	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	sd	$2,gl
$L22:
	j	$31
	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$4,$4,-1
	beq	$4,$0,$L29
	sll	$2,$4,3
	subu	$2,$2,$4
	.p2align 3,,7
$L26:
	addu	$4,$4,-1
	move	$3,$2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L26
	addu	$2,$2,-7
	.set	macro
	.set	reorder

	sw	$3,gi
$L29:
	j	$31
	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dsubu	$4,$4,1
	beq	$4,$0,$L36
	dsll	$2,$4,3
	dsubu	$2,$2,$4
	.p2align 3,,7
$L33:
	dsubu	$4,$4,1
	move	$3,$2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L33
	dsubu	$2,$2,7
	.set	macro
	.set	reorder

	sd	$3,gl
$L36:
	j	$31
	.end	f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$16,0($sp)
	dsubu	$16,$4,1
	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L42
	sd	$31,8($sp)
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	dli	$5,0xfffffffffffffffd		# -3
	.set	macro
	.set	reorder

	.p2align 3,,7
$L40:
	dsubu	$16,$16,1
	move	$3,$2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$16,$0,$L40
	daddu	$2,$2,3
	.set	macro
	.set	reorder

	sd	$3,gl
$L42:
	ld	$16,0($sp)
	ld	$31,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f6

	.extern	gi, 4
	.extern	gl, 8
