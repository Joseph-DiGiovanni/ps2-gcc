	.file	1 "frame.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$fp,64,$31		# vars= 48, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$fp,48($sp)
	sd	$31,56($sp)
	move	$fp,$sp
	sw	$4,0($fp)
	lw	$15,0($fp)
	sll	$15,$15,1
	sw	$15,32($fp)
	addu	$15,$fp,16
	move	$4,$15
	jal	g
	lw	$15,0($fp)
	sll	$15,$15,2
	addu	$15,$15,$fp
	addu	$15,$15,16
	lw	$14,0($15)
	lw	$15,32($fp)
	addu	$15,$14,$15
	move	$2,$15
	move	$sp,$fp
	ld	$fp,48($sp)
	ld	$31,56($sp)
	addu	$sp,$sp,64
	j	$31
	.end	f
	.size	f, .-f
	.align	2
	.globl	alloca_frame
	.ent	alloca_frame
alloca_frame:
	.frame	$fp,64,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,64
	sd	$fp,48($sp)
	sd	$31,56($sp)
	move	$fp,$sp
	sw	$4,0($fp)
	lw	$15,0($fp)
	addu	$15,$15,15
	srl	$15,$15,4
	sll	$15,$15,4
	subu	$sp,$sp,$15
	move	$15,$sp
	move	$4,$15
	jal	g
	move	$15,$fp
	move	$2,$15
	move	$sp,$fp
	ld	$fp,48($sp)
	ld	$31,56($sp)
	addu	$sp,$sp,64
	j	$31
	.end	alloca_frame
	.size	alloca_frame, .-alloca_frame
	.align	2
	.globl	saved
	.ent	saved
saved:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
	sd	$fp,16($sp)
	sd	$31,24($sp)
	move	$fp,$sp
	s.s	$f12,0($fp)
	l.s	$f0,0($fp)
	add.s	$f0,$f0,$f0
	s.s	$f0,4($fp)
	move	$4,$0
	jal	g
	l.s	$f0,4($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	saved
	.size	saved, .-saved
