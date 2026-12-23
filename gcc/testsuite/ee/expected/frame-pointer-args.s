	.file	1 "frame-pointer-args.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f
	.text
	.ent	f
f:
	.frame	$fp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	andi	$7,$7,0x00ff
	sd	$fp,0($sp)
	.set	noreorder
	.set	nomacro
	beq	$7,$0,$L3
	move	$fp,$sp
	.set	macro
	.set	reorder

	lui	$3,%hi(gn) # high
	mtc1	$0,$f1
	addiu	$3,$3,%lo(gn) # low
	lw	$2,4($3)
	#nop
	l.s	$f0,12($2)
	#nop
	c.eq.s	$f0,$f1
	#nop
	.set	noreorder
	.set	nomacro
	bc1t	$L7
	lw	$2,gp
	.set	macro
	.set	reorder

	#nop
	lwl	$4,27($2)
	lwr	$4,24($2)
	swl	$4,31($3)
	swr	$4,28($3)
	.set	noreorder
	.set	nomacro
	b	$L8
	ld	$2,16($2)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L7:
	#nop
	ld	$2,16($2)
$L8:
	.set	noreorder
	.set	nomacro
	b	$L6
	sd	$2,16($3)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L3:
	lui	$4,%hi(sn) # high
	ld	$3,gl
	addiu	$4,$4,%lo(sn) # low
	dli	$5,0xffffff0000000000		# -1099511627776
	ld	$2,16($4)
	slt	$3,$3,33
	lw	$6,gp
	and	$2,$2,$5
	or	$2,$2,$3
	sd	$2,16($4)
	lw	$2,16($fp)
	lw	$3,0($6)
	#nop
	sw	$2,8($3)
$L6:
	move	$sp,$fp
	ld	$fp,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	f

	.extern	gl, 8
	.extern	sn, 40
	.extern	gp, 4
	.extern	gn, 40
