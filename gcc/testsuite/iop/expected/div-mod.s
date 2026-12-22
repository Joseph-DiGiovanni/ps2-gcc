	.file	1 "div-mod.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.globl	d
	.ent	d
d:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$2,$4,$5
	j	$31
	.end	d
	.align	2
	.globl	m
	.ent	m
m:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	rem	$2,$4,$5
	j	$31
	.end	m
	.align	2
	.globl	ud
	.ent	ud
ud:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,-858993459			# 0xcccccccd
	multu	$4,$2
	mfhi	$3
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	srl	$2,$3,3
	.set	macro
	.set	reorder

	.end	ud
	.align	2
	.globl	d3
	.ent	d3
d3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,1431633920			# 0x55550000
	ori	$2,$2,0x5556
	mult	$4,$2
	sra	$2,$4,31
	mfhi	$3
	#nop
	#nop
	subu	$2,$3,$2
	sll	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	d3
	.align	2
	.globl	d8
	.ent	d8
d8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bgez	$4,$L6
	move	$3,$4
	.set	macro
	.set	reorder

	addu	$3,$4,7
$L6:
	sra	$3,$3,3
	sll	$2,$3,3
	subu	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	d8
	.align	2
	.globl	both
	.ent	both
both:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$4,$4,$5
	mfhi	$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	both
	.align	2
	.globl	mul
	.ent	mul
mul:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$4,1
	addu	$2,$2,$4
	sll	$2,$2,3
	addu	$2,$2,$4
	sll	$2,$2,2
	sll	$3,$4,3
	subu	$3,$3,$4
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$3
	.set	macro
	.set	reorder

	.end	mul
