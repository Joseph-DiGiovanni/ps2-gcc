	.file	1 "visibility.c"
	.section .mdebug.eabi64
	.previous
	.internal	vk
	.globl	vk
	.sdata
	.align	2
	.type	vk,@object
	.size	vk,4
vk:
	.word	3
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.protected	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,vj
	lw	$15,vk
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$31,0($sp)
	jal	f3
	la	$15,vm+3
	lw	$14,w
	lb	$13,0($15)
	addu	$2,$2,$14
	ld	$31,0($sp)
	addu	$2,$2,$13
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$15,s
	move	$2,$15
	addu	$15,$15,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,s
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.hidden	vj

	.comm	vj,4,4
	.hidden	vm
	.globl	vm
	.section	.sbss,"aw",@nobits
	.align	3
	.type	vm,@object
	.size	vm,64
vm:
	.space	64
	.hidden	w
	.weak	w

	.comm	w,4,4
	.section	.sbss
s:
	.align	2
	.space	4
	.previous
	.weak	f3
