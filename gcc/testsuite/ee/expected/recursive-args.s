	.file	1 "recursive-args.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	rec__FRC1B
	.file	2 "recursive-args.cc"
	.ent	rec__FRC1B
rec__FRC1B:
	.frame	$sp,48,$31		# vars= 16, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	sd	$31,32($sp)
	move	$16,$4
	lw	$3,0($16)
	#nop
	slt	$2,$3,2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L11
	move	$2,$3
	.set	macro
	.set	reorder

	addu	$2,$3,-1
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	rec__FRC1B
	sw	$2,0($sp)
	.set	macro
	.set	reorder

	lw	$3,0($16)
	ori	$4,$sp,0x4
	move	$16,$2
	addu	$3,$3,-2
	.set	noreorder
	.set	nomacro
	jal	rec__FRC1B
	sw	$3,4($sp)
	.set	macro
	.set	reorder

	addu	$2,$16,$2
$L11:
	ld	$31,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	rec__FRC1B
	.p2align 3
	.globl	use__Fv
	.ent	use__Fv
use__Fv:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	li	$2,15			# 0xf
	sd	$31,16($sp)
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	rec__FRC1B
	sw	$2,0($sp)
	.set	macro
	.set	reorder

	xori	$3,$2,0x262
	sw	$2,0($sp)
	ld	$31,16($sp)
	sltu	$2,$0,$3
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	use__Fv
	.p2align 3
	.globl	twice__FRC1B
	.ent	twice__FRC1B
twice__FRC1B:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$31,16($sp)
	lw	$3,0($4)
	#nop
	slt	$2,$3,2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	move	$2,$3
	.set	macro
	.set	reorder

	jal	twice__FRC1B
	sw	$2,0($sp)
	.set	noreorder
	.set	nomacro
	jal	twice__FRC1B
	move	$4,$sp
	.set	macro
	.set	reorder

$L18:
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	twice__FRC1B
	.p2align 3
	.globl	sub__FRC1Bi
	.ent	sub__FRC1Bi
sub__FRC1Bi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	sub__FRC1Bi
	.p2align 3
	.globl	add__FRC1BT0
	.ent	add__FRC1BT0
add__FRC1BT0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$3,0($4)
	lw	$2,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	add__FRC1BT0
