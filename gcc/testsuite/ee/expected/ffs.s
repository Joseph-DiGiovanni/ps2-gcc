	.file	1 "ffs.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	move	$2,$0
	beq	$4,$0,2f
1:	and	$3,$4,0x0001
	addu	$2,$2,1
	nop
	nop
	nop
	beq	$3,$0,1b
	srl	$4,$4,1
2:
	.set	reorder
	j	$31
	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	move	$2,$0
	move	$5,$4
	beq	$5,$0,2f
1:	and	$3,$5,0x0001
	addu	$2,$2,1
	nop
	nop
	nop
	beq	$3,$0,1b
	srl	$5,$5,1
2:
	.set	reorder
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	f2
