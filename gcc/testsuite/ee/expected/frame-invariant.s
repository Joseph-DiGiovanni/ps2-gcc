	.file	1 "frame-invariant.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f
	.file	2 "frame-invariant.c"
	.ent	f
f:
	.frame	$fp,336,$31		# vars= 256, regs= 8/0, args= 16, extra= 0
	.mask	0xc0c00000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	move	$25,$6
	sd	$fp,304($sp)
	move	$15,$7
	move	$fp,$sp
	sd	$23,288($sp)
	sd	$31,320($sp)
	move	$14,$8
	sd	$22,272($sp)
	move	$13,$10
	sw	$4,176($fp)
	move	$12,$11
	sw	$5,180($fp)
	move	$23,$0
	addu	$2,$4,15
	sw	$9,184($fp)
	srl	$2,$2,4
	addu	$4,$fp,16
	sll	$2,$2,4
	sq $12,192($fp)
	subu	$sp,$sp,$2
	sq $13,208($fp)
	addu	$5,$sp,16
	sq $14,224($fp)
	sq $15,240($fp)
	.set	noreorder
	.set	nomacro
	jal	g
	sq $25,256($fp)
	.set	macro
	.set	reorder

	lw	$2,176($fp)
	lq $12,192($fp)
	lq $13,208($fp)
	lq $14,224($fp)
	lq $15,240($fp)
	.set	noreorder
	.set	nomacro
	blez	$2,$L8
	lq $25,256($fp)
	.set	macro
	.set	reorder

	.p2align 3
$L6:
	addu	$22,$23,1
	lw	$10,184($fp)
	addu	$4,$fp,16
	sll	$3,$23,2
	sll	$2,$22,2
	addu	$3,$4,$3
	addu	$2,$4,$2
	lw	$6,180($fp)
	move	$4,$10
	move	$11,$13
	subu	$4,$4,$13
	move	$7,$25
	sw	$4,184($fp)
	addu	$13,$13,$12
	lw	$4,0($3)
	move	$8,$15
	lw	$5,0($2)
	move	$9,$14
	move	$2,$6
	sw	$12,0($sp)
	addu	$2,$2,$25
	xor	$12,$12,$23
	xor	$25,$25,$15
	sw	$2,180($fp)
	sq $12,192($fp)
	move	$23,$22
	sq $13,208($fp)
	sq $14,224($fp)
	sq $15,240($fp)
	.set	noreorder
	.set	nomacro
	jal	h
	sq $25,256($fp)
	.set	macro
	.set	reorder

	lq $14,224($fp)
	lq $15,240($fp)
	lw	$3,176($fp)
	addu	$15,$15,$14
	lq $12,192($fp)
	addu	$14,$14,$3
	slt	$2,$23,$3
	lq $13,208($fp)
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L6
	lq $25,256($fp)
	.set	macro
	.set	reorder

$L8:
	lw	$4,180($fp)
	lw	$3,184($fp)
	addu	$2,$4,$12
	addu	$4,$25,$3
	addu	$3,$14,$15
	addu	$2,$2,$4
	addu	$3,$3,$13
	addu	$2,$2,$3
	move	$sp,$fp
	ld	$31,320($sp)
	ld	$fp,304($sp)
	ld	$23,288($sp)
	ld	$22,272($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	f
