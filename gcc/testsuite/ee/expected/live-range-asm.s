	.file	1 "live-range-asm.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.ent	f
f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$10,$6,4
	sll	$11,$6,5
$L2:
	lq $14,0($5)
	addu	$7,$7,-1
	lq $15,16($5)
 #APP
	mtsab $6, 0
	qfsrv $13, $14, $15
	qfsrv $12, $15, $14
 #NO_APP
	sq $13,0($4)
	addu	$5,$5,$10
	sq $12,16($4)
	.set	noreorder
	.set	nomacro
	bgtz	$7,$L2
	addu	$4,$4,$11
	.set	macro
	.set	reorder

	addu	$14,$10,$5
	lq $15,0($14)
	.set	noreorder
	.set	nomacro
	j	$31
	sq $15,0($4)
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
