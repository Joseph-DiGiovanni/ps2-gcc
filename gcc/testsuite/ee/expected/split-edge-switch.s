	.file	1 "split-edge-switch.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "split-edge-switch.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$6,0($4)
	#nop
	move	$2,$6
	beq	$2,$0,$L16
	.p2align 3
$L5:
	addu	$2,$2,-34
	sll	$2,$2,24
	sra	$2,$2,24
	sltu	$3,$2,29
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L12
	sll	$2,$2,2
	.set	macro
	.set	reorder

	lw	$3,$L13($2)
	#nop
	j	$3
	.rdata
	.align	4
$L13:
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L6
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.word	$L12
	.text
	.p2align 2
$L12:
	sb	$6,0($5)
	addu	$5,$5,1
$L6:
	addu	$4,$4,1
	lbu	$2,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L5
	move	$6,$2
	.set	macro
	.set	reorder

$L16:
	j	$31
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,32($sp)
	move	$16,$4
	lw	$2,0($16)
	lw	$3,0($17)
	lw	$4,0($2)
	.set	noreorder
	.set	nomacro
	jal	cmp
	lw	$5,0($3)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L20
	ld	$31,32($sp)
	.set	macro
	.set	reorder

	lw	$2,0($16)
	lw	$3,0($17)
	lw	$4,4($2)
	.set	noreorder
	.set	nomacro
	jal	cmp
	lw	$5,4($3)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L20
	ld	$31,32($sp)
	.set	macro
	.set	reorder

	lw	$2,4($16)
	lw	$3,0($17)
	lw	$4,4($2)
	.set	noreorder
	.set	nomacro
	jal	cmp
	lw	$5,4($3)
	.set	macro
	.set	reorder

	ld	$31,32($sp)
$L20:
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2
