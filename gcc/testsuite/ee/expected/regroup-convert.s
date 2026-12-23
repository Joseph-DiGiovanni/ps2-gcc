	.file	1 "regroup-convert.c"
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
	slt	$4,$4,$5
	addu	$6,$6,$9
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L3
	addu	$2,$8,$7
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$6,$2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L3:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$9
	.set	macro
	.set	reorder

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
	addu	$2,$4,$8
	addu	$5,$6,$5
	addu	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$7
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,16
	sll	$7,$7,24
	sra	$5,$5,16
	sra	$7,$7,24
	addu	$2,$4,$5
	slt	$5,$5,$4
	addu	$2,$2,$6
	addu	$2,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	xor	$2,$4,$5
	sltu	$2,$2,1
	addu	$2,$6,$2
	xor	$6,$6,$7
	addu	$2,$2,$4
	sltu	$6,$0,$6
	addu	$2,$2,$6
	slt	$7,$7,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$7
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	addu	$5,$5,1
	addu	$7,$2,$7
	addu	$2,$2,$6
	addu	$2,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.text
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	move	$2,$5
	sra	$4,$4,16
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L10
	addu	$5,$2,$4
	.set	macro
	.set	reorder

	addu	$2,$5,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L10:
	addu	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,1
	.set	macro
	.set	reorder

	.end	f7
	.align	2
	.p2align 3,,7
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	daddu	$6,$5,$6
	dsll	$4,$4,1
	dsll	$2,$7,32
	daddu	$4,$4,$6
	dsrl	$2,$2,32
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	f5
