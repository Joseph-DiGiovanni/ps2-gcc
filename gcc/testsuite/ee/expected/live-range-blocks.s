	.file	1 "live-range-blocks.c"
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
	.sdata
	.align	2
$LC0:
	.word	1132396544
	.align	2
$LC1:
	.word	-1069547520
	.text
	.align	2
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,32,$31		# vars= 0, regs= 3/1, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00100000,-8
	subu	$sp,$sp,32
	add.s	$f1,$f12,$f12
	sd	$17,8($sp)
	lui	$15,%hi(gp) # high
	sd	$16,0($sp)
	sd	$31,16($sp)
	li	$17,9			# 0x9
	s.s	$f20,24($sp)
	lw	$15,%lo(gp)($15)
	l.s	$f0,16($15)
	add.s	$f0,$f0,$f1
	s.s	$f0,16($15)
	lui	$14,%hi($LC0) # high
$L19:
	andi	$15,$17,0x7
	addiu	$14,$14,%lo($LC0) # low
	sll	$15,$15,2
	l.s	$f13,0($14)
	addu	$17,$17,-1
	lui	$14,%hi(gfa) # high
	addiu	$14,$14,%lo(gfa) # low
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	jal	eg
	l.s	$f12,0($15)
	.set	macro
	.set	reorder

	li	$15,-1			# 0xffffffffffffffff
	.set	noreorder
	.set	nomacro
	bne	$17,$15,$L19
	lui	$14,%hi($LC0) # high
	.set	macro
	.set	reorder

	lui	$15,%hi($LC1) # high
	addu	$16,$16,-1
	addiu	$15,$15,%lo($LC1) # low
	l.s	$f20,0($15)
	lui	$15,%hi(gn+48) # high
	lw	$4,%lo(gn+48)($15)
	.set	noreorder
	.set	nomacro
	jal	eb
	andi	$4,$4,0x7
	.set	macro
	.set	reorder

	lui	$15,%hi(gp) # high
	lw	$14,%lo(gp)($15)
	lhu	$15,46($14)
	addu	$15,$15,1
	.set	noreorder
	.set	nomacro
	bltz	$16,$L18
	sh	$15,46($14)
	.set	macro
	.set	reorder

	move	$17,$16
	move	$16,$2
$L14:
	.set	noreorder
	.set	nomacro
	jal	eb
	andi	$4,$16,0x00ff
	.set	macro
	.set	reorder

	li	$16,-16777216			# 0xffffffffff000000
	lui	$15,%hi(gp) # high
	lw	$15,%lo(gp)($15)
	lw	$15,0($15)
	addu	$2,$2,$15
	lui	$15,%hi(sn) # high
	.set	noreorder
	.set	nomacro
	bne	$17,$0,$L10
	sw	$2,%lo(sn)($15)
	.set	macro
	.set	reorder

	lui	$15,%hi(gu) # high
	lw	$16,%lo(gu)($15)
$L10:
	addu	$17,$17,-1
	bgez	$17,$L14
$L18:
	mov.s	$f0,$f20
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	l.s	$f20,24($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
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
