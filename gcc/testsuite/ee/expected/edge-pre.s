	.file	1 "edge-pre.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	u
	.file	2 "edge-pre.c"
	.ent	u
u:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$4,$0
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L3
	lui	$2,%hi(g) # high
	.set	macro
	.set	reorder

	lw	$4,%lo(g)($2)
$L3:
	lw	$2,%lo(g)($2)
	lui	$3,%hi(fl) # high
	li.s	$f0,1.00000000000000000000e0
	addu	$2,$4,$2
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,%lo(fl)($3)
	.set	macro
	.set	reorder

	.end	u
	.p2align 3
	.globl	v
	.ent	v
v:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L5
	move	$3,$0
	.set	macro
	.set	reorder

	lw	$3,0($5)
$L5:
	lw	$2,0($5)
	li.s	$f0,2.00000000000000000000e0
	addu	$2,$3,$2
	.set	noreorder
	.set	nomacro
	j	$31
	s.s	$f0,0($6)
	.set	macro
	.set	reorder

	.end	v
	.p2align 3
	.globl	s
	.ent	s
s:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$6,$4
	.set	noreorder
	.set	nomacro
	blez	$6,$L14
	move	$5,$0
	.set	macro
	.set	reorder

	lui	$7,%hi(p) # high
	.p2align 3
$L13:
	lw	$2,%lo(p)($7)
	#nop
	lw	$3,0($2)
	#nop
	addu	$3,$3,$5
	addu	$5,$5,1
	sw	$3,0($2)
	slt	$4,$5,$6
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L13
	nop
	.set	macro
	.set	reorder

$L14:
	j	$31
	.end	s
	.p2align 3
	.globl	t
	.ent	t
t:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$4,$L24
	lui	$6,%hi(g) # high
	.set	macro
	.set	reorder

	lw	$3,%lo(g)($6)
	.p2align 3
$L22:
	lw	$2,0($5)
	addu	$4,$4,-1
	addu	$5,$5,4
	addu	$3,$3,$2
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$0,$L22
	sw	$3,%lo(g)($6)
$L24:
	j	$31
	.end	t
	.p2align 3
	.globl	bar
	.ent	bar
bar:
	.frame	$sp,64,$31		# vars= 16, regs= 6/0, args= 0, extra= 0
	.mask	0x80030000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$17,32($sp)
	move	$17,$4
	sd	$16,16($sp)
	move	$16,$0
	sd	$31,48($sp)
	.set	noreorder
	.set	nomacro
	jal	use
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$17,$L31
	lw	$2,4($sp)
	.set	macro
	.set	reorder

	move	$4,$17
	.p2align 3
$L32:
	addu	$16,$16,$2
	addu	$4,$4,-1
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$0,$L32
	sw	$16,8($sp)
$L31:
	lw	$2,8($sp)
	ld	$31,48($sp)
	addu	$2,$16,$2
	ld	$17,32($sp)
	ld	$16,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	bar

	.comm	g,4,4

	.comm	p,4,4

	.comm	fl,4,4
