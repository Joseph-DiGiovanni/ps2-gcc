	.file	1 "sched-barrier.c"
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
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(gn) # high
	move	$12,$0
	addiu	$14,$14,%lo(gn) # low
	sll	$9,$9,24
	ld	$15,32($14)
	sra	$9,$9,24
	lw	$13,40($14)
	andi	$10,$10,0xffff
	sd	$15,32($12)
	sw	$13,40($12)
	addu	$10,$10,-1
	lw	$15,0
	addu	$14,$14,32
	andi	$10,$10,0xffff
	li	$12,99			# 0x63
	sll	$15,$15,2
	addu	$8,$15,$14
$L6:
	l.s	$f0,0($8)
	addu	$15,$9,1
	dsll	$13,$15,56
	sll	$9,$15,24
	.set	noreorder
	nop
	nop
	div.s	$f0,$f0,$f12
	.set	reorder
	dsra	$13,$13,56
	sra	$9,$9,24
	ori	$14,$13,0xff
	slt	$15,$11,$9
	or	$10,$10,$13
	movn	$10,$14,$15
	addu	$12,$12,-1
	.set	noreorder
	.set	nomacro
	bgez	$12,$L6
	s.s	$f0,0($8)
	.set	macro
	.set	reorder

	dsll	$15,$10,32
	lui	$14,%hi(gfa) # high
	dsra	$15,$15,32
	addiu	$14,$14,%lo(gfa) # low
	andi	$15,$15,0x7
	sll	$15,$15,2
	addu	$15,$15,$14
	.set	noreorder
	.set	nomacro
	j	$31
	l.s	$f0,0($15)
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
