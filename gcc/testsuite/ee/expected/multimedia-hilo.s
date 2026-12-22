	.file	1 "multimedia-hilo.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	t_pmaddh
	.ent	t_pmaddh
t_pmaddh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	pmaddh	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	t_pmaddh
	.size	t_pmaddh, .-t_pmaddh
	.align	2
	.p2align 3,,7
	.globl	t_pmadduw
	.ent	t_pmadduw
t_pmadduw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	pmadduw	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	t_pmadduw
	.size	t_pmadduw, .-t_pmadduw
	.align	2
	.p2align 3,,7
	.globl	t_pmaddw
	.ent	t_pmaddw
t_pmaddw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	pmaddw	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	t_pmaddw
	.size	t_pmaddw, .-t_pmaddw
	.align	2
	.p2align 3,,7
	.globl	t_pmfhi
	.ent	t_pmfhi
t_pmfhi:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhi	$2
	.set	macro
	.set	reorder

	.end	t_pmfhi
	.size	t_pmfhi, .-t_pmfhi
	.align	2
	.p2align 3,,7
	.globl	t_pmfhl_lh
	.ent	t_pmfhl_lh
t_pmfhl_lh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.lh	$2
	.set	macro
	.set	reorder

	.end	t_pmfhl_lh
	.size	t_pmfhl_lh, .-t_pmfhl_lh
	.align	2
	.p2align 3,,7
	.globl	t_pmfhl_lw
	.ent	t_pmfhl_lw
t_pmfhl_lw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.lw	$2
	.set	macro
	.set	reorder

	.end	t_pmfhl_lw
	.size	t_pmfhl_lw, .-t_pmfhl_lw
	.align	2
	.p2align 3,,7
	.globl	t_pmfhl_sh
	.ent	t_pmfhl_sh
t_pmfhl_sh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.sh	$2
	.set	macro
	.set	reorder

	.end	t_pmfhl_sh
	.size	t_pmfhl_sh, .-t_pmfhl_sh
	.align	2
	.p2align 3,,7
	.globl	t_pmfhl_slw
	.ent	t_pmfhl_slw
t_pmfhl_slw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.slw	$2
	.set	macro
	.set	reorder

	.end	t_pmfhl_slw
	.size	t_pmfhl_slw, .-t_pmfhl_slw
	.align	2
	.p2align 3,,7
	.globl	t_pmfhl_uw
	.ent	t_pmfhl_uw
t_pmfhl_uw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.uw	$2
	.set	macro
	.set	reorder

	.end	t_pmfhl_uw
	.size	t_pmfhl_uw, .-t_pmfhl_uw
	.align	2
	.p2align 3,,7
	.globl	t_pmflo
	.ent	t_pmflo
t_pmflo:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	.set	noreorder
	.set	nomacro
	j	$31
	pmflo	$2
	.set	macro
	.set	reorder

	.end	t_pmflo
	.size	t_pmflo, .-t_pmflo
	.align	2
	.p2align 3,,7
	.globl	t_pmsubh
	.ent	t_pmsubh
t_pmsubh:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	pmsubh	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	t_pmsubh
	.size	t_pmsubh, .-t_pmsubh
	.align	2
	.p2align 3,,7
	.globl	t_pmsubw
	.ent	t_pmsubw
t_pmsubw:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmtlo	$4
	pmthi	$5
	pmsubw	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	por	$2,$0,$4
	.set	macro
	.set	reorder

	.end	t_pmsubw
	.size	t_pmsubw, .-t_pmsubw
	.align	2
	.p2align 3,,7
	.globl	chain
	.ent	chain
chain:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	pmulth	$15,$4,$5
	pmaddh	$5,$5,$6
	pmsubh	$4,$4,$6
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhl.lw	$2
	.set	macro
	.set	reorder

	.end	chain
	.size	chain, .-chain
	.align	2
	.p2align 3,,7
	.globl	branch
	.ent	branch
branch:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beql	$6,$0,$L16
	pmthl.lw	$4
	.set	macro
	.set	reorder

$L16:
	.set	noreorder
	.set	nomacro
	j	$31
	pmfhi	$2
	.set	macro
	.set	reorder

	.end	branch
	.size	branch, .-branch
