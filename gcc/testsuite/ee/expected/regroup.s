	.file	1 "regroup.c"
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
	lw	$2,0($4)
	lw	$14,16($4)
	lw	$15,8($4)
	lw	$13,4($4)
	addu	$2,$2,$14
	lw	$12,12($4)
	addu	$15,$15,$13
	addu	$2,$2,$15
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$12
	.set	macro
	.set	reorder

	.end	f
	.size	f, .-f
	.align	2
	.p2align 3,,7
	.globl	g
	.ent	g
g:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$13,1($4)
	lbu	$14,3($4)
	lbu	$15,2($4)
	sll	$13,$13,8
	lbu	$2,0($4)
	sll	$14,$14,24
	sll	$15,$15,16
	or	$2,$2,$14
	or	$15,$15,$13
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$15
	.set	macro
	.set	reorder

	.end	g
	.size	g, .-g
	.align	2
	.p2align 3,,7
	.globl	h
	.ent	h
h:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$4,$4,$7
	xor	$6,$6,$5
	xor	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$4
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
