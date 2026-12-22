	.file	1 "user-label-block.i"
gcc2_compiled.:
__gnu_compiled_c:
	.rdata
	.align	3
$LC0:
	.ascii	"bad\000"
	.text
	.p2align 3
	.globl	scan
	.file	2 "user-label-block.c"
	.ent	scan
scan:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,16($sp)
	sd	$18,32($sp)
	move	$17,$4
	sd	$16,0($sp)
	move	$18,$5
	sd	$31,48($sp)
	move	$16,$17
	lw	$2,0($16)
	.p2align 3
$L11:
	andi	$2,$2,0x4
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L12
	lui	$4,%hi($LC0) # high
	.set	macro
	.set	reorder

	addu	$16,$16,-4
	lw	$2,4($16)
	#nop
	andi	$2,$2,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L11
	lw	$2,0($16)
	.set	macro
	.set	reorder

	#nop
	andi	$2,$2,0x4
	bne	$2,$0,$L12
	.set	noreorder
	.set	nomacro
	jal	next
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L11
	lw	$2,0($16)
	.set	macro
	.set	reorder

	.p2align 2
$L12:
	#nop
	.set	noreorder
	.set	nomacro
	jal	fail
	addiu	$4,$4,%lo($LC0) # low
	.set	macro
	.set	reorder

	xor	$3,$16,$17
	move	$2,$0
	movz	$2,$18,$3
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	scan
