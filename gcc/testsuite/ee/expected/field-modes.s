	.file	1 "field-modes.c"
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
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,80,$31		# vars= 0, regs= 9/0, args= 0, extra= 0
	.mask	0x80ff0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	lui	$7,%hi(gb) # high
	sd	$16,0($sp)
	lui	$14,%hi(gn) # high
	sd	$18,16($sp)
	addiu	$14,$14,%lo(gn) # low
	sll	$16,$4,24
	sd	$17,8($sp)
	sra	$16,$16,24
	sd	$19,24($sp)
	srl	$15,$16,31
	sd	$20,32($sp)
	sd	$21,40($sp)
	addu	$15,$16,$15
	sd	$22,48($sp)
	sra	$15,$15,1
	sd	$23,56($sp)
	sll	$15,$15,1
	sd	$31,64($sp)
	move	$18,$6
	subu	$12,$15,$16
	li	$13,3			# 0x3
	lbu	$9,%lo(gb)($7)
	move	$8,$14
	li	$10,-1			# 0xffffffffffffffff
$L9:
	.set	noreorder
	.set	nomacro
	beql	$16,$13,$L5
	lw	$15,64($14)
	.set	macro
	.set	reorder

	move	$9,$12
	li	$11,1			# 0x1
	andi	$13,$13,0x00ff
$L8:
	addu	$13,$13,-1
	.set	noreorder
	.set	nomacro
	bne	$13,$10,$L9
	sw	$16,8($8)
	.set	macro
	.set	reorder

	lui	$15,%hi(sn) # high
	sb	$9,%lo(gb)($7)
	lui	$14,%hi(gn) # high
	or	$21,$13,$11
	addiu	$23,$15,%lo(sn) # low
	addiu	$20,$14,%lo(gn) # low
	lui	$19,%hi(gl) # high
	dli	$22,0xfffffffffffffc07		# -1017
	li	$17,2			# 0x2
	ld	$15,24($23)
$L27:
	addu	$4,$16,$21
	.set	noreorder
	.set	nomacro
	jal	e1
	sd	$15,%lo(gl)($19)
	.set	macro
	.set	reorder

	dsll	$2,$2,32
	ld	$15,48($20)
	dsrl	$2,$2,32
	ld	$14,%lo(gl)($19)
	andi	$2,$2,0x7f
	and	$15,$15,$22
	dsll	$2,$2,3
	subu	$12,$0,$16
	or	$15,$15,$2
	addu	$11,$12,15
	sd	$15,48($20)
	slt	$13,$12,0
	movn	$12,$11,$13
	dsll	$15,$14,1
	slt	$14,$14,$15
	.set	noreorder
	.set	nomacro
	bne	$14,$0,$L15
	sra	$16,$12,4
	.set	macro
	.set	reorder

	li	$16,1			# 0x1
$L15:
	addu	$17,$17,-2
	.set	noreorder
	.set	nomacro
	bgezl	$17,$L27
	ld	$15,24($23)
	.set	macro
	.set	reorder

	lui	$15,%hi(gb) # high
	lui	$14,%hi(gfa) # high
	sb	$16,%lo(gb)($15)
	addiu	$19,$14,%lo(gfa) # low
	li	$20,4			# 0x4
	move	$17,$0
$L18:
	lw	$16,4($18)
	move	$5,$17
	lw	$2,88($18)
	move	$4,$20
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$17,$17,1
	.set	macro
	.set	reorder

	move	$4,$2
	lw	$2,88($18)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$5,$0
	.set	macro
	.set	reorder

	andi	$2,$2,0x7
	slt	$15,$17,4
	sll	$2,$2,2
	addu	$2,$2,$19
	l.s	$f0,0($2)
	.set	noreorder
	.set	nomacro
	bne	$15,$0,$L18
	s.s	$f0,40($16)
	.set	macro
	.set	reorder

	lui	$15,%hi(gi) # high
	ld	$16,0($sp)
	lw	$2,%lo(gi)($15)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$22,48($sp)
	ld	$23,56($sp)
	ld	$31,64($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

$L5:
	move	$11,$0
	.set	noreorder
	.set	nomacro
	b	$L8
	sw	$15,68($5)
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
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
