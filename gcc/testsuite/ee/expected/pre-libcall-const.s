	.file	1 "pre-libcall-const.i"
gcc2_compiled.:
__gnu_compiled_c:
	.rdata
	.align	3
$LC1:
	.word	0xc2f8f359		# 1e-300
	.word	0x01a56e1f
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall-const.c"
	.ent	f1
f1:
	.frame	$sp,112,$31		# vars= 16, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	sd	$19,64($sp)
	sd	$17,32($sp)
	move	$19,$4
	sd	$16,16($sp)
	move	$17,$0
	move	$16,$5
	sd	$31,96($sp)
	sd	$20,80($sp)
	move	$4,$16
	sd	$18,48($sp)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bltz	$2,$L10
	move	$5,$16
	.set	macro
	.set	reorder

	li.d	$5,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$16
	.set	macro
	.set	reorder

	move	$16,$2
	move	$5,$17
	move	$18,$16
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$2,$L23
	lui	$20,%hi($LC1) # high
	.set	macro
	.set	reorder

	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$16
	.set	macro
	.set	reorder

	move	$18,$2
	lui	$20,%hi($LC1) # high
$L23:
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	ld	$5,%lo($LC1)($20)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgezl	$2,$L12
	sd	$16,0($sp)
	.set	macro
	.set	reorder

	sd	$17,0($sp)
$L12:
	move	$16,$0
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$16
	.set	macro
	.set	reorder

	ld	$5,%lo($LC1)($20)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L22
	sd	$16,8($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L10:
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$4,$17
	.set	macro
	.set	reorder

	lui	$18,%hi($LC1) # high
	move	$16,$2
	move	$4,$17
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$17
	.set	macro
	.set	reorder

	ld	$5,%lo($LC1)($18)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$4,$17
	.set	macro
	.set	reorder

	sd	$17,0($sp)
	move	$17,$16
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgez	$2,$L24
	ld	$5,%lo($LC1)($18)
	.set	macro
	.set	reorder

	move	$4,$0
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$16
	.set	macro
	.set	reorder

	move	$17,$2
	ld	$5,%lo($LC1)($18)
$L24:
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgezl	$2,$L21
	sd	$16,8($sp)
	.set	macro
	.set	reorder

	move	$2,$0
	sd	$2,8($sp)
$L21:
$L22:
	ld	$2,0($sp)
	ld	$3,8($sp)
	sd	$2,0($19)
	sd	$3,8($19)
	move	$2,$19
	ld	$31,96($sp)
	ld	$20,80($sp)
	ld	$19,64($sp)
	ld	$18,48($sp)
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,80,$31		# vars= 16, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$18,48($sp)
	sd	$16,16($sp)
	move	$18,$5
	move	$16,$4
	li.d	$5,3.00000000000000000000e2
	sd	$17,32($sp)
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$17,$0
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L26
	sd	$17,0($sp)
	.set	macro
	.set	reorder

	sd	$16,0($sp)
$L26:
	li.d	$5,3.00000000000000000000e2
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$4,$18
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$0
	.set	macro
	.set	reorder

	bne	$2,$0,$L28
	.set	noreorder
	.set	nomacro
	b	$L29
	sd	$18,8($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L28:
	li.d	$2,1.00000000000000000000e0
	#nop
	sd	$2,8($sp)
$L29:
	ld	$31,64($sp)
	ld	$18,48($sp)
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f2
