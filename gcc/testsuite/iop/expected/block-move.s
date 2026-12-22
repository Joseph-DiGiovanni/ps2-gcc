	.file	1 "block-move.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	big
	.ent	big
big:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	addu	$2,$5,80
$L2:
	lw	$3,0($5)
	lw	$6,4($5)
	lw	$7,8($5)
	lw	$8,12($5)
	sw	$3,0($4)
	sw	$6,4($4)
	sw	$7,8($4)
	sw	$8,12($4)
	addu	$5,$5,16
	.set	noreorder
	.set	nomacro
	bne	$5,$2,$L2
	addu	$4,$4,16
	.set	macro
	.set	reorder

	lw	$3,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,0($4)
	.set	macro
	.set	reorder

	.end	big
	.align	2
	.globl	little
	.ent	little
little:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lb	$2,0($5)
	lb	$3,1($5)
	lb	$6,2($5)
	sb	$2,0($4)
	sb	$3,1($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$6,2($4)
	.set	macro
	.set	reorder

	.end	little
	.align	2
	.globl	ret
	.ent	ret
ret:
	.frame	$sp,24,$31		# vars= 0, regs= 2/0, args= 16, extra= 0
	.mask	0x80010000,-4
	.fmask	0x00000000,0
	subu	$sp,$sp,24
	sw	$16,16($sp)
	move	$16,$4
	sw	$31,20($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	li	$6,16			# 0x00000010
	.set	macro
	.set	reorder

	move	$2,$16
	lw	$31,20($sp)
	lw	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder

	.end	ret
	.align	2
	.globl	take
	.ent	take
take:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lb	$2,17($sp)
	sw	$4,0($sp)
	sw	$5,4($sp)
	sw	$6,8($sp)
	sw	$7,12($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.end	take
	.rdata
	.align	2
$LC0:
	.ascii	"0123456789\000"
	.text
	.align	2
	.globl	bytes
	.ent	bytes
bytes:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	la	$6,$LC0
	lwl	$2,3($6)
	lwr	$2,0($6)
	lwl	$3,7($6)
	lwr	$3,4($6)
	lb	$5,8($6)
	swl	$2,3($4)
	swr	$2,0($4)
	swl	$3,7($4)
	swr	$3,4($4)
	sb	$5,8($4)
	lb	$2,9($6)
	lb	$3,10($6)
	sb	$2,9($4)
	sb	$3,10($4)
	j	$31
	.end	bytes
