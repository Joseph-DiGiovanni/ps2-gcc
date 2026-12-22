	.file	1 "live-range-start.i"
gcc2_compiled.:
__gnu_compiled_c:
	.rdata
	.align	3
	.type	 ctab,@object
	.size	 ctab,32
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
	.p2align 3
	.globl	f1
	.text
	.file	2 "live-range-start.c"
	.ent	f1
f1:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	lw	$6,gp
	sd	$31,32($sp)
	dli	$5,0xfffffffffffffff8		# -8
	sd	$17,16($sp)
	move	$8,$4
	sd	$16,0($sp)
	move	$7,$0
	lwu	$3,gi
	ld	$2,48($6)
	andi	$3,$3,0x7
	and	$2,$2,$5
	or	$2,$2,$3
	sd	$2,48($6)
	lui	$5,%hi(gua) # high
	lui	$3,%hi(ctab) # high
	lui	$2,%hi(gna) # high
	lw	$4,%lo(ctab)($3)
	addiu	$2,$2,%lo(gna) # low
	move	$17,$2
	li	$16,96			# 0x60
	sw	$4,%lo(gua)($5)
	.p2align 3
$L9:
	li	$5,305397760			# 0x12340000
	move	$4,$7
	ori	$5,$5,0x5678
	lw	$2,88($8)
	mult	$4,$5
	mflo	$5
	#nop
	jal	$31,$2
	move	$7,$2
	andi	$2,$7,0x3
	mult	$3,$2,$16
	.set	noreorder
	.set	nomacro
	b	$L9
	addu	$8,$3,$17
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,80,$31		# vars= 0, regs= 10/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sd	$19,48($sp)
	sd	$18,32($sp)
	move	$19,$7
	sd	$17,16($sp)
	move	$18,$6
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,64($sp)
	move	$16,$5
	.p2align 3
$L21:
	lw	$4,0($16)
$L23:
	addu	$17,$17,-1
	.set	noreorder
	.set	nomacro
	jal	e1
	addu	$16,$16,4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgtz	$17,$L21
	addu	$18,$18,$2
	.set	macro
	.set	reorder

	subu	$18,$18,$19
	.set	noreorder
	.set	nomacro
	jal	e1
	move	$4,$18
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L23
	lw	$4,0($16)
	.set	macro
	.set	reorder

	addu	$2,$18,$17
	ld	$31,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f2

	.extern	gna, 384
	.extern	gua, 128
	.extern	gi, 4
	.extern	gp, 4
