	.file	1 "unaligned-struct-hack.c"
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
	lbu	$14,0($4)
	andi	$15,$5,0x1
	andi	$5,$5,0x3ff
	andi	$14,$14,0xfe
	sll	$5,$5,1
	or	$14,$14,$15
	sb	$14,0($4)
	lhu	$15,0($4)
	andi	$15,$15,0xf801
	or	$15,$15,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$15,0($4)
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
	lbu	$15,1($4)
	li	$13,983040			# 0xf0000
	lhu	$2,0($4)
	ori	$13,$13,0xffff
	sll	$15,$15,2
	lw	$14,4($4)
	sll	$15,$15,24
	sll	$2,$2,21
	sra	$15,$15,24
	sra	$2,$2,22
	sra	$15,$15,5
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
	.align	2
	.p2align 3,,7
	.globl	j
	.ent	j
j:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$13,0($4)
	dli	$14,0xffffffffff000000		# -16777216
	dli	$15,0xffffffffffffffff		# -1
	dsrl	$14,$14,24
	dsll	$15,$15,40
	and	$14,$5,$14
	and	$13,$13,$15
	li	$12,983040			# 0xf0000
	or	$13,$13,$14
	ori	$12,$12,0xffff
	sd	$13,0($4)
	li	$14,-268435456			# 0xfffffffff0000000
	and	$5,$5,$12
	ori	$14,$14,0xff
	lw	$15,4($4)
	sll	$5,$5,8
	and	$15,$15,$14
	or	$15,$15,$5
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$15,4($4)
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
	lbu	$15,8($4)
	ld	$2,0($4)
	lw	$14,4($4)
	sll	$15,$15,1
	dsll	$2,$2,24
	sll	$15,$15,24
	sll	$14,$14,4
	sra	$15,$15,24
	sra	$14,$14,12
	dsra	$2,$2,24
	sra	$15,$15,1
	daddu	$2,$14,$2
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
	lhu	$2,0($4)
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
