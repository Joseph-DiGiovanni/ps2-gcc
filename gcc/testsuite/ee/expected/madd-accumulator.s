	.file	1 "madd-accumulator.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$6,$6
	addu	$2,$3,$4
	addu	$5,$4,$5
	mult	$3,$5,$2
	addu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,3
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$5
	mult	$3,$4,$2
	addu	$4,$3,$6
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$5
	addu	$2,$3,$6
	mult	$3,$2,$5
	addu	$2,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	xor	$2,$2,$6
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	mult	$3,$2,$5
	addu	$6,$3,$6
	mult	$2,$2,$5
	subu	$2,$2,$6
	.set	noreorder
	.set	nomacro
	j	$31
	mult	$2,$2,$6
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$5,$4
	addu	$2,$3,$5
	mult	$5,$5,$4
	subu	$5,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	and	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f5
