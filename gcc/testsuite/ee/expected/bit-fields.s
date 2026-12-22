	.file	1 "bit-fields.c"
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
	lw	$15,0($4)
	li	$14,-2			# 0xfffffffffffffffe
	andi	$13,$5,0x1
	and	$15,$15,$14
	andi	$5,$5,0x3ff
	or	$15,$15,$13
	li	$14,-2047			# 0xfffffffffffff801
	sll	$5,$5,1
	and	$15,$15,$14
	or	$15,$15,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,0($4)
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
	lw	$2,0($4)
	li	$13,983040			# 0xf0000
	lw	$14,4($4)
	ori	$13,$13,0xffff
	sll	$15,$2,18
	sll	$2,$2,21
	sra	$15,$15,29
	sra	$2,$2,22
	and	$14,$14,$13
	addu	$2,$2,$15
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$14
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
	lhu	$15,0($4)
	andi	$5,$5,0x1ff
	sll	$5,$5,4
	andi	$15,$15,0xe00f
	or	$15,$15,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$15,0($4)
	.set	macro
	.set	reorder

	.end	h
	.size	h, .-h
	.sdata
	.align	3
$LC0:
	.dword	0xf00000ffffffffff
	.text
	.align	2
	.p2align 3,,7
	.globl	j
	.ent	j
j:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$15,0($4)
	dli	$14,0xffffffffffffffff		# -1
	dsll	$14,$14,40
	dli	$13,0xffffffffff000000		# -16777216
	and	$15,$15,$14
	dsrl	$13,$13,24
	dli	$14,0xf0000		# 983040
	and	$13,$5,$13
	ori	$14,$14,0xffff
	or	$15,$15,$13
	and	$5,$5,$14
	lui	$14,%hi($LC0) # high
	dsll	$5,$5,40
	ld	$13,%lo($LC0)($14)
	and	$15,$15,$13
	or	$15,$15,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$15,0($4)
	.set	macro
	.set	reorder

	.end	j
	.size	j, .-j
	.align	2
	.p2align 3,,7
	.globl	k
	.ent	k
k:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$15,8($4)
	ld	$2,0($4)
	andi	$15,$15,0xff
	dsll	$14,$2,4
	sll	$15,$15,1
	dsll	$2,$2,24
	sll	$15,$15,24
	dsra	$14,$14,44
	dsra	$2,$2,24
	sra	$15,$15,24
	daddu	$2,$14,$2
	sra	$15,$15,1
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$15,$2
	.set	macro
	.set	reorder

	.end	k
	.size	k, .-k
	.align	2
	.p2align 3,,7
	.globl	l
	.ent	l
l:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	andi	$2,$2,0x3801
	xori	$2,$2,0x1001
	.set	noreorder
	.set	nomacro
	j	$31
	sltu	$2,$2,1
	.set	macro
	.set	reorder

	.end	l
	.size	l, .-l
