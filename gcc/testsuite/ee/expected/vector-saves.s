	.file	1 "vector-saves.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	a1
	.text
	.ent	a1
a1:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$17,16($sp)
	move	$17,$5
	sd	$31,24($sp)
	lq $16,0($4)
 #APP
	#$16
 #NO_APP
	jal	k
	lq $16,0($17)
 #APP
	#$16
 #NO_APP
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a1
	.align	2
	.p2align 3,,7
	.globl	a2
	.text
	.ent	a2
a2:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$17,16($sp)
	move	$17,$4
	sd	$31,24($sp)
	lq $16,0($5)
 #APP
	#$16
 #NO_APP
	jal	k
	lq $16,0($17)
 #APP
	#$16
 #NO_APP
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a2
	.align	2
	.p2align 3,,7
	.globl	a3
	.text
	.ent	a3
a3:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$17,16($sp)
	move	$17,$5
	sd	$31,24($sp)
	lq $16,0($4)
 #APP
	#$16
 #NO_APP
	jal	k
	lq $16,0($17)
 #APP
	#$16
 #NO_APP
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a3
	.align	2
	.p2align 3,,7
	.globl	a4
	.text
	.ent	a4
a4:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$17,16($sp)
	move	$17,$4
	sd	$31,24($sp)
	lq $16,0($5)
 #APP
	#$16
 #NO_APP
	jal	k
	lq $16,0($17)
 #APP
	#$16
 #NO_APP
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a4
	.align	2
	.p2align 3,,7
	.globl	a5
	.text
	.ent	a5
a5:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	sd	$18,32($sp)
	move	$18,$4
	sq $17,16($sp)
	sd	$31,40($sp)
	lq $16,0($5)
 #APP
	#$16
 #NO_APP
	jal	k
	lq $17,0($18)
 #APP
	#$17
 #NO_APP
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$18,32($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a5
	.align	2
	.p2align 3,,7
	.globl	a6
	.text
	.ent	a6
a6:
	.frame	$sp,32,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$31,16($sp)
 #APP
	#
 #NO_APP
	lq $16,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.p2align 3,,7
	.globl	a7
	.text
	.ent	a7
a7:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	lq $16,0($5)
 #APP
	#$16
	#
 #NO_APP
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	k
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a7
