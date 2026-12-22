	.file	1 "unaligned-pointers.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	li	$13,3			# 0x3
	lui	$15,%hi(x) # high
	sw	$13,%lo(x)($15)
	lw	$14,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$14
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$15,0($4)
	subu	$sp,$sp,16
	sd	$15,0($sp)
	l.s	$f0,0($sp)
	l.s	$f1,4($sp)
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
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$15,0($4)
	subu	$sp,$sp,16
	sw	$15,0($sp)
	lw	$2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($4)
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mtc1	$0,$f1
	.set	noreorder
	.set	nomacro
	blez	$5,$L12
	move	$13,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(y) # high
	addiu	$12,$15,%lo(y) # low
$L10:
	sll	$15,$13,2
	addu	$14,$15,$4
	l.s	$f0,0($14)
	addu	$15,$15,$12
	sw	$13,0($15)
	addu	$13,$13,1
	slt	$15,$13,$5
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L10
	add.s	$f1,$f1,$f0
	.set	macro
	.set	reorder

$L12:
	.set	noreorder
	.set	nomacro
	j	$31
	mov.s	$f0,$f1
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
