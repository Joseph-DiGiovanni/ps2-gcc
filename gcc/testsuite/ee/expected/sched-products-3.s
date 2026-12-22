	.file	1 "sched-products-3.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.ent	f0
f0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$15,$7,2
	lw	$2,8($5)
	addu	$11,$15,$5
	lw	$14,32($4)
	addu	$15,$15,$4
	lw	$13,4($11)
	lw	$12,0($15)
	or	$14,$14,$13
	mult	$15,$12,$8
	mtc1	$14,$f0
	cvt.s.w $f0,$f0
	mult	$13,$2
	cvt.w.s $f1,$f0
	.set	noat
	pmfhl.lw	$at
	move	$2,$at
	.set	at
	mult	$7,$7
	xor	$2,$15,$2
	mfc1	$14,$f1
	.set	noat
	pmfhl.lw	$at
	move	$7,$at
	.set	at
	mult	$8,$8,$13
	mult	$12,$12,$12
	mult	$13,$13,$14
	sw	$8,0($11)
	mtc1	$13,$f0
	cvt.s.w $f0,$f0
	cvt.w.s $f1,$f0
	mfc1	$15,$f1
	daddu	$2,$15,$2
	daddu	$2,$2,$7
	.set	noreorder
	.set	nomacro
	j	$31
	daddu	$2,$12,$2
	.set	macro
	.set	reorder

	.end	f0
	.size	f0, .-f0
