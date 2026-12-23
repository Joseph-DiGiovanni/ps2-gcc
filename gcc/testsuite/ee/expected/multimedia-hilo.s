	.file	1 "multimedia-hilo.c"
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
	phmadh	$2,$4,$5
	j	$31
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
	pmaddw	$2,$4,$5
	j	$31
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
	pmthi	$4
	j	$31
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
	pmtlo	$4
	j	$31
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
	pmthl.lw	$4
	j	$31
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
	pmfhi	$2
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
	pmfhi	$2
	j	$31
	.end	f7
	.align	2
	.p2align 3,,7
	.globl	f8
	.text
	.ent	f8
f8:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	div	$0,$5,$6
	pmthi	$4
	.set	noreorder
	beql	$6,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
	#nop
	mult	$5,$5,$6
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$5,$2
	.set	macro
	.set	reorder

	.end	f8
	.align	2
	.p2align 3,,7
	.globl	f9
	.text
	.ent	f9
f9:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmflo	$2
	j	$31
	.end	f9
