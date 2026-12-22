	.file	1 "asm.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	irq
	.ent	irq
irq:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	mfc0 $2,$12
	nop
 #NO_APP
	j	$31
	.end	irq
	.align	2
	.globl	madd
	.ent	madd
madd:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	mult $4,$5
	mflo $2
 #NO_APP
	j	$31
	.end	madd
	.align	2
	.globl	put
	.ent	put
put:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	sw $5,0($4)
 #NO_APP
	j	$31
	.end	put
	.align	2
	.globl	gp
	.ent	gp
gp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$28
	.set	macro
	.set	reorder

	.end	gp
	.align	2
	.globl	clob
	.ent	clob
clob:
	.frame	$sp,8,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,8
	sw	$31,4($sp)
	sw	$16,0($sp)
 #APP
 #NO_APP
	lw	$31,4($sp)
	lw	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,8
	.set	macro
	.set	reorder

	.end	clob
