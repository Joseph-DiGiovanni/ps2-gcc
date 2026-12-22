	.file	1 "cprop-jump-2.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "cprop-jump-2.c"
	.ent	f1
f1:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	move	$5,$0
	sd	$20,64($sp)
	sd	$19,48($sp)
	li	$20,1			# 0x1
	sd	$18,32($sp)
	move	$19,$0
	sd	$17,16($sp)
	move	$18,$0
	sd	$16,0($sp)
	move	$17,$4
	sd	$31,80($sp)
	move	$4,$0
	lw	$2,88($19)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$16,$0
	.set	macro
	.set	reorder

	lui	$3,%hi(gb) # high
	lui	$4,%hi(gn) # high
	lbu	$5,%lo(gb)($3)
	lw	$4,%lo(gn)($4)
	slt	$2,$2,$5
	xori	$2,$2,0x1
	sw	$2,8($19)
	.p2align 3
$L7:
	sll	$2,$16,1
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L13
	addu	$18,$18,1
	.set	macro
	.set	reorder

	move	$16,$20
	or	$3,$17,$18
	subu	$2,$16,$17
	sw	$16,8($4)
	and	$2,$2,$3
	andi	$20,$2,0xffff
	addu	$18,$18,1
$L13:
	slt	$2,$18,100
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L7
	move	$17,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(gfa) # high
	addiu	$16,$2,%lo(gfa) # low
	.set	noreorder
	.set	nomacro
	blez	$18,$L8
	sw	$0,28($16)
	.set	macro
	.set	reorder

	lui	$3,%hi(gn+88) # high
	move	$4,$18
	lw	$2,%lo(gn+88)($3)
	#nop
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$5,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L12
	lui	$5,%hi(gp) # high
	.set	macro
	.set	reorder

	lui	$6,%hi(sn) # high
	lw	$3,%lo(gp)($5)
	addiu	$4,$6,%lo(sn) # low
	l.s	$f0,16($4)
	addu	$2,$20,-1
	l.s	$f1,32($3)
	andi	$19,$2,0xffff
	sw	$0,20($16)
	add.s	$f0,$f0,$f1
	.set	noreorder
	.set	nomacro
	b	$L11
	s.s	$f0,16($4)
	.set	macro
	.set	reorder

	.p2align 2
$L12:
	lui	$6,%hi(sn) # high
$L11:
	lw	$3,%lo(gp)($5)
	addiu	$4,$6,%lo(sn) # low
	sll	$5,$17,2
	addu	$6,$19,$18
	addu	$3,$3,$19
	andi	$2,$19,0x00ff
	addu	$4,$4,$5
	or	$2,$2,$6
	sb	$19,0($3)
	lui	$16,%hi(gstr) # high
	mtc1	$0,$f12
	addiu	$16,$16,%lo(gstr) # low
	.set	noreorder
	.set	nomacro
	jal	fptodp
	sh	$2,64($4)
	.set	macro
	.set	reorder

	move	$4,$16
	move	$5,$2
	.set	noreorder
	.set	nomacro
	jal	ev
	move	$6,$0
	.set	macro
	.set	reorder

$L8:
	ld	$31,80($sp)
	move	$2,$0
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f1
	.section	.bss
sn:
	.align	3
	.space	96
	.previous
