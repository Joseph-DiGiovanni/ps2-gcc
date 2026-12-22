	.file	1 "live-range-loop.c"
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
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,64,$31		# vars= 0, regs= 7/1, args= 0, extra= 0
	.mask	0x803f0000,-16
	.fmask	0x00100000,-8
	subu	$sp,$sp,64
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$19,24($sp)
	move	$16,$4
	sd	$21,40($sp)
	move	$17,$8
	sd	$18,16($sp)
	sll	$19,$6,24
	sd	$20,32($sp)
	move	$21,$5
	sd	$31,48($sp)
	slt	$5,$8,1
	s.s	$f20,56($sp)
	sra	$19,$19,24
	l.s	$f20,16($4)
	.set	noreorder
	nop
	nop
	div.s	$f20,$f20,$f20
	.set	reorder
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$4,$0
	.set	macro
	.set	reorder

	lui	$15,%hi(gp) # high
	addu	$5,$16,32
	lw	$4,%lo(gp)($15)
	lui	$15,%hi(sn) # high
	addu	$4,$4,32
	addiu	$15,$15,%lo(sn) # low
	sb	$17,12($15)
	.set	noreorder
	.set	nomacro
	jal	eV
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L14
	move	$20,$17
	.set	macro
	.set	reorder

	lui	$15,%hi(gn) # high
	lui	$18,%hi(gb) # high
	addiu	$17,$15,%lo(gn) # low
$L13:
	.set	noreorder
	.set	nomacro
	jal	e1
	lbu	$4,%lo(gb)($18)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$20,$0,$L11
	move	$15,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beql	$19,$0,$L31
	sb	$15,0($17)
	.set	macro
	.set	reorder

	sb	$0,12($16)
$L11:
	sb	$15,0($17)
$L31:
	lw	$16,0($16)
	bne	$16,$0,$L13
$L14:
	move	$2,$21
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$31,48($sp)
	l.s	$f20,56($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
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
