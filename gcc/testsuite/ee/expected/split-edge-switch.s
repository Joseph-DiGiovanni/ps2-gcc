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
	.set	noreorder
	.set	nomacro
	b	$L20
	lb	$2,0($4)
	.set	macro
	.set	reorder

	.p2align 3
$L18:
	#nop
	addu	$2,$3,-34
	sll	$2,$2,24
	sra	$2,$2,24
	sltu	$3,$2,29
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L17
	sll	$2,$2,2
	.set	macro
	.set	reorder

	lw	$3,$L13($2)
	#nop
	j	$3
	.rdata
	.align	4
$L13:
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L6
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.word	$L17
	.text
	.p2align 2
$L17:
	lbu	$2,0($4)
	#nop
	sb	$2,0($5)
	addu	$5,$5,1
$L6:
	addu	$4,$4,1
	lb	$2,0($4)
$L20:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L18
	lbu	$3,0($4)
	.set	macro
	.set	reorder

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
	bne	$2,$0,$L24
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
	bne	$2,$0,$L24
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
$L24:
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
