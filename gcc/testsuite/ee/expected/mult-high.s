	.file	1 "mult-high.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	a1
	.text
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mfhi	$2
	#nop
	j	$31
	.end	a1
	.align	2
	.p2align 3,,7
	.globl	a2
	.text
	.ent	a2
a2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	lw	$3,gi
	#nop
	addu	$3,$3,1
	mfhi	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$3,gi
	.set	macro
	.set	reorder

	.end	a2
	.align	2
	.p2align 3,,7
	.globl	a3
	.text
	.ent	a3
a3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	multu	$4,$5
	mfhi	$2
	#nop
	j	$31
	.end	a3
	.align	2
	.p2align 3,,7
	.globl	a4
	.text
	.ent	a4
a4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$3,1431633920			# 0x55550000
	move	$2,$4
	ori	$3,$3,0x5556
	mult	$2,$3
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$4,$4,32
	dsll	$2,$2,32
	dsrl	$4,$4,32
	or	$2,$2,$4
	dsra	$2,$2,32
	j	$31
	.end	a4
	.align	2
	.p2align 3,,7
	.globl	a5
	.text
	.ent	a5
a5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	dsra	$2,$2,33
	j	$31
	.end	a5
	.align	2
	.p2align 3,,7
	.globl	a6
	.text
	.ent	a6
a6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mflo	$3
	#nop
	#nop
	mfhi	$2
	#nop
	dsll	$3,$3,32
	dsll	$2,$2,32
	dsrl	$3,$3,32
	or	$2,$2,$3
	.set	noreorder
	.set	nomacro
	j	$31
	dsra	$2,$2,32
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.p2align 3,,7
	.globl	a7
	.text
	.ent	a7
a7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$5
	mfhi	$2
	#nop
	#nop
	mult	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$4
	.set	macro
	.set	reorder

	.end	a7
	.align	2
	.p2align 3,,7
	.globl	a8
	.text
	.ent	a8
a8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$3,3			# 0x3
	li	$5,3			# 0x3
	div	$0,$4,$3
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	mflo	$4
	#nop
	#nop
	mfhi	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$4,$2
	.set	macro
	.set	reorder

	.end	a8
	.align	2
	.p2align 3,,7
	.globl	a9
	.text
	.ent	a9
a9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,16
	.set	macro
	.set	reorder

	.end	a9
	.align	2
	.p2align 3,,7
	.globl	b1
	.text
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$2
	.set	macro
	.set	reorder

	.end	b1
	.align	2
	.p2align 3,,7
	.globl	b2
	.text
	.ent	b2
b2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$4,$6
	.set	macro
	.set	reorder

	.end	b2
	.align	2
	.p2align 3,,7
	.globl	b3
	.text
	.ent	b3
b3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	sra	$2,$2,3
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x00ff
	.set	macro
	.set	reorder

	.end	b3

	.extern	gi, 4
