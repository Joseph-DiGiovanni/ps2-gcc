	.file	1 "bit-field-casts.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(p) # high
	lw	$13,%lo(p)($14)
	ld	$15,0($13)
	dli	$14,0xf0000		# 983040
	ori	$14,$14,0xffff
	dsrl	$15,$15,30
	and	$15,$15,$14
	dsll	$15,$15,40
	lui	$14,%hi(l) # high
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,%lo(l)($14)
	.set	macro
	.set	reorder

	.end	f1
	.size	f1, .-f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(p) # high
	lw	$13,%lo(p)($14)
	ld	$15,8($13)
	lui	$14,%hi(l) # high
	dsll	$15,$15,32
	dsra	$15,$15,32
	sll	$15,$15,12
	sra	$15,$15,12
	dsll	$13,$15,40
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$13,%lo(l)($14)
	.set	macro
	.set	reorder

	.end	f2
	.size	f2, .-f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(p) # high
	lw	$13,%lo(p)($14)
	lw	$15,0($13)
	lui	$14,%hi(i) # high
	andi	$15,$15,0x7f
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,%lo(i)($14)
	.set	macro
	.set	reorder

	.end	f3
	.size	f3, .-f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(p) # high
	lw	$13,%lo(p)($14)
	lw	$15,0($13)
	lui	$14,%hi(i) # high
	andi	$15,$15,0xfff
	sltu	$4,$4,$15
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$4,%lo(i)($14)
	.set	macro
	.set	reorder

	.end	f4
	.size	f4, .-f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(p) # high
	lw	$14,%lo(p)($15)
	ld	$15,0($14)
	dli	$14,0xf0000		# 983040
	dsrl	$15,$15,30
	ori	$14,$14,0xffff
	and	$15,$15,$14
	daddiu	$15,$15,-1
	lui	$14,%hi(i) # high
	sltu	$15,$4,$15
	dsll	$15,$15,32
	dsra	$15,$15,32
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,%lo(i)($14)
	.set	macro
	.set	reorder

	.end	f5
	.size	f5, .-f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(i) # high
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$0,%lo(i)($15)
	.set	macro
	.set	reorder

	.end	f6
	.size	f6, .-f6
	.sdata
	.align	3
$LC0:
	.dword	0xfffc00003fffffff
	.text
	.align	2
	.p2align 3,,7
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(p) # high
	dli	$14,0xfffffffffffff000		# -4096
	lw	$12,%lo(p)($15)
	lwu	$13,0($12)
	ld	$15,0($12)
	andi	$13,$13,0xfff
	and	$15,$15,$14
	or	$15,$15,$13
	lui	$14,%hi($LC0) # high
	ld	$13,%lo($LC0)($14)
	and	$15,$15,$13
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,0($12)
	.set	macro
	.set	reorder

	.end	f7
	.size	f7, .-f7
	.align	2
	.p2align 3,,7
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L10
	li	$14,3			# 0x3
	.set	macro
	.set	reorder

	lui	$15,%hi(p) # high
	lw	$13,%lo(p)($15)
	ld	$14,0($13)
	dsll	$14,$14,32
	dsra	$14,$14,32
	sll	$14,$14,11
	sra	$14,$14,23
$L10:
	lui	$15,%hi(h) # high
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$14,%lo(h)($15)
	.set	macro
	.set	reorder

	.end	f8
	.size	f8, .-f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(p) # high
	lw	$14,%lo(p)($15)
	ld	$2,0($14)
	dsll	$2,$2,32
	dsra	$2,$2,32
	sll	$2,$2,12
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,24
	.set	macro
	.set	reorder

	.end	f9
	.size	f9, .-f9
	.align	2
	.p2align 3,,7
	.globl	f10
	.ent	f10
f10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(p) # high
	lw	$14,%lo(p)($15)
	ld	$2,0($14)
	dsll	$2,$2,32
	dsra	$2,$2,32
	sll	$2,$2,12
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,24
	.set	macro
	.set	reorder

	.end	f10
	.size	f10, .-f10
	.align	2
	.p2align 3,,7
	.globl	f11
	.ent	f11
f11:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$14,%hi(p) # high
	lw	$13,%lo(p)($14)
	ld	$15,0($13)
	lui	$14,%hi(b) # high
	dsll	$15,$15,32
	dsra	$15,$15,32
	sll	$15,$15,11
	sra	$15,$15,23
	subu	$15,$0,$15
	.set	noreorder
	.set	nomacro
	j	$31
	sb	$15,%lo(b)($14)
	.set	macro
	.set	reorder

	.end	f11
	.size	f11, .-f11
