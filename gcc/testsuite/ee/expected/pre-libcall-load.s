	.file	1 "pre-libcall-load.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "pre-libcall-load.c"
	.ent	f1
f1:
	.frame	$sp,80,$31		# vars= 0, regs= 8/1, args= 0, extra= 0
	.mask	0x80070000,-32
	.fmask	0x00100000,-16
	subu	$sp,$sp,80
	move	$6,$4
	sd	$17,16($sp)
	move	$17,$5
	sd	$31,48($sp)
	sd	$18,32($sp)
	andi	$2,$17,0x1
	sd	$16,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	s.s	$f20,64($sp)
	.set	macro
	.set	reorder

	li.d	$4,3.25000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$6
	.set	macro
	.set	reorder

	lui	$4,%hi(gi) # high
	li	$3,-2			# 0xfffffffffffffffe
	sw	$3,%lo(gi)($4)
	move	$6,$2
$L3:
	.set	noreorder
	.set	nomacro
	blez	$17,$L14
	move	$3,$0
	.set	macro
	.set	reorder

	lui	$2,%hi(gfa) # high
	li.s	$f20,3.00000000000000000000e0
	addiu	$18,$2,%lo(gfa) # low
	addu	$16,$3,1
	.p2align 3
$L16:
	move	$4,$0
	.p2align 3
$L11:
	andi	$2,$4,0x7
	sll	$2,$2,2
	addu	$4,$4,1
	addu	$2,$2,$18
	slt	$3,$4,9
	s.s	$f20,0($2)
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L11
	nop
	.set	macro
	.set	reorder

	li.d	$5,3.25000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$4,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	move	$3,$16
	move	$6,$2
	slt	$2,$3,$17
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L16
	addu	$16,$3,1
	.set	macro
	.set	reorder

$L14:
	ld	$31,48($sp)
	move	$2,$6
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	l.s	$f20,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$18,32($sp)
	sd	$19,48($sp)
	move	$18,$6
	sd	$16,0($sp)
	move	$19,$5
	sd	$31,80($sp)
	move	$16,$4
	sd	$20,64($sp)
	andi	$2,$18,0x4
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L18
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	li.d	$3,3.25000000000000000000e0
	lui	$2,%hi(gd) # high
	sd	$3,%lo(gd)($2)
$L18:
	.set	noreorder
	.set	nomacro
	blez	$18,$L30
	move	$17,$0
	.set	macro
	.set	reorder

	andi	$20,$18,0x1
	.p2align 3
$L22:
	.set	noreorder
	.set	nomacro
	beq	$20,$0,$L23
	move	$4,$19
	.set	macro
	.set	reorder

	li.d	$5,3.25000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpmul
	lui	$16,%hi(gd) # high
	.set	macro
	.set	reorder

	sd	$2,%lo(gd)($16)
$L23:
	lui	$2,%hi(gfa) # high
	li.s	$f0,3.00000000000000000000e0
	addiu	$5,$2,%lo(gfa) # low
	addu	$16,$17,1
	move	$4,$0
	.p2align 3
$L27:
	andi	$2,$4,0x7
	sll	$2,$2,2
	addu	$4,$4,1
	addu	$2,$2,$5
	slt	$3,$4,9
	s.s	$f0,0($2)
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L27
	nop
	.set	macro
	.set	reorder

	li.d	$5,3.25000000000000000000e0
	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$17,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	ed
	move	$4,$2
	.set	macro
	.set	reorder

	move	$16,$2
	slt	$2,$17,$18
	bne	$2,$0,$L22
$L30:
	li.d	$17,3.25000000000000000000e0
	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$5,$17
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$2
	.set	macro
	.set	reorder

	move	$16,$2
	move	$4,$19
	.set	noreorder
	.set	nomacro
	jal	dpmul
	move	$5,$17
	.set	macro
	.set	reorder

	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	dpadd
	move	$5,$2
	.set	macro
	.set	reorder

	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$4
	sd	$31,48($sp)
	addu	$16,$5,-1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L38
	sd	$17,16($sp)
	.set	macro
	.set	reorder

	lui	$17,%hi(gd) # high
	.p2align 3
$L35:
	li.d	$5,2.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$4,$18
	.set	macro
	.set	reorder

	move	$5,$2
	andi	$2,$16,0x1
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L33
	sd	$5,%lo(gd)($17)
	.set	macro
	.set	reorder

	lui	$2,%hi(gda+8) # high
	lui	$4,%hi(gi) # high
	li	$3,1			# 0x1
	sd	$5,%lo(gda+8)($2)
	sw	$3,%lo(gi)($4)
$L33:
	addu	$16,$16,-1
	li	$2,-1			# 0xffffffffffffffff
	bne	$16,$2,$L35
$L38:
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$17,16($sp)
	move	$19,$4
	sd	$16,0($sp)
	move	$17,$5
	sd	$31,80($sp)
	addu	$16,$6,-1
	sd	$20,64($sp)
	.set	noreorder
	.set	nomacro
	blez	$16,$L54
	sd	$18,32($sp)
	.set	macro
	.set	reorder

	lui	$20,%hi(gl) # high
	andi	$2,$16,0x8
	.p2align 3
$L59:
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L43
	dli	$4,0x5		# 5
	.set	macro
	.set	reorder

	addu	$16,$16,-1
	slt	$2,$16,3
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L58
	move	$4,$19
	.set	macro
	.set	reorder

	lui	$4,%hi(gi) # high
	.p2align 3
$L46:
	lw	$2,%lo(gi)($4)
	addu	$16,$16,-1
	slt	$3,$16,3
	addu	$2,$2,1
	sw	$2,%lo(gi)($4)
	.set	noreorder
	.set	nomacro
	beq	$3,$0,$L46
	nop
	.set	macro
	.set	reorder

	move	$4,$19
$L58:
	.set	noreorder
	.set	nomacro
	jal	__divdi3
	dli	$5,0x7		# 7
	.set	macro
	.set	reorder

	addu	$18,$16,-1
	move	$17,$2
	ld	$4,%lo(gl)($20)
	move	$5,$17
	.set	noreorder
	.set	nomacro
	jal	__muldi3
	lui	$16,%hi(gi) # high
	.set	macro
	.set	reorder

	move	$19,$2
	.p2align 3
$L51:
	lw	$2,%lo(gi)($16)
	#nop
	addu	$3,$2,2
	addu	$2,$2,1
	sw	$3,%lo(gi)($16)
	slt	$2,$2,9
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L51
	nop
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L57
	move	$16,$18
	.set	macro
	.set	reorder

	.p2align 2
$L43:
	.set	noreorder
	.set	nomacro
	jal	__moddi3
	move	$5,$17
	.set	macro
	.set	reorder

	addu	$18,$16,-1
	sd	$2,%lo(gl)($20)
	move	$16,$18
$L57:
	.set	noreorder
	.set	nomacro
	bgtz	$16,$L59
	andi	$2,$16,0x8
	.set	macro
	.set	reorder

$L54:
	move	$2,$17
	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f4
	.rdata
	.align	3
$LC0:
	.word	0x00000000		# 1.#INF
	.word	0x7ff00000
	.text
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,96,$31		# vars= 0, regs= 12/0, args= 0, extra= 0
	.mask	0x801f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	sd	$19,48($sp)
	sd	$18,32($sp)
	sd	$16,0($sp)
	move	$18,$4
	li.d	$19,2.00000000000000000000e0
	move	$16,$5
	sd	$17,16($sp)
	sd	$31,80($sp)
	move	$17,$6
	sd	$20,64($sp)
	.set	noreorder
	.set	nomacro
	jal	dpcmp
	move	$5,$19
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$2,$L61
	move	$4,$16
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$19
	.set	macro
	.set	reorder

	lui	$16,%hi(gd) # high
	sd	$2,%lo(gd)($16)
$L61:
	addu	$17,$17,-1
	.set	noreorder
	.set	nomacro
	blez	$17,$L70
	lui	$20,%hi(gda) # high
	.set	macro
	.set	reorder

	lui	$19,%hi($LC0) # high
	.p2align 3
$L64:
	addu	$17,$17,-1
	slt	$2,$17,2
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L72
	ld	$4,%lo($LC0)($19)
	.set	macro
	.set	reorder

	lui	$16,%hi(gd) # high
	.p2align 3
$L67:
	move	$4,$0
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$5,$18
	.set	macro
	.set	reorder

	addu	$17,$17,-1
	move	$4,$2
	.set	noreorder
	.set	nomacro
	jal	dpdiv
	move	$5,$18
	.set	macro
	.set	reorder

	sd	$2,%lo(gd)($16)
	slt	$2,$17,2
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L67
	ld	$4,%lo($LC0)($19)
	.set	macro
	.set	reorder

$L72:
	move	$5,$18
	addiu	$16,$20,%lo(gda) # low
	.set	noreorder
	.set	nomacro
	jal	dpsub
	addu	$17,$17,-1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bgtz	$17,$L64
	sd	$2,8($16)
	.set	macro
	.set	reorder

$L70:
	li.d	$5,2.00000000000000000000e0
	.set	noreorder
	.set	nomacro
	jal	dpsub
	move	$4,$18
	.set	macro
	.set	reorder

	ld	$31,80($sp)
	ld	$20,64($sp)
	ld	$19,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f5
