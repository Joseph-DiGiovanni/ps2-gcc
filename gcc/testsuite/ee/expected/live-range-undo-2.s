	.file	1 "live-range-undo-2.c"
	.section .mdebug.eabi64
	.previous
	.sdata
	.align	2
	.type	sf,@object
	.size	sf,4
sf:
	.word	1069547520
	.rdata
	.align	3
	.type	ctab,@object
	.size	ctab,32
ctab:
	.word	1
	.word	5
	.word	9
	.word	22
	.word	-3
	.word	4
	.word	100
	.word	7
	.text
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,112,$31		# vars= 16, regs= 10/1, args= 0, extra= 0
	.mask	0xc0ff0000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,112
	mtc1	$0,$f0
	s.s	$f20,96($sp)
	sltu	$15,$5,$7
	neg.s	$f0,$f0
	sd	$17,24($sp)
	mov.s	$f20,$f12
	sd	$20,48($sp)
	sd	$23,72($sp)
	move	$17,$4
	sd	$16,16($sp)
	move	$20,$0
	sd	$18,32($sp)
	move	$23,$7
	mov.s	$f12,$f0
	sd	$19,40($sp)
	sd	$21,56($sp)
	sd	$22,64($sp)
	sd	$fp,80($sp)
	sd	$31,88($sp)
	sw	$5,0($sp)
	sw	$6,4($sp)
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L3
	sd	$8,8($sp)
	.set	macro
	.set	reorder

	mul.s	$f12,$f20,$f0
$L3:
	andi	$14,$17,0x7
	lw	$5,4($sp)
	lui	$15,%hi(ctab) # high
	sll	$14,$14,2
	addiu	$15,$15,%lo(ctab) # low
	lui	$12,%hi(gn) # high
	addu	$14,$14,$15
	li	$21,305397760			# 0x12340000
	lw	$13,0($14)
	li	$15,96			# 0x60
	li	$18,9			# 0x9
	lui	$fp,%hi(gp) # high
	mult	$13,$13,$15
	addiu	$14,$12,%lo(gn) # low
	ori	$21,$21,0x5678
	addu	$13,$13,$14
	.set	noreorder
	.set	nomacro
	jal	e3
	lw	$4,8($13)
	.set	macro
	.set	reorder

	lw	$14,0($sp)
	xor	$15,$23,$14
	lui	$14,%hi(sn) # high
	sltu	$19,$0,$15
	addiu	$22,$14,%lo(sn) # low
$L8:
	lw	$14,4($sp)
	lui	$15,%hi(gi) # high
	sw	$19,%lo(gi)($15)
	move	$4,$20
	lw	$2,88($14)
	move	$5,$18
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$18,$18,-1
	.set	macro
	.set	reorder

	mult	$2,$2,$20
	lui	$15,%hi(gn) # high
	lw	$16,%lo(gn)($15)
	lw	$15,88($22)
	and	$17,$19,$2
	and	$4,$23,$17
	.set	noreorder
	.set	nomacro
	jal	$31,$15
	move	$5,$17
	.set	macro
	.set	reorder

	move	$20,$17
	lw	$15,%lo(gp)($fp)
	lbu	$14,12($15)
	subu	$2,$2,$14
	addu	$2,$2,$21
	.set	noreorder
	.set	nomacro
	bgez	$18,$L8
	sw	$2,8($16)
	.set	macro
	.set	reorder

	lui	$14,%hi(sn) # high
	addiu	$16,$14,%lo(sn) # low
	lbu	$15,12($16)
	lui	$14,%hi(ctab) # high
	addiu	$14,$14,%lo(ctab) # low
	andi	$15,$15,0x7
	sll	$15,$15,2
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	jal	e0
	lw	$23,0($15)
	.set	macro
	.set	reorder

	lui	$15,%hi(gp) # high
	lw	$14,si
	lw	$13,%lo(gp)($15)
	sll	$14,$14,2
	addu	$14,$14,$13
	lbu	$15,si
	l.s	$f0,32($14)
	sll	$15,$15,2
	sub.s	$f0,$f0,$f20
	and	$2,$2,$15
	lui	$15,%hi(gb) # high
	sb	$2,%lo(gb)($15)
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L9
	s.s	$f0,32($14)
	.set	macro
	.set	reorder

	ld	$4,8($sp)
	.set	noreorder
	.set	nomacro
	jal	__floatdisf
	li	$23,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	s.s	$f0,44($16)
$L9:
	lui	$15,%hi(gn+88) # high
	lw	$5,0($sp)
	lw	$2,%lo(gn+88)($15)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$4,$23
	.set	macro
	.set	reorder

	sll	$2,$2,16
	ld	$16,16($sp)
	ld	$17,24($sp)
	sra	$2,$2,16
	ld	$18,32($sp)
	ld	$19,40($sp)
	ld	$20,48($sp)
	ld	$21,56($sp)
	ld	$22,64($sp)
	ld	$23,72($sp)
	ld	$fp,80($sp)
	ld	$31,88($sp)
	l.s	$f20,96($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.section	.sbss
si:
	.align	2
	.space	4
	.previous
	.section	.bss
sn:
	.align	3
	.space	96
	.previous
	.section	.bss
sh:
	.align	3
	.space	40
	.previous
