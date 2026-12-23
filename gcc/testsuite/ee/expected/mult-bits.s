	.file	1 "mult-bits.c"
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
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x1
	.set	macro
	.set	reorder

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
	subu	$2,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x1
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
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$4,0x1
	.set	macro
	.set	reorder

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
	mult	$5,$4
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x1
	.set	macro
	.set	reorder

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
	mflo	$2
	#nop
	#nop
	andi	$2,$2,0x1
	.set	noreorder
	.set	nomacro
	j	$31
	dsll	$2,$2,32
	.set	macro
	.set	reorder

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
	sll	$5,$5,16
	sra	$5,$5,16
	mult	$2,$4,$5
	andi	$2,$2,0xffff
	.set	noreorder
	.set	nomacro
	j	$31
	dsll	$2,$2,32
	.set	macro
	.set	reorder

	.end	a6
	.align	2
	.p2align 3,,7
	.globl	b1
	.text
	.ent	b1
b1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$5,$0,$5
	ld	$2,8($4)
	mult	$5,$5,$6
	dli	$3,0xfffffffeffffffff		# -4294967297
	and	$2,$2,$3
	andi	$5,$5,0x1
	dsll	$5,$5,32
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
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
	subu	$5,$0,$5
	ld	$2,8($4)
	mult	$5,$5,$6
	dli	$3,0xfffffff1ffffffff		# -60129542145
	and	$2,$2,$3
	andi	$5,$5,0x7
	dsll	$5,$5,33
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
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
	subu	$5,$0,$5
	ld	$2,8($4)
	mult	$5,$5,$6
	dli	$3,0xffffffefffffffff		# -68719476737
	and	$2,$2,$3
	andi	$5,$5,0x1
	dsll	$5,$5,36
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	b3
	.align	2
	.p2align 3,,7
	.globl	b4
	.text
	.ent	b4
b4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,8($4)
	subu	$5,$6,$5
	andi	$5,$5,0x1
	dli	$3,0xfffffffeffffffff		# -4294967297
	dsll	$5,$5,32
	and	$2,$2,$3
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	b4
	.align	2
	.p2align 3,,7
	.globl	b5
	.text
	.ent	b5
b5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,8($4)
	andi	$5,$5,0x1
	dli	$3,0xfffffffeffffffff		# -4294967297
	dsll	$5,$5,32
	and	$2,$2,$3
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	b5
	.align	2
	.p2align 3,,7
	.globl	b6
	.text
	.ent	b6
b6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ori	$6,$6,0x2
	ld	$2,8($4)
	mult	$5,$5,$6
	dli	$3,0xfffffffeffffffff		# -4294967297
	and	$2,$2,$3
	andi	$5,$5,0x1
	dsll	$5,$5,32
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	b6
	.align	2
	.p2align 3,,7
	.globl	b7
	.text
	.ent	b7
b7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$6,$6,16
	ld	$3,8($4)
	sra	$6,$6,16
	dli	$2,0xfffffff1ffffffff		# -60129542145
	mult	$5,$5,$6
	and	$3,$3,$2
	andi	$5,$5,0x7
	dsll	$5,$5,33
	or	$3,$3,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$3,8($4)
	.set	macro
	.set	reorder

	.end	b7
	.align	2
	.p2align 3,,7
	.globl	b8
	.text
	.ent	b8
b8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ori	$6,$6,0x80
	ld	$2,8($4)
	mult	$5,$5,$6
	dli	$3,0xfffffff1ffffffff		# -60129542145
	and	$2,$2,$3
	andi	$5,$5,0x7
	dsll	$5,$5,33
	or	$2,$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	b8
	.align	2
	.p2align 3,,7
	.globl	b9
	.text
	.ent	b9
b9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$5,$5,$6
	ld	$6,8($4)
	dli	$3,0xfffffffeffffffff		# -4294967297
	and	$6,$6,$3
	sll	$2,$5,1
	addu	$2,$2,$5
	andi	$2,$2,0x1
	dsll	$2,$2,32
	or	$6,$6,$2
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$6,8($4)
	.set	macro
	.set	reorder

	.end	b9
	.align	2
	.p2align 3,,7
	.globl	c1
	.text
	.ent	c1
c1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,16
	sra	$5,$5,16
	mult	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x00ff
	.set	macro
	.set	reorder

	.end	c1
	.align	2
	.p2align 3,,7
	.globl	c2
	.text
	.ent	c2
c2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$5,$4
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x00ff
	.set	macro
	.set	reorder

	.end	c2
	.align	2
	.p2align 3,,7
	.globl	c3
	.text
	.ent	c3
c3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$5,$4
	mflo	$2
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x00ff
	.set	macro
	.set	reorder

	.end	c3
	.align	2
	.p2align 3,,7
	.globl	c4
	.text
	.ent	c4
c4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,16
	sra	$5,$5,16
	mult	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	andi	$2,$2,0x00ff
	.set	macro
	.set	reorder

	.end	c4
	.align	2
	.p2align 3,,7
	.globl	c5
	.text
	.ent	c5
c5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$2,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sll	$2,$2,24
	.set	macro
	.set	reorder

	.end	c5
