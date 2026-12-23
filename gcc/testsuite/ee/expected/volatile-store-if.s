	.file	1 "volatile-store-if.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	sw	$5,vv
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L3
	#.set	volatile
	sw	$5,vv
	#.set	novolatile
	.set	macro
	.set	reorder

$L3:
	li	$2,2			# 0x2
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gi
	.set	macro
	.set	reorder

	.end	f1
	.align	2
	.p2align 3,,7
	.globl	f2
	.text
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,2			# 0x2
	sw	$5,gi
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gj
	.set	macro
	.set	reorder

	.end	f2
	.align	2
	.p2align 3,,7
	.globl	f3
	.text
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	sw	$5,vv
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L8
	li	$2,2			# 0x2
	.set	macro
	.set	reorder

	li	$2,3			# 0x3
	#.set	volatile
	sw	$2,vv
	#.set	novolatile
	li	$2,2			# 0x2
$L8:
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gi
	.set	macro
	.set	reorder

	.end	f3
	.align	2
	.p2align 3,,7
	.globl	f4
	.text
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,3			# 0x3
	#.set	volatile
	sw	$2,vv
	#.set	novolatile
	li	$2,2			# 0x2
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gi
	.set	macro
	.set	reorder

	.end	f4
	.align	2
	.p2align 3,,7
	.globl	f5
	.text
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L13
	#.set	volatile
	sw	$5,vv
	#.set	novolatile
	.set	macro
	.set	reorder

$L13:
	li	$2,2			# 0x2
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gi
	.set	macro
	.set	reorder

	.end	f5
	.align	2
	.p2align 3,,7
	.globl	f6
	.text
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	lw	$2,vv
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	bnel	$4,$0,$L16
	#.set	volatile
	lw	$2,vv
	#.set	novolatile
	.set	macro
	.set	reorder

$L16:
	j	$31
	.end	f6
	.align	2
	.p2align 3,,7
	.globl	f7
	.text
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	#.set	volatile
	sw	$5,0($4)
	#.set	novolatile
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L18
	#.set	volatile
	sw	$5,0($4)
	#.set	novolatile
	.set	macro
	.set	reorder

$L18:
	li	$2,2			# 0x2
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,gi
	.set	macro
	.set	reorder

	.end	f7

	.extern	gj, 4
	.extern	gi, 4
	.extern	vv, 4
