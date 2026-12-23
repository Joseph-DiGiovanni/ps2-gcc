	.file	1 "vector-modes.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	v0_id
	.text
	.ent	v0_id
v0_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	j	$31
	.end	v0_id
	.align	2
	.p2align 3,,7
	.globl	v0_2
	.text
	.ent	v0_2
v0_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$5
	j	$31
	.end	v0_2
	.align	2
	.p2align 3,,7
	.globl	v0_ld
	.text
	.ent	v0_ld
v0_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,16($4)
	j	$31
	.end	v0_ld
	.align	2
	.p2align 3,,7
	.globl	v0_st
	.text
	.ent	v0_st
v0_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sq $5,16($4)
	j	$31
	.end	v0_st
	.align	2
	.p2align 3,,7
	.globl	v0_cp
	.text
	.ent	v0_cp
v0_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,32($5)
	sq $2,16($4)
	j	$31
	.end	v0_cp
	.align	2
	.p2align 3,,7
	.globl	v0_lg
	.text
	.ent	v0_lg
v0_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v0_g) # high
	addiu	$3,$3,%lo(v0_g) # low
	lq $2,0($3)
	j	$31
	.end	v0_lg
	.align	2
	.p2align 3,,7
	.globl	v0_sg
	.text
	.ent	v0_sg
v0_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(v0_g) # high
	addiu	$2,$2,%lo(v0_g) # low
	sq $4,0($2)
	j	$31
	.end	v0_sg
	.align	2
	.p2align 3,,7
	.globl	v0_call
	.text
	.ent	v0_call
v0_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	por $5,$0,$11
	move	$11,$7
	lq $7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v0_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v0_call
	.align	2
	.p2align 3,,7
	.globl	v0_keep
	.text
	.ent	v0_keep
v0_keep:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	addu	$16,$5,-1
	sq $17,0($sp)
	por $17,$0,$4
	sd	$18,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L15
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L13:
	.set	noreorder
	.set	nomacro
	jal	v0_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$18,$L13
$L15:
	por $2,$0,$17
	ld	$16,16($sp)
	lq $17,0($sp)
	ld	$18,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v0_keep
	.align	2
	.p2align 3,,7
	.globl	v0_va
	.text
	.ent	v0_va
v0_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v0_va
	.align	2
	.p2align 3,,7
	.globl	v0_asm
	.text
	.ent	v0_asm
v0_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v0_asm
	.globl	v0_sz
	.sdata
	.align	2
	.type	 v0_sz,@object
	.size	 v0_sz,4
v0_sz:
	.word	24
	.globl	v0_al
	.align	2
	.type	 v0_al,@object
	.size	 v0_al,4
v0_al:
	.word	1
	.text
	.align	2
	.p2align 3,,7
	.globl	v0_cs
	.text
	.ent	v0_cs
v0_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,24			# 0x18
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v0_cs
	.align	2
	.p2align 3,,7
	.globl	v0_f
	.text
	.ent	v0_f
v0_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L20
	sll	$2,$5,1
	.set	macro
	.set	reorder

	addu	$2,$2,$5
	sll	$2,$2,3
	addu	$2,$2,$4
	lq $2,4($2)
	j	$31
	.p2align 3,,7
$L20:
	lq $2,4($4)
	j	$31
	.end	v0_f
	.align	2
	.p2align 3,,7
	.globl	v1_id
	.text
	.ent	v1_id
v1_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	j	$31
	.end	v1_id
	.align	2
	.p2align 3,,7
	.globl	v1_2
	.text
	.ent	v1_2
v1_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$5
	j	$31
	.end	v1_2
	.align	2
	.p2align 3,,7
	.globl	v1_ld
	.text
	.ent	v1_ld
v1_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,16($4)
	j	$31
	.end	v1_ld
	.align	2
	.p2align 3,,7
	.globl	v1_st
	.text
	.ent	v1_st
v1_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sq $5,16($4)
	j	$31
	.end	v1_st
	.align	2
	.p2align 3,,7
	.globl	v1_cp
	.text
	.ent	v1_cp
v1_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,32($5)
	sq $2,16($4)
	j	$31
	.end	v1_cp
	.align	2
	.p2align 3,,7
	.globl	v1_lg
	.text
	.ent	v1_lg
v1_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v1_g) # high
	addiu	$3,$3,%lo(v1_g) # low
	lq $2,0($3)
	j	$31
	.end	v1_lg
	.align	2
	.p2align 3,,7
	.globl	v1_sg
	.text
	.ent	v1_sg
v1_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(v1_g) # high
	addiu	$2,$2,%lo(v1_g) # low
	sq $4,0($2)
	j	$31
	.end	v1_sg
	.align	2
	.p2align 3,,7
	.globl	v1_call
	.text
	.ent	v1_call
v1_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	por $5,$0,$11
	move	$11,$7
	lq $7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v1_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v1_call
	.align	2
	.p2align 3,,7
	.globl	v1_keep
	.text
	.ent	v1_keep
v1_keep:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	addu	$16,$5,-1
	sq $17,0($sp)
	por $17,$0,$4
	sd	$18,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L35
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L33:
	.set	noreorder
	.set	nomacro
	jal	v1_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$18,$L33
$L35:
	por $2,$0,$17
	ld	$16,16($sp)
	lq $17,0($sp)
	ld	$18,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v1_keep
	.align	2
	.p2align 3,,7
	.globl	v1_va
	.text
	.ent	v1_va
v1_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v1_va
	.align	2
	.p2align 3,,7
	.globl	v1_asm
	.text
	.ent	v1_asm
v1_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v1_asm
	.globl	v1_sz
	.sdata
	.align	2
	.type	 v1_sz,@object
	.size	 v1_sz,4
v1_sz:
	.word	24
	.globl	v1_al
	.align	2
	.type	 v1_al,@object
	.size	 v1_al,4
v1_al:
	.word	2
	.text
	.align	2
	.p2align 3,,7
	.globl	v1_cs
	.text
	.ent	v1_cs
v1_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,24			# 0x18
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v1_cs
	.align	2
	.p2align 3,,7
	.globl	v1_f
	.text
	.ent	v1_f
v1_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L40
	sll	$2,$5,1
	.set	macro
	.set	reorder

	addu	$2,$2,$5
	sll	$2,$2,3
	addu	$2,$2,$4
	lq $2,4($2)
	j	$31
	.p2align 3,,7
$L40:
	lq $2,4($4)
	j	$31
	.end	v1_f
	.align	2
	.p2align 3,,7
	.globl	v2_id
	.text
	.ent	v2_id
v2_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	j	$31
	.end	v2_id
	.align	2
	.p2align 3,,7
	.globl	v2_2
	.text
	.ent	v2_2
v2_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$5
	j	$31
	.end	v2_2
	.align	2
	.p2align 3,,7
	.globl	v2_ld
	.text
	.ent	v2_ld
v2_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,16($4)
	j	$31
	.end	v2_ld
	.align	2
	.p2align 3,,7
	.globl	v2_st
	.text
	.ent	v2_st
v2_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sq $5,16($4)
	j	$31
	.end	v2_st
	.align	2
	.p2align 3,,7
	.globl	v2_cp
	.text
	.ent	v2_cp
v2_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,32($5)
	sq $2,16($4)
	j	$31
	.end	v2_cp
	.align	2
	.p2align 3,,7
	.globl	v2_lg
	.text
	.ent	v2_lg
v2_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v2_g) # high
	addiu	$3,$3,%lo(v2_g) # low
	lq $2,0($3)
	j	$31
	.end	v2_lg
	.align	2
	.p2align 3,,7
	.globl	v2_sg
	.text
	.ent	v2_sg
v2_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(v2_g) # high
	addiu	$2,$2,%lo(v2_g) # low
	sq $4,0($2)
	j	$31
	.end	v2_sg
	.align	2
	.p2align 3,,7
	.globl	v2_call
	.text
	.ent	v2_call
v2_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	por $5,$0,$11
	move	$11,$7
	lq $7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v2_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v2_call
	.align	2
	.p2align 3,,7
	.globl	v2_keep
	.text
	.ent	v2_keep
v2_keep:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	addu	$16,$5,-1
	sq $17,0($sp)
	por $17,$0,$4
	sd	$18,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L55
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L53:
	.set	noreorder
	.set	nomacro
	jal	v2_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$18,$L53
$L55:
	por $2,$0,$17
	ld	$16,16($sp)
	lq $17,0($sp)
	ld	$18,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v2_keep
	.align	2
	.p2align 3,,7
	.globl	v2_va
	.text
	.ent	v2_va
v2_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v2_va
	.align	2
	.p2align 3,,7
	.globl	v2_asm
	.text
	.ent	v2_asm
v2_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v2_asm
	.globl	v2_sz
	.sdata
	.align	2
	.type	 v2_sz,@object
	.size	 v2_sz,4
v2_sz:
	.word	24
	.globl	v2_al
	.align	2
	.type	 v2_al,@object
	.size	 v2_al,4
v2_al:
	.word	4
	.text
	.align	2
	.p2align 3,,7
	.globl	v2_cs
	.text
	.ent	v2_cs
v2_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,24			# 0x18
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v2_cs
	.align	2
	.p2align 3,,7
	.globl	v2_f
	.text
	.ent	v2_f
v2_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L60
	sll	$2,$5,1
	.set	macro
	.set	reorder

	addu	$2,$2,$5
	sll	$2,$2,3
	addu	$2,$2,$4
	lq $2,4($2)
	j	$31
	.p2align 3,,7
$L60:
	lq $2,4($4)
	j	$31
	.end	v2_f
	.align	2
	.p2align 3,,7
	.globl	v3_id
	.text
	.ent	v3_id
v3_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	j	$31
	.end	v3_id
	.align	2
	.p2align 3,,7
	.globl	v3_2
	.text
	.ent	v3_2
v3_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$5
	j	$31
	.end	v3_2
	.align	2
	.p2align 3,,7
	.globl	v3_ld
	.text
	.ent	v3_ld
v3_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,16($4)
	j	$31
	.end	v3_ld
	.align	2
	.p2align 3,,7
	.globl	v3_st
	.text
	.ent	v3_st
v3_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sq $5,16($4)
	j	$31
	.end	v3_st
	.align	2
	.p2align 3,,7
	.globl	v3_cp
	.text
	.ent	v3_cp
v3_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,32($5)
	sq $2,16($4)
	j	$31
	.end	v3_cp
	.align	2
	.p2align 3,,7
	.globl	v3_lg
	.text
	.ent	v3_lg
v3_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v3_g) # high
	addiu	$3,$3,%lo(v3_g) # low
	lq $2,0($3)
	j	$31
	.end	v3_lg
	.align	2
	.p2align 3,,7
	.globl	v3_sg
	.text
	.ent	v3_sg
v3_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(v3_g) # high
	addiu	$2,$2,%lo(v3_g) # low
	sq $4,0($2)
	j	$31
	.end	v3_sg
	.align	2
	.p2align 3,,7
	.globl	v3_call
	.text
	.ent	v3_call
v3_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	por $5,$0,$11
	move	$11,$7
	lq $7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v3_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v3_call
	.align	2
	.p2align 3,,7
	.globl	v3_keep
	.text
	.ent	v3_keep
v3_keep:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	addu	$16,$5,-1
	sq $17,0($sp)
	por $17,$0,$4
	sd	$18,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L75
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L73:
	.set	noreorder
	.set	nomacro
	jal	v3_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$18,$L73
$L75:
	por $2,$0,$17
	ld	$16,16($sp)
	lq $17,0($sp)
	ld	$18,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v3_keep
	.align	2
	.p2align 3,,7
	.globl	v3_va
	.text
	.ent	v3_va
v3_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v3_va
	.align	2
	.p2align 3,,7
	.globl	v3_asm
	.text
	.ent	v3_asm
v3_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v3_asm
	.globl	v3_sz
	.sdata
	.align	2
	.type	 v3_sz,@object
	.size	 v3_sz,4
v3_sz:
	.word	32
	.globl	v3_al
	.align	2
	.type	 v3_al,@object
	.size	 v3_al,4
v3_al:
	.word	8
	.text
	.align	2
	.p2align 3,,7
	.globl	v3_cs
	.text
	.ent	v3_cs
v3_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,32			# 0x20
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v3_cs
	.align	2
	.p2align 3,,7
	.globl	v3_f
	.text
	.ent	v3_f
v3_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L80
	sll	$2,$5,5
	.set	macro
	.set	reorder

	addu	$2,$2,$4
	lq $2,8($2)
	j	$31
	.p2align 3,,7
$L80:
	lq $2,8($4)
	j	$31
	.end	v3_f
	.align	2
	.p2align 3,,7
	.globl	v4_id
	.text
	.ent	v4_id
v4_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	j	$31
	.end	v4_id
	.align	2
	.p2align 3,,7
	.globl	v4_2
	.text
	.ent	v4_2
v4_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$5
	j	$31
	.end	v4_2
	.align	2
	.p2align 3,,7
	.globl	v4_ld
	.text
	.ent	v4_ld
v4_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,8($4)
	j	$31
	.end	v4_ld
	.align	2
	.p2align 3,,7
	.globl	v4_st
	.text
	.ent	v4_st
v4_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sd	$5,8($4)
	j	$31
	.end	v4_st
	.align	2
	.p2align 3,,7
	.globl	v4_cp
	.text
	.ent	v4_cp
v4_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ld	$2,16($5)
	#nop
	sd	$2,8($4)
	j	$31
	.end	v4_cp
	.align	2
	.p2align 3,,7
	.globl	v4_lg
	.text
	.ent	v4_lg
v4_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	la	$3,v4_g
	ld	$2,0($3)
	j	$31
	.end	v4_lg
	.align	2
	.p2align 3,,7
	.globl	v4_sg
	.text
	.ent	v4_sg
v4_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	la	$2,v4_g
	sd	$4,0($2)
	j	$31
	.end	v4_sg
	.align	2
	.p2align 3,,7
	.globl	v4_call
	.text
	.ent	v4_call
v4_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	move	$5,$11
	move	$11,$7
	ld	$7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v4_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v4_call
	.align	2
	.p2align 3,,7
	.globl	v4_keep
	.text
	.ent	v4_keep
v4_keep:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	addu	$16,$5,-1
	sd	$18,16($sp)
	move	$18,$4
	sd	$17,8($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L95
	sd	$31,24($sp)
	.set	macro
	.set	reorder

	li	$17,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L93:
	.set	noreorder
	.set	nomacro
	jal	v4_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$17,$L93
$L95:
	move	$2,$18
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v4_keep
	.align	2
	.p2align 3,,7
	.globl	v4_va
	.text
	.ent	v4_va
v4_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v4_va
	.align	2
	.p2align 3,,7
	.globl	v4_asm
	.text
	.ent	v4_asm
v4_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v4_asm
	.globl	v4_sz
	.sdata
	.align	2
	.type	 v4_sz,@object
	.size	 v4_sz,4
v4_sz:
	.word	16
	.globl	v4_al
	.align	2
	.type	 v4_al,@object
	.size	 v4_al,4
v4_al:
	.word	4
	.text
	.align	2
	.p2align 3,,7
	.globl	v4_cs
	.text
	.ent	v4_cs
v4_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,16			# 0x10
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v4_cs
	.align	2
	.p2align 3,,7
	.globl	v4_f
	.text
	.ent	v4_f
v4_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L100
	sll	$2,$5,4
	.set	macro
	.set	reorder

	addu	$2,$2,$4
	ld	$2,4($2)
	j	$31
	.p2align 3,,7
$L100:
	ld	$2,4($4)
	j	$31
	.end	v4_f
	.align	2
	.p2align 3,,7
	.globl	v5_id
	.text
	.ent	v5_id
v5_id:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$4
	.set	macro
	.set	reorder

	.end	v5_id
	.align	2
	.p2align 3,,7
	.globl	v5_2
	.text
	.ent	v5_2
v5_2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$5
	.set	macro
	.set	reorder

	.end	v5_2
	.align	2
	.p2align 3,,7
	.globl	v5_ld
	.text
	.ent	v5_ld
v5_ld:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,16($4)
	.set	macro
	.set	reorder

	.end	v5_ld
	.align	2
	.p2align 3,,7
	.globl	v5_st
	.text
	.ent	v5_st
v5_st:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	sq $5,16($4)
	.set	macro
	.set	reorder

	.end	v5_st
	.align	2
	.p2align 3,,7
	.globl	v5_cp
	.text
	.ent	v5_cp
v5_cp:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lq $2,32($5)
	.set	noreorder
	.set	nomacro
	j	$31
	sq $2,16($4)
	.set	macro
	.set	reorder

	.end	v5_cp
	.align	2
	.p2align 3,,7
	.globl	v5_lg
	.text
	.ent	v5_lg
v5_lg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v5_g) # high
	addiu	$3,$3,%lo(v5_g) # low
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,0($3)
	.set	macro
	.set	reorder

	.end	v5_lg
	.align	2
	.p2align 3,,7
	.globl	v5_sg
	.text
	.ent	v5_sg
v5_sg:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(v5_g) # high
	addiu	$2,$2,%lo(v5_g) # low
	.set	noreorder
	.set	nomacro
	j	$31
	sq $4,0($2)
	.set	macro
	.set	reorder

	.end	v5_sg
	.align	2
	.p2align 3,,7
	.globl	v5_call
	.text
	.ent	v5_call
v5_call:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	move	$9,$5
	sd	$16,0($sp)
	move	$16,$4
	por $5,$0,$11
	move	$11,$7
	lq $7,16($sp)
	move	$10,$6
	move	$8,$16
	li	$4,1			# 0x1
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	v5_u
	li	$6,2			# 0x2
	.set	macro
	.set	reorder

	move	$2,$16
	ld	$31,8($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v5_call
	.align	2
	.p2align 3,,7
	.globl	v5_keep
	.text
	.ent	v5_keep
v5_keep:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$16,16($sp)
	addu	$16,$5,-1
	sq $17,0($sp)
	por $17,$0,$4
	sd	$18,24($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L115
	sd	$31,32($sp)
	.set	macro
	.set	reorder

	li	$18,-1			# 0xffffffffffffffff
	.p2align 3,,7
$L113:
	.set	noreorder
	.set	nomacro
	jal	v5_u
	addu	$16,$16,-1
	.set	macro
	.set	reorder

	bne	$16,$18,$L113
$L115:
	por $2,$0,$17
	ld	$16,16($sp)
	lq $17,0($sp)
	ld	$18,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v5_keep
	.align	2
	.p2align 3,,7
	.globl	v5_va
	.text
	.ent	v5_va
v5_va:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lw	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v5_va
	.align	2
	.p2align 3,,7
	.globl	v5_asm
	.text
	.ent	v5_asm
v5_asm:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
 #APP
	paddw $2,$4,$5
 #NO_APP
	j	$31
	.end	v5_asm
	.globl	v5_sz
	.sdata
	.align	2
	.type	 v5_sz,@object
	.size	 v5_sz,4
v5_sz:
	.word	48
	.globl	v5_al
	.align	2
	.type	 v5_al,@object
	.size	 v5_al,4
v5_al:
	.word	16
	.text
	.align	2
	.p2align 3,,7
	.globl	v5_cs
	.text
	.ent	v5_cs
v5_cs:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	li	$6,48			# 0x30
	sd	$16,0($sp)
	sd	$31,8($sp)
	.set	noreorder
	.set	nomacro
	jal	memcpy
	move	$16,$4
	.set	macro
	.set	reorder

	ld	$31,8($sp)
	move	$2,$16
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v5_cs
	.align	2
	.p2align 3,,7
	.globl	v5_f
	.text
	.ent	v5_f
v5_f:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L120
	sll	$2,$5,1
	.set	macro
	.set	reorder

	addu	$2,$2,$5
	sll	$2,$2,4
	addu	$2,$2,$4
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,16($2)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L120:
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,16($4)
	.set	macro
	.set	reorder

	.end	v5_f
	.align	2
	.p2align 3,,7
	.globl	v0_z1
	.text
	.ent	v0_z1
v0_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lq $2,v0_a($4)
	j	$31
	.end	v0_z1
	.align	2
	.p2align 3,,7
	.globl	v0_z2
	.text
	.ent	v0_z2
v0_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v0_b) # high
	addiu	$3,$3,%lo(v0_b) # low
	lq $2,48($3)
	j	$31
	.end	v0_z2
	.align	2
	.p2align 3,,7
	.globl	v0_z3
	.text
	.ent	v0_z3
v0_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lui	$2,%hi(v0_b) # high
	lq $3,v0_a($4)
	addiu	$2,$2,%lo(v0_b) # low
	addu	$4,$4,$2
	sq $3,48($2)
	sq $5,0($4)
	j	$31
	.end	v0_z3
	.align	2
	.p2align 3,,7
	.globl	v0_z4
	.text
	.ent	v0_z4
v0_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L133
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v0_b) # high
	addiu	$9,$2,%lo(v0_b) # low
	sll	$3,$6,4
	.p2align 3,,7
$L132:
	addu	$6,$6,1
	addu	$4,$3,$9
	addu	$3,$3,$8
	lq $2,0($4)
	slt	$5,$6,$7
	sq $2,0($3)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L132
	sll	$3,$6,4
	.set	macro
	.set	reorder

$L133:
	j	$31
	.end	v0_z4
	.align	2
	.p2align 3,,7
	.globl	v0_z5
	.text
	.ent	v0_z5
v0_z5:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	lq $16,64($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	lq $17,48($sp)
	jal	fptodp
	move	$4,$2
	por $5,$0,$16
	jal	v0_u
	por $2,$0,$17
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v0_z5
	.align	2
	.p2align 3,,7
	.globl	v0_z6
	.text
	.ent	v0_z6
v0_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v0_u
	move	$4,$sp
	.set	macro
	.set	reorder

	lq $2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v0_z6
	.align	2
	.p2align 3,,7
	.globl	v0_z7
	.text
	.ent	v0_z7
v0_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lq $2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v0_z7
	.align	2
	.p2align 3,,7
	.globl	v0_z8
	.text
	.ent	v0_z8
v0_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	bne	$6,$0,$L140
	por $2,$0,$5
$L140:
	j	$31
	.end	v0_z8
	.align	2
	.p2align 3,,7
	.globl	v0_z9
	.text
	.ent	v0_z9
v0_z9:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	move	$17,$4
	sd	$18,24($sp)
	move	$18,$5
	sq $16,0($sp)
	sd	$31,32($sp)
	lq $16,0($17)
	lq $2,16($17)
	por $4,$0,$16
	sq $16,16($17)
	sq $2,0($17)
	beq	$18,$0,$L142
	jal	v0_u
$L142:
	lq $5,32($17)
	por $4,$0,$16
	move	$6,$18
	ld	$18,24($sp)
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v0_z8
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v0_z9
	.align	2
	.p2align 3,,7
	.globl	v0_y1
	.text
	.ent	v0_y1
v0_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v0_y1
	.align	2
	.p2align 3,,7
	.globl	v0_y2
	.text
	.ent	v0_y2
v0_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v0_y2
	.align	2
	.p2align 3,,7
	.globl	v0_y3
	.text
	.ent	v0_y3
v0_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	sd	$5,8($sp)
	lq $2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v0_y3
	.align	2
	.p2align 3,,7
	.globl	v0_y4
	.text
	.ent	v0_y4
v0_y4:
	.frame	$sp,336,$31		# vars= 320, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	sd	$16,320($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,328($sp)
	.set	noreorder
	.set	nomacro
	jal	v0_u
	sll	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,320($sp)
	lq $2,0($3)
	ld	$31,328($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	v0_y4
	.align	2
	.p2align 3,,7
	.globl	v0_y5
	.text
	.ent	v0_y5
v0_y5:
	.frame	$sp,80,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sq $18,32($sp)
	por $18,$0,$5
	sq $19,48($sp)
	por $19,$0,$4
	sq $16,0($sp)
	por $16,$0,$6
	sq $17,16($sp)
	por $17,$0,$7
	sd	$31,64($sp)
	jal	v0_u
	por $4,$0,$19
	por $5,$0,$18
	jal	v0_u
	por $4,$0,$16
	por $5,$0,$17
	jal	v0_u
	por $4,$0,$18
	por $5,$0,$17
	jal	v0_u
	por $2,$0,$19
	lq $16,0($sp)
	lq $17,16($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	v0_y5
	.align	2
	.p2align 3,,7
	.globl	v1_z1
	.text
	.ent	v1_z1
v1_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lq $2,v1_a($4)
	j	$31
	.end	v1_z1
	.align	2
	.p2align 3,,7
	.globl	v1_z2
	.text
	.ent	v1_z2
v1_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v1_b) # high
	addiu	$3,$3,%lo(v1_b) # low
	lq $2,48($3)
	j	$31
	.end	v1_z2
	.align	2
	.p2align 3,,7
	.globl	v1_z3
	.text
	.ent	v1_z3
v1_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lui	$2,%hi(v1_b) # high
	lq $3,v1_a($4)
	addiu	$2,$2,%lo(v1_b) # low
	addu	$4,$4,$2
	sq $3,48($2)
	sq $5,0($4)
	j	$31
	.end	v1_z3
	.align	2
	.p2align 3,,7
	.globl	v1_z4
	.text
	.ent	v1_z4
v1_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L159
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v1_b) # high
	addiu	$9,$2,%lo(v1_b) # low
	sll	$3,$6,4
	.p2align 3,,7
$L158:
	addu	$6,$6,1
	addu	$4,$3,$9
	addu	$3,$3,$8
	lq $2,0($4)
	slt	$5,$6,$7
	sq $2,0($3)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L158
	sll	$3,$6,4
	.set	macro
	.set	reorder

$L159:
	j	$31
	.end	v1_z4
	.align	2
	.p2align 3,,7
	.globl	v1_z5
	.text
	.ent	v1_z5
v1_z5:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	lq $16,64($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	lq $17,48($sp)
	jal	fptodp
	move	$4,$2
	por $5,$0,$16
	jal	v1_u
	por $2,$0,$17
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v1_z5
	.align	2
	.p2align 3,,7
	.globl	v1_z6
	.text
	.ent	v1_z6
v1_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v1_u
	move	$4,$sp
	.set	macro
	.set	reorder

	lq $2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v1_z6
	.align	2
	.p2align 3,,7
	.globl	v1_z7
	.text
	.ent	v1_z7
v1_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lq $2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v1_z7
	.align	2
	.p2align 3,,7
	.globl	v1_z8
	.text
	.ent	v1_z8
v1_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	bne	$6,$0,$L166
	por $2,$0,$5
$L166:
	j	$31
	.end	v1_z8
	.align	2
	.p2align 3,,7
	.globl	v1_z9
	.text
	.ent	v1_z9
v1_z9:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	move	$17,$4
	sd	$18,24($sp)
	move	$18,$5
	sq $16,0($sp)
	sd	$31,32($sp)
	lq $16,0($17)
	lq $2,16($17)
	por $4,$0,$16
	sq $16,16($17)
	sq $2,0($17)
	beq	$18,$0,$L168
	jal	v1_u
$L168:
	lq $5,32($17)
	por $4,$0,$16
	move	$6,$18
	ld	$18,24($sp)
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v1_z8
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v1_z9
	.align	2
	.p2align 3,,7
	.globl	v1_y1
	.text
	.ent	v1_y1
v1_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v1_y1
	.align	2
	.p2align 3,,7
	.globl	v1_y2
	.text
	.ent	v1_y2
v1_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v1_y2
	.align	2
	.p2align 3,,7
	.globl	v1_y3
	.text
	.ent	v1_y3
v1_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	sd	$5,8($sp)
	lq $2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v1_y3
	.align	2
	.p2align 3,,7
	.globl	v1_y4
	.text
	.ent	v1_y4
v1_y4:
	.frame	$sp,336,$31		# vars= 320, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	sd	$16,320($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,328($sp)
	.set	noreorder
	.set	nomacro
	jal	v1_u
	sll	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,320($sp)
	lq $2,0($3)
	ld	$31,328($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	v1_y4
	.align	2
	.p2align 3,,7
	.globl	v1_y5
	.text
	.ent	v1_y5
v1_y5:
	.frame	$sp,80,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sq $18,32($sp)
	por $18,$0,$5
	sq $19,48($sp)
	por $19,$0,$4
	sq $16,0($sp)
	por $16,$0,$6
	sq $17,16($sp)
	por $17,$0,$7
	sd	$31,64($sp)
	jal	v1_u
	por $4,$0,$19
	por $5,$0,$18
	jal	v1_u
	por $4,$0,$16
	por $5,$0,$17
	jal	v1_u
	por $4,$0,$18
	por $5,$0,$17
	jal	v1_u
	por $2,$0,$19
	lq $16,0($sp)
	lq $17,16($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	v1_y5
	.align	2
	.p2align 3,,7
	.globl	v2_z1
	.text
	.ent	v2_z1
v2_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lq $2,v2_a($4)
	j	$31
	.end	v2_z1
	.align	2
	.p2align 3,,7
	.globl	v2_z2
	.text
	.ent	v2_z2
v2_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v2_b) # high
	addiu	$3,$3,%lo(v2_b) # low
	lq $2,48($3)
	j	$31
	.end	v2_z2
	.align	2
	.p2align 3,,7
	.globl	v2_z3
	.text
	.ent	v2_z3
v2_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lui	$2,%hi(v2_b) # high
	lq $3,v2_a($4)
	addiu	$2,$2,%lo(v2_b) # low
	addu	$4,$4,$2
	sq $3,48($2)
	sq $5,0($4)
	j	$31
	.end	v2_z3
	.align	2
	.p2align 3,,7
	.globl	v2_z4
	.text
	.ent	v2_z4
v2_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L185
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v2_b) # high
	addiu	$9,$2,%lo(v2_b) # low
	sll	$3,$6,4
	.p2align 3,,7
$L184:
	addu	$6,$6,1
	addu	$4,$3,$9
	addu	$3,$3,$8
	lq $2,0($4)
	slt	$5,$6,$7
	sq $2,0($3)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L184
	sll	$3,$6,4
	.set	macro
	.set	reorder

$L185:
	j	$31
	.end	v2_z4
	.align	2
	.p2align 3,,7
	.globl	v2_z5
	.text
	.ent	v2_z5
v2_z5:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	lq $16,64($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	lq $17,48($sp)
	jal	fptodp
	move	$4,$2
	por $5,$0,$16
	jal	v2_u
	por $2,$0,$17
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v2_z5
	.align	2
	.p2align 3,,7
	.globl	v2_z6
	.text
	.ent	v2_z6
v2_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v2_u
	move	$4,$sp
	.set	macro
	.set	reorder

	lq $2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v2_z6
	.align	2
	.p2align 3,,7
	.globl	v2_z7
	.text
	.ent	v2_z7
v2_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lq $2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v2_z7
	.align	2
	.p2align 3,,7
	.globl	v2_z8
	.text
	.ent	v2_z8
v2_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	bne	$6,$0,$L192
	por $2,$0,$5
$L192:
	j	$31
	.end	v2_z8
	.align	2
	.p2align 3,,7
	.globl	v2_z9
	.text
	.ent	v2_z9
v2_z9:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	move	$17,$4
	sd	$18,24($sp)
	move	$18,$5
	sq $16,0($sp)
	sd	$31,32($sp)
	lq $16,0($17)
	lq $2,16($17)
	por $4,$0,$16
	sq $16,16($17)
	sq $2,0($17)
	beq	$18,$0,$L194
	jal	v2_u
$L194:
	lq $5,32($17)
	por $4,$0,$16
	move	$6,$18
	ld	$18,24($sp)
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v2_z8
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v2_z9
	.align	2
	.p2align 3,,7
	.globl	v2_y1
	.text
	.ent	v2_y1
v2_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v2_y1
	.align	2
	.p2align 3,,7
	.globl	v2_y2
	.text
	.ent	v2_y2
v2_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v2_y2
	.align	2
	.p2align 3,,7
	.globl	v2_y3
	.text
	.ent	v2_y3
v2_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	sd	$5,8($sp)
	lq $2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v2_y3
	.align	2
	.p2align 3,,7
	.globl	v2_y4
	.text
	.ent	v2_y4
v2_y4:
	.frame	$sp,336,$31		# vars= 320, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	sd	$16,320($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,328($sp)
	.set	noreorder
	.set	nomacro
	jal	v2_u
	sll	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,320($sp)
	lq $2,0($3)
	ld	$31,328($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	v2_y4
	.align	2
	.p2align 3,,7
	.globl	v2_y5
	.text
	.ent	v2_y5
v2_y5:
	.frame	$sp,80,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sq $18,32($sp)
	por $18,$0,$5
	sq $19,48($sp)
	por $19,$0,$4
	sq $16,0($sp)
	por $16,$0,$6
	sq $17,16($sp)
	por $17,$0,$7
	sd	$31,64($sp)
	jal	v2_u
	por $4,$0,$19
	por $5,$0,$18
	jal	v2_u
	por $4,$0,$16
	por $5,$0,$17
	jal	v2_u
	por $4,$0,$18
	por $5,$0,$17
	jal	v2_u
	por $2,$0,$19
	lq $16,0($sp)
	lq $17,16($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	v2_y5
	.align	2
	.p2align 3,,7
	.globl	v3_z1
	.text
	.ent	v3_z1
v3_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lq $2,v3_a($4)
	j	$31
	.end	v3_z1
	.align	2
	.p2align 3,,7
	.globl	v3_z2
	.text
	.ent	v3_z2
v3_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v3_b) # high
	addiu	$3,$3,%lo(v3_b) # low
	lq $2,48($3)
	j	$31
	.end	v3_z2
	.align	2
	.p2align 3,,7
	.globl	v3_z3
	.text
	.ent	v3_z3
v3_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lui	$2,%hi(v3_b) # high
	lq $3,v3_a($4)
	addiu	$2,$2,%lo(v3_b) # low
	addu	$4,$4,$2
	sq $3,48($2)
	sq $5,0($4)
	j	$31
	.end	v3_z3
	.align	2
	.p2align 3,,7
	.globl	v3_z4
	.text
	.ent	v3_z4
v3_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L211
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v3_b) # high
	addiu	$9,$2,%lo(v3_b) # low
	sll	$3,$6,4
	.p2align 3,,7
$L210:
	addu	$6,$6,1
	addu	$4,$3,$9
	addu	$3,$3,$8
	lq $2,0($4)
	slt	$5,$6,$7
	sq $2,0($3)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L210
	sll	$3,$6,4
	.set	macro
	.set	reorder

$L211:
	j	$31
	.end	v3_z4
	.align	2
	.p2align 3,,7
	.globl	v3_z5
	.text
	.ent	v3_z5
v3_z5:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	lq $16,64($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	lq $17,48($sp)
	jal	fptodp
	move	$4,$2
	por $5,$0,$16
	jal	v3_u
	por $2,$0,$17
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v3_z5
	.align	2
	.p2align 3,,7
	.globl	v3_z6
	.text
	.ent	v3_z6
v3_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v3_u
	move	$4,$sp
	.set	macro
	.set	reorder

	lq $2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v3_z6
	.align	2
	.p2align 3,,7
	.globl	v3_z7
	.text
	.ent	v3_z7
v3_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lq $2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v3_z7
	.align	2
	.p2align 3,,7
	.globl	v3_z8
	.text
	.ent	v3_z8
v3_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$4
	bne	$6,$0,$L218
	por $2,$0,$5
$L218:
	j	$31
	.end	v3_z8
	.align	2
	.p2align 3,,7
	.globl	v3_z9
	.text
	.ent	v3_z9
v3_z9:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	move	$17,$4
	sd	$18,24($sp)
	move	$18,$5
	sq $16,0($sp)
	sd	$31,32($sp)
	lq $16,0($17)
	lq $2,16($17)
	por $4,$0,$16
	sq $16,16($17)
	sq $2,0($17)
	beq	$18,$0,$L220
	jal	v3_u
$L220:
	lq $5,32($17)
	por $4,$0,$16
	move	$6,$18
	ld	$18,24($sp)
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v3_z8
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v3_z9
	.align	2
	.p2align 3,,7
	.globl	v3_y1
	.text
	.ent	v3_y1
v3_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v3_y1
	.align	2
	.p2align 3,,7
	.globl	v3_y2
	.text
	.ent	v3_y2
v3_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v3_y2
	.align	2
	.p2align 3,,7
	.globl	v3_y3
	.text
	.ent	v3_y3
v3_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	sd	$5,8($sp)
	lq $2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v3_y3
	.align	2
	.p2align 3,,7
	.globl	v3_y4
	.text
	.ent	v3_y4
v3_y4:
	.frame	$sp,336,$31		# vars= 320, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	sd	$16,320($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,328($sp)
	.set	noreorder
	.set	nomacro
	jal	v3_u
	sll	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,320($sp)
	lq $2,0($3)
	ld	$31,328($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	v3_y4
	.align	2
	.p2align 3,,7
	.globl	v3_y5
	.text
	.ent	v3_y5
v3_y5:
	.frame	$sp,80,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sq $18,32($sp)
	por $18,$0,$5
	sq $19,48($sp)
	por $19,$0,$4
	sq $16,0($sp)
	por $16,$0,$6
	sq $17,16($sp)
	por $17,$0,$7
	sd	$31,64($sp)
	jal	v3_u
	por $4,$0,$19
	por $5,$0,$18
	jal	v3_u
	por $4,$0,$16
	por $5,$0,$17
	jal	v3_u
	por $4,$0,$18
	por $5,$0,$17
	jal	v3_u
	por $2,$0,$19
	lq $16,0($sp)
	lq $17,16($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	v3_y5
	.align	2
	.p2align 3,,7
	.globl	v4_z1
	.text
	.ent	v4_z1
v4_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,3
	.set	noreorder
	.set	nomacro
	j	$31
	ld	$2,v4_a($4)
	.set	macro
	.set	reorder

	.end	v4_z1
	.align	2
	.p2align 3,,7
	.globl	v4_z2
	.text
	.ent	v4_z2
v4_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v4_b+24) # high
	ld	$2,%lo(v4_b+24)($3)
	j	$31
	.end	v4_z2
	.align	2
	.p2align 3,,7
	.globl	v4_z3
	.text
	.ent	v4_z3
v4_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,3
	lui	$2,%hi(v4_b) # high
	ld	$3,v4_a($4)
	addiu	$2,$2,%lo(v4_b) # low
	addu	$4,$4,$2
	sd	$3,24($2)
	sd	$5,0($4)
	j	$31
	.end	v4_z3
	.align	2
	.p2align 3,,7
	.globl	v4_z4
	.text
	.ent	v4_z4
v4_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L237
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v4_b) # high
	addiu	$9,$2,%lo(v4_b) # low
	sll	$2,$6,3
	.p2align 3,,7
$L236:
	addu	$6,$6,1
	addu	$3,$2,$9
	addu	$2,$2,$8
	ld	$4,0($3)
	slt	$5,$6,$7
	sd	$4,0($2)
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L236
	sll	$2,$6,3
	.set	macro
	.set	reorder

$L237:
	j	$31
	.end	v4_z4
	.align	2
	.p2align 3,,7
	.globl	v4_z5
	.text
	.ent	v4_z5
v4_z5:
	.frame	$sp,32,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	ld	$16,40($sp)
	sd	$17,8($sp)
	sd	$31,16($sp)
	ld	$17,32($sp)
	jal	fptodp
	move	$4,$2
	move	$5,$16
	jal	v4_u
	move	$2,$17
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v4_z5
	.align	2
	.p2align 3,,7
	.globl	v4_z6
	.text
	.ent	v4_z6
v4_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v4_u
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v4_z6
	.align	2
	.p2align 3,,7
	.globl	v4_z7
	.text
	.ent	v4_z7
v4_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	ld	$2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v4_z7
	.align	2
	.p2align 3,,7
	.globl	v4_z8
	.text
	.ent	v4_z8
v4_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$4
	bne	$6,$0,$L244
	move	$2,$5
$L244:
	j	$31
	.end	v4_z8
	.align	2
	.p2align 3,,7
	.globl	v4_z9
	.text
	.ent	v4_z9
v4_z9:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$16,0($sp)
	move	$16,$4
	sd	$18,16($sp)
	move	$18,$5
	sd	$17,8($sp)
	sd	$31,24($sp)
	ld	$17,0($16)
	ld	$2,8($16)
	move	$4,$17
	sd	$17,8($16)
	sd	$2,0($16)
	beq	$18,$0,$L246
	jal	v4_u
$L246:
	ld	$5,16($16)
	move	$4,$17
	move	$6,$18
	ld	$18,16($sp)
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v4_z8
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v4_z9
	.align	2
	.p2align 3,,7
	.globl	v4_y1
	.text
	.ent	v4_y1
v4_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v4_y1
	.align	2
	.p2align 3,,7
	.globl	v4_y2
	.text
	.ent	v4_y2
v4_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v4_y2
	.align	2
	.p2align 3,,7
	.globl	v4_y3
	.text
	.ent	v4_y3
v4_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	ld	$2,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v4_y3
	.align	2
	.p2align 3,,7
	.globl	v4_y4
	.text
	.ent	v4_y4
v4_y4:
	.frame	$sp,176,$31		# vars= 160, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,176
	sd	$16,160($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,168($sp)
	.set	noreorder
	.set	nomacro
	jal	v4_u
	sll	$16,$16,3
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,160($sp)
	ld	$2,0($3)
	ld	$31,168($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,176
	.set	macro
	.set	reorder

	.end	v4_y4
	.align	2
	.p2align 3,,7
	.globl	v4_y5
	.text
	.ent	v4_y5
v4_y5:
	.frame	$sp,48,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$18,16($sp)
	move	$18,$5
	sd	$19,24($sp)
	move	$19,$4
	sd	$16,0($sp)
	move	$16,$6
	sd	$17,8($sp)
	move	$17,$7
	sd	$31,32($sp)
	jal	v4_u
	move	$4,$19
	move	$5,$18
	jal	v4_u
	move	$4,$16
	move	$5,$17
	jal	v4_u
	move	$4,$18
	move	$5,$17
	jal	v4_u
	move	$2,$19
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v4_y5
	.align	2
	.p2align 3,,7
	.globl	v5_z1
	.text
	.ent	v5_z1
v5_z1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	la $4,v5_a($4)
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,0($4)
	.set	macro
	.set	reorder

	.end	v5_z1
	.align	2
	.p2align 3,,7
	.globl	v5_z2
	.text
	.ent	v5_z2
v5_z2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$3,%hi(v5_b) # high
	addiu	$3,$3,%lo(v5_b) # low
	.set	noreorder
	.set	nomacro
	j	$31
	lq $2,48($3)
	.set	macro
	.set	reorder

	.end	v5_z2
	.align	2
	.p2align 3,,7
	.globl	v5_z3
	.text
	.ent	v5_z3
v5_z3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,4
	lui	$2,%hi(v5_b) # high
	la $6,v5_a($4)
	addiu	$2,$2,%lo(v5_b) # low
	lq $3,0($6)
	addu	$4,$4,$2
	sq $3,48($2)
	.set	noreorder
	.set	nomacro
	j	$31
	sq $5,0($4)
	.set	macro
	.set	reorder

	.end	v5_z3
	.align	2
	.p2align 3,,7
	.globl	v5_z4
	.text
	.ent	v5_z4
v5_z4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$7,$4
	move	$8,$5
	.set	noreorder
	.set	nomacro
	blez	$7,$L262
	move	$6,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(v5_b) # high
	addiu	$9,$2,%lo(v5_b) # low
	.p2align 3,,7
$L259:
	sll	$3,$6,4
	addu	$6,$6,1
	addu	$4,$3,$9
	addu	$3,$3,$8
	lq $2,0($4)
	slt	$5,$6,$7
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L259
	sq $2,0($3)
	.set	macro
	.set	reorder

$L262:
	j	$31
	.end	v5_z4
	.align	2
	.p2align 3,,7
	.globl	v5_z5
	.text
	.ent	v5_z5
v5_z5:
	.frame	$sp,48,$31		# vars= 0, regs= 3/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sq $16,0($sp)
	lq $16,64($sp)
	sq $17,16($sp)
	sd	$31,32($sp)
	.set	noreorder
	.set	nomacro
	jal	fptodp
	lq $17,48($sp)
	.set	macro
	.set	reorder

	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	v5_u
	por $5,$0,$16
	.set	macro
	.set	reorder

	por $2,$0,$17
	lq $16,0($sp)
	lq $17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v5_z5
	.align	2
	.p2align 3,,7
	.globl	v5_z6
	.text
	.ent	v5_z6
v5_z6:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sq $4,0($sp)
	sd	$31,16($sp)
	.set	noreorder
	.set	nomacro
	jal	v5_u
	move	$4,$sp
	.set	macro
	.set	reorder

	lq $2,0($sp)
	ld	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	v5_z6
	.align	2
	.p2align 3,,7
	.globl	v5_z7
	.text
	.ent	v5_z7
v5_z7:
	.frame	$sp,96,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lq $2,96($sp)
	sd	$5,40($sp)
	sd	$6,48($sp)
	sd	$7,56($sp)
	sd	$8,64($sp)
	sd	$9,72($sp)
	sd	$10,80($sp)
	sd	$11,88($sp)
	s.s	$f12,8($sp)
	s.s	$f13,12($sp)
	s.s	$f14,16($sp)
	s.s	$f15,20($sp)
	s.s	$f16,24($sp)
	s.s	$f17,28($sp)
	s.s	$f18,32($sp)
	s.s	$f19,36($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	v5_z7
	.align	2
	.p2align 3,,7
	.globl	v5_z8
	.text
	.ent	v5_z8
v5_z8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L269
	por $2,$0,$4
	.set	macro
	.set	reorder

	por $2,$0,$5
$L269:
	j	$31
	.end	v5_z8
	.align	2
	.p2align 3,,7
	.globl	v5_z9
	.text
	.ent	v5_z9
v5_z9:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	sd	$17,16($sp)
	move	$17,$4
	sd	$18,24($sp)
	move	$18,$5
	sq $16,0($sp)
	sd	$31,32($sp)
	lq $16,0($17)
	lq $2,16($17)
	por $4,$0,$16
	sq $16,16($17)
	.set	noreorder
	.set	nomacro
	beq	$18,$0,$L271
	sq $2,0($17)
	.set	macro
	.set	reorder

	jal	v5_u
$L271:
	lq $5,32($17)
	por $4,$0,$16
	move	$6,$18
	ld	$18,24($sp)
	lq $16,0($sp)
	ld	$17,16($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	v5_z8
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	v5_z9
	.align	2
	.p2align 3,,7
	.globl	v5_y1
	.text
	.ent	v5_y1
v5_y1:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	lw	$2,4($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v5_y1
	.align	2
	.p2align 3,,7
	.globl	v5_y2
	.text
	.ent	v5_y2
v5_y2:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sq $4,0($sp)
	ld	$2,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v5_y2
	.align	2
	.p2align 3,,7
	.globl	v5_y3
	.text
	.ent	v5_y3
v5_y3:
	.frame	$sp,16,$31		# vars= 16, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$4,0($sp)
	sd	$5,8($sp)
	lq $2,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	v5_y3
	.align	2
	.p2align 3,,7
	.globl	v5_y4
	.text
	.ent	v5_y4
v5_y4:
	.frame	$sp,336,$31		# vars= 320, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,336
	sd	$16,320($sp)
	move	$16,$4
	move	$4,$sp
	sd	$31,328($sp)
	.set	noreorder
	.set	nomacro
	jal	v5_u
	sll	$16,$16,4
	.set	macro
	.set	reorder

	addu	$3,$sp,$16
	ld	$16,320($sp)
	lq $2,0($3)
	ld	$31,328($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,336
	.set	macro
	.set	reorder

	.end	v5_y4
	.align	2
	.p2align 3,,7
	.globl	v5_y5
	.text
	.ent	v5_y5
v5_y5:
	.frame	$sp,80,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	sq $18,32($sp)
	por $18,$0,$5
	sq $19,48($sp)
	por $19,$0,$4
	sq $16,0($sp)
	por $16,$0,$6
	sq $17,16($sp)
	sd	$31,64($sp)
	.set	noreorder
	.set	nomacro
	jal	v5_u
	por $17,$0,$7
	.set	macro
	.set	reorder

	por $4,$0,$19
	.set	noreorder
	.set	nomacro
	jal	v5_u
	por $5,$0,$18
	.set	macro
	.set	reorder

	por $4,$0,$16
	.set	noreorder
	.set	nomacro
	jal	v5_u
	por $5,$0,$17
	.set	macro
	.set	reorder

	por $4,$0,$18
	.set	noreorder
	.set	nomacro
	jal	v5_u
	por $5,$0,$17
	.set	macro
	.set	reorder

	por $2,$0,$19
	lq $16,0($sp)
	lq $17,16($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	v5_y5

	.comm	v0_g,16,1

	.comm	v1_g,16,2

	.comm	v2_g,16,4

	.comm	v3_g,16,8

	.comm	v4_g,8,4

	.comm	v5_g,16,16

	.extern	v5_b, 1600
	.extern	v4_b, 800
	.extern	v3_b, 1600
	.extern	v2_b, 1600
	.extern	v1_b, 1600
	.extern	v0_b, 1600
