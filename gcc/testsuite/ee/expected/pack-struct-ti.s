	.file	1 "pack-struct-ti.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	a1
	.file	2 "pack-struct-ti.c"
	.ent	a1
a1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,0($5)
	move	$6,$4
	por $2,$0,$3
	usd	$3,0($6)
	move	$2,$3
	usd	$2,8($6)
	uld	$2,48($5)
	#nop
	por $8,$0,$2
	usd	$2,16($6)
	move	$8,$9
	usd	$8,24($6)
	j	$31
	.end	a1
	.p2align 3
	.globl	a2
	.ent	a2
a2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,20($5)
	move	$9,$4
	por $2,$0,$3
	usd	$3,0($9)
	move	$2,$3
	usd	$2,8($9)
	uld	$6,0($5)
	#nop
	por $8,$0,$6
	usd	$6,20($9)
	move	$8,$9
	usd	$8,28($9)
	ldl	$3,7($5)
	ldr	$3,0($5)
	ldl	$4,15($5)
	ldr	$4,8($5)
	ldl	$6,23($5)
	ldr	$6,16($5)
	ldl	$2,31($5)
	ldr	$2,24($5)
	sdl	$3,7($9)
	sdr	$3,0($9)
	sdl	$4,15($9)
	sdr	$4,8($9)
	sdl	$6,23($9)
	sdr	$6,16($9)
	sdl	$2,31($9)
	sdr	$2,24($9)
	lwl	$3,35($5)
	lwr	$3,32($5)
	swl	$3,35($9)
	.set	noreorder
	.set	nomacro
	j	$31
	swr	$3,32($9)
	.set	macro
	.set	reorder

	.end	a2
	.p2align 3
	.globl	a3
	.ent	a3
a3:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sd	$16,0($sp)
	sd	$31,32($sp)
	move	$16,$4
	addu	$17,$16,16
	uld	$2,0($16)
	move	$5,$17
	.set	noreorder
	.set	nomacro
	jal	h
	por $4,$0,$2
	.set	macro
	.set	reorder

	uld	$2,32($16)
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	h
	por $4,$0,$2
	.set	macro
	.set	reorder

	uld	$4,0($16)
	lui	$6,%hi(gu) # high
	addiu	$6,$6,%lo(gu) # low
	lui	$7,%hi(ga) # high
	por $2,$0,$4
	addiu	$7,$7,%lo(ga) # low
	move	$5,$17
	ld	$31,32($sp)
	sq $2,0($6)
	por $3,$0,$2
	usd	$3,0($16)
	move	$2,$3
	usd	$2,8($16)
	uld	$2,0($16)
	ld	$16,0($sp)
	por $8,$0,$2
	sq $8,48($7)
	uld	$2,0($17)
	ld	$17,16($sp)
	por $4,$0,$2
	.set	noreorder
	.set	nomacro
	j	h
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a3
	.p2align 3
	.globl	a4
	.ent	a4
a4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,4
	addu	$5,$5,$4
	uld	$3,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$3
	.set	macro
	.set	reorder

	.end	a4
	.p2align 3
	.globl	a5
	.ent	a5
a5:
	.frame	$sp,48,$31		# vars= 0, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	sq $16,0($sp)
	move	$17,$4
	sd	$31,32($sp)
	move	$5,$17
	uld	$2,0($17)
	#nop
	por $16,$0,$2
	.set	noreorder
	.set	nomacro
	jal	h
	por $4,$0,$16
	.set	macro
	.set	reorder

	por $2,$0,$16
	dli	$3,0x5		# 5
	usd	$2,16($17)
	move	$16,$17
	usd	$16,24($17)
	move	$2,$0
	usd	$2,32($17)
	usd	$2,40($17)
	usd	$3,48($17)
	usd	$2,56($17)
	ld	$31,32($sp)
	ld	$17,16($sp)
	lq $16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	a5
	.p2align 3
	.globl	a6
	.ent	a6
a6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$2,0($5)
	uld	$3,8($5)
	usd	$2,0($4)
	usd	$3,8($4)
	uld	$2,16($6)
	uld	$3,24($6)
	usd	$2,0($6)
	usd	$3,8($6)
	j	$31
	.end	a6
	.p2align 3
	.globl	a7
	.ent	a7
a7:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $16,0($sp)
	sd	$31,16($sp)
	move	$16,$4
	uld	$2,0($5)
	li.d	$5,1.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$4,$2
	.set	macro
	.set	reorder

	usd	$2,0($16)
	ld	$31,16($sp)
	lq $16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	a7
	.p2align 3
	.globl	a8
	.ent	a8
a8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$2,16($4)
	#nop
	usd	$2,8($4)
	uld	$2,0($4)
	j	$31
	.end	a8
	.p2align 3
	.globl	a9
	.ent	a9
a9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(ga+16) # high
	li	$4,268435456			# 0x10000000
	addiu	$2,$2,%lo(ga+16) # low
	ori	$4,$4,0x7010
	uld	$5,0($2)
	#nop
	por $3,$0,$5
	uld	$6,8($2)
	usd	$5,0($4)
	move	$3,$4
	usd	$3,8($4)
	j	$31
	.end	a9
