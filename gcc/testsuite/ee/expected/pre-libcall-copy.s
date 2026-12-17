	.file	1 "pre-libcall-copy.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall-copy.c"
	.ent	f1
f1:
	.frame	$sp,144,$31		# vars= 80, regs= 6/1, args= 0, extra= 0
	.mask	0x80030000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,144
	s.s	$f20,128($sp)
	move	$4,$sp
	sd	$17,96($sp)
	sd	$16,80($sp)
	sd	$31,112($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	mov.s	$f20,$f12
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	fptosi
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	li	$4,12			# 0xc
	lui	$3,%hi(gs) # high
	mult	$4,$16,$4
	sll	$2,$16,2
	addiu	$3,$3,%lo(gs) # low
	addu	$17,$sp,$2
	addu	$16,$4,$3
	lw	$2,0($16)
	.p2align 3
$L12:
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L12
	lw	$2,0($16)
	.set	macro
	.set	reorder

	#nop
	lw	$2,0($17)
	.p2align 3
$L13:
	addu	$4,$sp,32
	.set	noreorder
	.set	nomacro
	jal	g
	sw	$2,40($sp)
	.set	macro
	.set	reorder

	lw	$3,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$3,$0,$L13
	lw	$2,0($17)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L12
	lw	$2,0($16)
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,96,$31		# vars= 16, regs= 8/1, args= 0, extra= 0
	.mask	0x80070000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,96
	s.s	$f20,80($sp)
	sd	$18,48($sp)
	sd	$17,32($sp)
	sd	$16,16($sp)
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	g
	mov.s	$f20,$f12
	.set	macro
	.set	reorder

	sll	$2,$2,24
	mov.s	$f12,$f20
	.set	noreorder
	.set	nomacro
	jal	fptosi
	sra	$18,$2,24
	.set	macro
	.set	reorder

	li	$4,12			# 0xc
	lui	$3,%hi(gs+4) # high
	mult	$4,$16,$4
	sll	$2,$16,2
	addiu	$3,$3,%lo(gs+4) # low
	addu	$17,$sp,$2
	addu	$16,$4,$3
	lw	$2,0($16)
	.p2align 3
$L24:
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L24
	lw	$2,0($16)
	.set	macro
	.set	reorder

	sw	$18,0($17)
	.p2align 3
$L25:
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	lw	$2,0($16)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L25
	sw	$18,0($17)
	.set	macro
	.set	reorder

	b	$L24
	.end	f2
