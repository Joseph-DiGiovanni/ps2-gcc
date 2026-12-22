	.file	1 "tail-recursion-notes.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "tail-recursion-notes.c"
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	move	$16,$5
$L3:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$3,$16,$17
	move	$16,$3
	.set	noreorder
	.set	nomacro
	b	$L3
	addu	$17,$17,-1
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L5
	sd	$31,0($sp)
	.set	macro
	.set	reorder

	jal	g
	.set	noreorder
	.set	nomacro
	b	$L7
	ld	$31,0($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L5:
	li	$2,3			# 0x3
	ld	$31,0($sp)
$L7:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L8
	move	$16,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	f3
	li	$4,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	move	$4,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.p2align 2
$L8:
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	.set	noreorder
	$LF109 = . + 8
	bal	$LF109
	la	$3,f4-$LF109
	.set	reorder
	addu	$3,$3,$31
	la	$2,g-f4
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L15
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	la	$2,f2-f4
	addu	$2,$3,$2
$L15:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$5
$L18:
	beq	$4,$0,$L20
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	b	$L18
	addu	$4,$4,-1
	.set	macro
	.set	reorder

	.p2align 2
$L20:
	j	$31
	.end	f5
