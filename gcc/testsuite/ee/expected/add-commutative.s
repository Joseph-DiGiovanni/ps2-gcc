	.file	1 "add-commutative.c"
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
	.size	ctab,64
ctab:
	.dword	0x1
	.dword	0x5
	.dword	0x9
	.dword	0x16
	.dword	0xfffffffffffffffd
	.dword	0x4
	.dword	0x64
	.dword	0x7
	.sdata
	.align	3
$LC0:
	.ascii	"a%d\000"
	.text
	.align	2
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 0, regs= 10/1, args= 0, extra= 0
	.mask	0xc0ff0000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,96
	sd	$16,0($sp)
	sd	$17,8($sp)
	sd	$18,16($sp)
	sd	$19,24($sp)
	sd	$20,32($sp)
	sd	$21,40($sp)
	sd	$22,48($sp)
	sd	$23,56($sp)
	sd	$fp,64($sp)
	sd	$31,72($sp)
	s.s	$f20,80($sp)
	move	$18,$4
	mov.s	$f20,$f12
	move	$21,$6
	andi	$5,$5,0xff
	sll	$22,$5,24
	sra	$22,$22,24
	move	$19,$0
	move	$20,$0
	lui	$15,%hi(sn) # high
	addiu	$15,$15,%lo(sn) # low
	sh	$22,50($15)
	lw	$15,4($20)
	l.s	$f0,40($15)
	neg.s	$f0,$f0
	lui	$15,%hi(gfa) # high
	s.s	$f0,%lo(gfa)($15)
	move	$15,$0
	andi	$13,$15,0xffff
	dsubu	$15,$4,$13
	sltu	$15,$15,$6
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L5
	move	$23,$0
	.set	macro
	.set	reorder

	ld	$14,64($20)
	dli	$15,0xffffffffff000000		# -16777216
	dsrl	$15,$15,24
	and	$14,$14,$15
	lbu	$15,50($20)
	andi	$15,$15,0x3f
	dsll	$15,$15,32
	dsra	$15,$15,32
	dsll	$14,$14,$15
	lui	$15,%hi(gl) # high
	ld	$15,%lo(gl)($15)
	daddu	$14,$14,$15
	lui	$15,%hi(gn+24) # high
	sd	$14,%lo(gn+24)($15)
	dsll	$15,$22,56
	dsra	$15,$15,56
	slt	$15,$15,$13
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L52
	dsll	$15,$18,1
	.set	macro
	.set	reorder

	sltu	$15,$13,1
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L6
	dsll	$15,$18,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L9
	lb	$23,74($20)
	.set	macro
	.set	reorder

$L6:
$L52:
	daddu	$15,$15,$18
	dsll	$15,$15,2
	daddu	$15,$15,$18
	dsll	$15,$15,35
	dsra	$15,$15,32
	lui	$14,%hi(gna) # high
	addiu	$14,$14,%lo(gna) # low
	addu	$20,$15,$14
	dsll	$14,$23,56
	dsra	$14,$14,56
	sltu	$13,$19,$14
	dsubu	$15,$0,$18
	move	$18,$14
	movz	$18,$15,$13
$L9:
	lui	$15,%hi(gi) # high
	ld	$14,%lo(gi)($15)
	dsll	$14,$14,33
	dsra	$14,$14,32
	lui	$15,%hi(sh) # high
	addiu	$15,$15,%lo(sh) # low
	addu	$14,$14,$15
	lbu	$15,256($20)
	sh	$15,0($14)
$L5:
	move	$4,$18
	.set	noreorder
	.set	nomacro
	jal	__moddi3
	dli	$5,0x3c		# 60
	.set	macro
	.set	reorder

	andi	$2,$2,0x1f
	dsll	$2,$2,35
	dsra	$2,$2,32
	lui	$15,%hi(gua) # high
	addiu	$15,$15,%lo(gua) # low
	addu	$2,$2,$15
	lui	$15,%hi(gp) # high
	lw	$15,%lo(gp)($15)
	lw	$15,0($15)
	ld	$15,8($15)
	sd	$15,0($2)
	dsll	$4,$23,56
	dsra	$4,$4,56
	dsll	$16,$22,56
	dsra	$16,$16,56
	lw	$2,96($20)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$5,$16
	.set	macro
	.set	reorder

	move	$17,$2
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	dli	$5,0x3e8		# 1000
	.set	macro
	.set	reorder

	slt	$2,$2,$17
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L12
	lui	$15,%hi(gl) # high
	.set	macro
	.set	reorder

	ld	$15,%lo(gl)($15)
	.set	noreorder
	.set	nomacro
	b	$L13
	dsll	$15,$15,1
	.set	macro
	.set	reorder

$L12:
	ld	$15,%lo(gl)($15)
$L13:
	sd	$15,24($20)
	lh	$14,82($20)
	sltu	$15,$14,8
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L43
	dli	$15,0x1		# 1
	.set	macro
	.set	reorder

	dsll	$15,$14,32
	dsra	$15,$15,32
	sll	$15,$15,2
	lui	$14,%hi($L44) # high
	addiu	$14,$14,%lo($L44) # low
	addu	$15,$15,$14
	lw	$15,0($15)
	j	$15
	.rdata
	.align	2
$L44:
	.word	$L15
	.word	$L16
	.word	$L20
	.word	$L22
	.word	$L30
	.word	$L31
	.word	$L37
	.word	$L38
	.text
$L15:
	move	$13,$0
	andi	$4,$13,0xffff
	.set	noreorder
	.set	nomacro
	jal	e2
	move	$5,$18
	.set	macro
	.set	reorder

	dsll	$2,$2,32
	dsra	$2,$2,32
	lui	$15,%hi(gba) # high
	addiu	$15,$15,%lo(gba) # low
	addu	$2,$2,$15
	lbu	$4,0($2)
	.set	noreorder
	nop
	nop
	div.s	$f12,$f20,$f20
	.set	reorder
	lui	$15,%hi(sn) # high
	.set	noreorder
	.set	nomacro
	jal	e3
	lw	$5,%lo(sn)($15)
	.set	macro
	.set	reorder

$L16:
	c.eq.s	$f20,$f20
	.set	noreorder
	.set	nomacro
	bc1f	$L17
	dli	$15,0x9abc		# 39612
	.set	macro
	.set	reorder

	li	$14,65536			# 0x10000
	addu	$14,$20,$14
	sltu	$15,$19,1
	dsll	$15,$15,32
	dsra	$15,$15,32
	.set	noreorder
	.set	nomacro
	b	$L14
	sb	$15,83($14)
	.set	macro
	.set	reorder

$L17:
	daddiu	$15,$15,1
	lw	$14,0($20)
	sd	$21,8($14)
	and	$15,$15,$21
	sd	$15,si
	lui	$14,%hi(gu) # high
	.set	noreorder
	.set	nomacro
	b	$L14
	sd	$15,%lo(gu)($14)
	.set	macro
	.set	reorder

$L20:
	dli	$15,0x1		# 1
	.set	noreorder
	.set	nomacro
	beq	$21,$15,$L14
	l.s	$f0,sf
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L1
	mul.s	$f0,$f20,$f0
	.set	macro
	.set	reorder

$L22:
$L29:
	b	$L29
$L30:
	dsll	$5,$22,56
	dsra	$5,$5,56
	and	$5,$21,$5
	lui	$4,%hi($LC0) # high
	.set	noreorder
	.set	nomacro
	jal	ev
	addiu	$4,$4,%lo($LC0) # low
	.set	macro
	.set	reorder

$L31:
	move	$fp,$0
	daddiu	$fp,$fp,2
	slt	$15,$fp,10
$L53:
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L14
	daddiu	$fp,$fp,2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L53
	slt	$15,$fp,10
	.set	macro
	.set	reorder

$L37:
	mtc1	$23,$f0
	cvt.s.w $f0,$f0
	l.s	$f1,48($20)
	mul.s	$f0,$f0,$f1
	lui	$15,%hi(sn+20) # high
	.set	noreorder
	.set	nomacro
	b	$L14
	s.s	$f0,%lo(sn+20)($15)
	.set	macro
	.set	reorder

$L38:
	move	$13,$0
	lui	$15,%hi(gfa) # high
	addiu	$11,$15,%lo(gfa) # low
	lui	$15,%hi(gn) # high
	addiu	$15,$15,%lo(gn) # low
	l.s	$f1,36($15)
	lw	$12,4($15)
	or	$14,$fp,$21
	dsll	$14,$14,32
	dsra	$14,$14,32
	lui	$15,%hi(gba) # high
	addiu	$15,$15,%lo(gba) # low
	addu	$5,$14,$15
	l.s	$f0,20($11)
$L50:
	sub.s	$f0,$f0,$f1
	s.s	$f0,20($11)
	lbu	$15,0($5)
	mtc1	$15,$f0
	cvt.s.w $f0,$f0
	daddiu	$13,$13,1
	slt	$15,$13,4
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L14
	s.s	$f0,40($12)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L50
	l.s	$f0,20($11)
	.set	macro
	.set	reorder

$L43:
	sd	$15,si
$L14:
	lui	$14,%hi(gn) # high
	addiu	$14,$14,%lo(gn) # low
	lhu	$15,50($14)
	ori	$15,$15,0x4
	dli	$4,0x1		# 1
	.set	noreorder
	.set	nomacro
	bltz	$4,$L46
	sh	$15,50($14)
	.set	macro
	.set	reorder

	jal	__floatdisf
	.set	noreorder
	.set	nomacro
	b	$L51
	ld	$16,0($sp)
	.set	macro
	.set	reorder

$L46:
	jal	__floatdisf
	add.s	$f0,$f0,$f0
$L1:
	ld	$16,0($sp)
$L51:
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$20,32($sp)
	ld	$21,40($sp)
	ld	$22,48($sp)
	ld	$23,56($sp)
	ld	$fp,64($sp)
	ld	$31,72($sp)
	l.s	$f20,80($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.section	.sbss
si:
	.align	3
	.space	8
	.previous
	.section	.bss
sn:
	.align	3
	.space	104
	.previous
	.section	.bss
sh:
	.align	3
	.space	40
	.previous
