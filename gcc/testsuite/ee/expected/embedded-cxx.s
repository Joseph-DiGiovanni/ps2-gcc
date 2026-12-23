	.file	1 "embedded-cxx.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.align	2
	.p2align 3,,7
	.globl	f__1a
	.text
	.ent	f__1a
f__1a:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($4)
	.set	macro
	.set	reorder

	.end	f__1a
	.align	2
	.p2align 3,,7
	.globl	call__FP1a
	.text
	.ent	call__FP1a
call__FP1a:
	.frame	$sp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,16($sp)
	sd	$31,24($sp)
	lw	$3,4($4)
	#nop
	lw	$2,8($3)
	#nop
	jal	$31,$2
	li	$5,2			# 0x2
	move	$4,$sp
	.set	noreorder
	.set	nomacro
	jal	_$_1b
	move	$16,$2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,24($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	call__FP1a
	.weak	__vt_1a
	.section .gnu.linkonce.d.__vt_1a,"aw",@progbits
	.align	3
	.type	 __vt_1a,@object
	.size	 __vt_1a,16
__vt_1a:
	.word	0
	.word	__pure_virtual
	.word	f__1a
	.space	4
