	.file	1 "unaligned-int128.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.p2align 3
	.globl	f1
	.file	2 "unaligned-int128.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,0($5)
	move	$6,$4
	por $2,$0,$3
	usd	$3,0($6)
	move	$2,$3
	usd	$2,8($6)
	j	$31
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$4
	uld	$3,0($5)
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$3
	.set	macro
	.set	reorder

	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	por $2,$0,$5
	usd	$2,0($4)
	move	$5,$6
	usd	$5,8($4)
	j	$31
	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,48($5)
	move	$6,$4
	por $2,$0,$3
	usd	$3,16($6)
	move	$2,$3
	usd	$2,24($6)
	j	$31
	.end	f4
	.p2align 3
	.globl	f5
	.ent	f5
f5:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,1($5)
	move	$6,$4
	por $2,$0,$3
	usd	$3,1($6)
	move	$2,$3
	usd	$2,9($6)
	j	$31
	.end	f5
	.p2align 3
	.globl	f6
	.ent	f6
f6:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$4
	uld	$3,1($5)
	.set	noreorder
	.set	nomacro
	j	$31
	por $2,$0,$3
	.set	macro
	.set	reorder

	.end	f6
	.p2align 3
	.globl	f7
	.ent	f7
f7:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	usd	$2,0($4)
	usd	$2,8($4)
	j	$31
	.end	f7
	.p2align 3
	.globl	f8
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(gt) # high
	addiu	$2,$2,%lo(gt) # low
	lq $3,0($2)
	por $2,$0,$3
	usd	$2,0($4)
	move	$3,$4
	usd	$3,8($4)
	j	$31
	.end	f8
	.p2align 3
	.globl	f9
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$3,0($4)
	#nop
	por $2,$0,$3
	lui	$3,%hi(gt) # high
	por $5,$0,$2
	addiu	$3,$3,%lo(gt) # low
	.set	noreorder
	.set	nomacro
	j	$31
	sq $2,0($3)
	.set	macro
	.set	reorder

	.end	f9
