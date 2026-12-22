	.file	1 "pic.c"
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
	lui	$15,%hi(x) # high
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,%lo(x)($15)
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sll	$4,$4,2
	sd	$16,0($sp)
	sd	$31,8($sp)
	lui	$16,%hi(a) # high
	addiu	$16,$16,%lo(a) # low
	addu	$4,$4,$16
	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,0($4)
	.set	macro
	.set	reorder

	lw	$15,12($16)
	ld	$31,8($sp)
	ld	$16,0($sp)
	addu	$2,$2,$15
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

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sltu	$15,$4,7
	sd	$31,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L5
	lui	$14,%hi($L12) # high
	.set	macro
	.set	reorder

	sll	$15,$4,2
	addiu	$14,$14,%lo($L12) # low
	addu	$15,$15,$14
	lw	$13,0($15)
	j	$13
	.rdata
	.align	2
$L12:
	.word	$L5
	.word	$L6
	.word	$L7
	.word	$L8
	.word	$L9
	.word	$L10
	.word	$L11
	.text
$L6:
	li	$4,1			# 0x1
$L14:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	g
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L5:
	move	$2,$0
$L4:
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L7:
	.set	noreorder
	.set	nomacro
	b	$L14
	li	$4,5			# 0x5
	.set	macro
	.set	reorder

$L8:
	.set	noreorder
	.set	nomacro
	b	$L14
	li	$4,7			# 0x7
	.set	macro
	.set	reorder

$L9:
	.set	noreorder
	.set	nomacro
	b	$L4
	li	$2,9			# 0x9
	.set	macro
	.set	reorder

$L10:
	.set	noreorder
	.set	nomacro
	b	$L14
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

$L11:
	.set	noreorder
	.set	nomacro
	b	$L4
	li	$2,12			# 0xc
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
	lui	$2,%hi(g) # high
	.set	noreorder
	.set	nomacro
	j	$31
	addiu	$2,$2,%lo(g) # low
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.sdata
	.align	2
$LC0:
	.word	1055286886
	.align	2
$LC1:
	.word	1080872141
	.text
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC0) # high
	addiu	$15,$15,%lo($LC0) # low
	l.s	$f1,0($15)
	lui	$15,%hi($LC1) # high
	mul.s	$f0,$f12,$f1
	addiu	$15,$15,%lo($LC1) # low
	l.s	$f2,0($15)
	.set	noreorder
	.set	nomacro
	j	$31
	add.s	$f0,$f0,$f2
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.sdata
	.align	3
$LC2:
	.ascii	"x\000"
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	lw	$15,0($4)
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L23
	move	$17,$4
	.set	macro
	.set	reorder

	lui	$16,%hi($LC2) # high
$L21:
	.set	noreorder
	.set	nomacro
	jal	h
	addiu	$4,$16,%lo($LC2) # low
	.set	macro
	.set	reorder

	lw	$15,0($17)
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L21
	move	$4,$17
	.set	macro
	.set	reorder

$L23:
	lw	$2,4($4)
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.section	.sbss
s:
	.align	2
	.space	4
	.previous
