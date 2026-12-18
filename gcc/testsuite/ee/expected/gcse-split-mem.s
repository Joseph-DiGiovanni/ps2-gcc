	.file	1 "gcse-split-mem.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "gcse-split-mem.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$4,$4,16
	sra	$5,$4,17
	sra	$4,$4,16
	xori	$4,$4,0xff
	or	$2,$4,$5
	and	$3,$5,$4
	and	$2,$2,$3
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L3
	addu	$3,$5,255
	.set	macro
	.set	reorder

	li	$2,12			# 0xc
	.p2align 3
$L6:
	addu	$2,$2,-2
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bgez	$2,$L6
	beq	$3,$0,$L14
	.set	noreorder
	.set	nomacro
	b	$L13
	lui	$2,%hi(gp) # high
	.set	macro
	.set	reorder

	.p2align 2
$L3:
	li	$2,32767			# 0x7fff
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$2,$4
	.set	macro
	.set	reorder

	.p2align 2
$L13:
	mtc1	$5,$f0
	cvt.s.w	$f0,$f0
	lw	$3,%lo(gp)($2)
	#nop
	s.s	$f0,4($3)
$L14:
	j	$31
	.end	f1
