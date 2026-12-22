	.file	1 "no-delay-postincrement.c"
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
	lb	$14,0($4)
	move	$2,$0
	.set	noreorder
	.set	nomacro
	beq	$14,$0,$L8
	addu	$4,$4,1
	.set	macro
	.set	reorder

$L5:
	lb	$14,0($4)
	addu	$2,$2,1
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L5
	addu	$4,$4,1
	.set	macro
	.set	reorder

$L8:
	j	$31
	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$14,0($4)
	addu	$15,$14,1
	sw	$15,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	lb	$2,0($14)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$L11:
	lb	$14,0($5)
	move	$13,$4
	addu	$4,$4,1
	sb	$14,0($13)
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L11
	addu	$5,$5,1
	.set	macro
	.set	reorder

	j	$31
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
	sll	$15,$5,2
	addu	$5,$5,1
	addu	$15,$15,$4
	sw	$5,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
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
	addu	$15,$5,1
	sll	$5,$5,2
	sll	$15,$15,2
	addu	$5,$5,$4
	addu	$15,$15,$4
	lw	$2,0($5)
	lw	$14,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$14
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,1
	addu	$4,$4,1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
