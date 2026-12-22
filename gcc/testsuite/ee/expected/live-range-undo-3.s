	.file	1 "live-range-undo-3.c"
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
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,112,$31		# vars= 32, regs= 10/0, args= 0, extra= 0
	.mask	0xc0ff0000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,112
	li	$11,60			# 0x3c
	sd	$18,48($sp)
	lui	$15,%hi(gf) # high
	sd	$16,32($sp)
	lui	$14,%hi(gs) # high
	addu	$18,$7,-1
	sd	$17,40($sp)
	div	$0,$18,$11
	sd	$19,56($sp)
	sd	$20,64($sp)
	andi	$16,$4,0x00ff
	sd	$23,88($sp)
	li	$17,100			# 0x64
	sd	$fp,96($sp)
	sd	$31,104($sp)
	li	$23,3			# 0x3
	sd	$21,72($sp)
	move	$fp,$5
	sd	$22,80($sp)
	l.s	$f1,%lo(gf)($15)
	lhu	$12,0($5)
	lui	$15,%hi(gfa) # high
	addiu	$15,$15,%lo(gfa) # low
	and	$12,$7,$12
	sh	$12,%lo(gs)($14)
	sra	$5,$16,24
	mfhi	$10
	mult	$13,$6,$18
	move	$4,$10
	andi	$13,$13,0x7
	sll	$13,$13,2
	addu	$13,$13,$15
	l.s	$f0,0($13)
	.set	noreorder
	nop
	nop
	div.s	$f0,$f0,$f1
	.set	reorder
	s.s	$f0,0($13)
	.set	noreorder
	beql	$11,$0,1f
	break	7
1:
	.set	reorder
	lw	$2,88($fp)
	jal	$31,$2
	li	$15,96			# 0x60
	and	$6,$2,$16
	mult	$13,$6,$15
	lui	$14,%hi(gb) # high
	sb	$16,%lo(gb)($14)
	lui	$14,%hi(sh) # high
	lui	$15,%hi(gua) # high
	sw	$13,0($sp)
	addiu	$20,$15,%lo(gua) # low
	addiu	$19,$14,%lo(sh) # low
$L19:
	move	$5,$0
$L6:
	divu	$0,$16,$17
	andi	$13,$5,0x1f
	sll	$13,$13,2
	sll	$14,$18,1
	addu	$13,$13,$20
	addu	$14,$14,$19
	lw	$15,0($13)
	sh	$5,0($14)
	xori	$15,$15,0x4
	sw	$15,0($13)
	.set	noreorder
	beql	$17,$0,1f
	break	7
1:
	.set	reorder
	mflo	$12
	addu	$12,$5,$12
	addu	$5,$5,1
	slt	$15,$5,100
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L6
	andi	$18,$12,0x00ff
	.set	macro
	.set	reorder

	lui	$13,%hi(gp) # high
	lw	$15,%lo(gp)($13)
	lw	$14,8($15)
	.set	noreorder
	.set	nomacro
	blez	$14,$L25
	move	$21,$0
	.set	macro
	.set	reorder

	lw	$13,0($sp)
	lui	$14,%hi(gna) # high
	lui	$15,%hi(gn) # high
	addiu	$14,$14,%lo(gna) # low
	addiu	$16,$15,%lo(gn) # low
	addu	$22,$13,$14
$L14:
	sq $6,16($sp)
	sll	$4,$23,16
	sh	$23,14($22)
	subu	$5,$21,$6
	lw	$2,88($16)
	sra	$4,$4,16
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$21,$21,2
	.set	macro
	.set	reorder

	lui	$13,%hi(gl) # high
	lw	$14,0($fp)
	lw	$15,48($16)
	sd	$0,%lo(gl)($13)
	andi	$15,$15,0x7
	lbu	$13,8($14)
	addu	$15,$fp,$15
	sb	$13,0($15)
	lui	$15,%hi(gp) # high
	lw	$14,%lo(gp)($15)
	lw	$15,8($14)
	slt	$15,$21,$15
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L14
	lq $6,16($sp)
	.set	macro
	.set	reorder

$L25:
	andi	$15,$23,0x00ff
	li	$22,2			# 0x2
	xor	$5,$21,$15
	move	$16,$15
	lui	$15,%hi(gba) # high
	addu	$13,$21,$6
	addiu	$15,$15,%lo(gba) # low
	li	$12,-1			# 0xffffffffffffffff
	addu	$14,$18,$15
$L18:
	sb	$23,0($14)
	addu	$22,$22,-1
	lhu	$15,46($fp)
	sra	$15,$15,$13
	.set	noreorder
	.set	nomacro
	bne	$22,$12,$L18
	sh	$15,46($fp)
	.set	macro
	.set	reorder

	addu	$23,$23,-1
	.set	noreorder
	.set	nomacro
	bgez	$23,$L19
	li	$22,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	slt	$15,$21,$5
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L21
	move	$4,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$5,$21,$L28
	lw	$2,88($fp)
	.set	macro
	.set	reorder

$L21:
	li	$4,1			# 0x1
	lw	$2,88($fp)
$L28:
	jal	$31,$2
	lui	$15,%hi(gf) # high
	ld	$16,32($sp)
	l.s	$f0,%lo(gf)($15)
	sll	$2,$22,16
	ld	$17,40($sp)
	sra	$2,$2,16
	s.s	$f0,44($fp)
	ld	$18,48($sp)
	ld	$19,56($sp)
	ld	$20,64($sp)
	ld	$21,72($sp)
	ld	$22,80($sp)
	ld	$23,88($sp)
	ld	$fp,96($sp)
	ld	$31,104($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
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
