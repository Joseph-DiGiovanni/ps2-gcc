	.file	1 "back-edges.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "back-edges.c"
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$31,32($sp)
	move	$17,$0
	sd	$16,0($sp)
	addu	$16,$17,1
	.p2align 3
$L28:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L23
	addu	$16,$17,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$17,2
$L23:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L24
	addu	$16,$17,3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$17,3
$L24:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L25
	addu	$16,$17,4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$16,$17,4
$L25:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L26
	addu	$17,$17,5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$16
	.set	macro
	.set	reorder

	addu	$17,$17,5
$L26:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L27
	slt	$2,$17,10
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	h
	move	$4,$17
	.set	macro
	.set	reorder

	slt	$2,$17,10
$L27:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L28
	addu	$16,$17,1
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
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
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	move	$16,$0
$L30:
	addu	$16,$16,1
$L33:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L30
	slt	$3,$16,$17
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L33
	addu	$16,$16,1
	.set	macro
	.set	reorder

	ld	$31,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
