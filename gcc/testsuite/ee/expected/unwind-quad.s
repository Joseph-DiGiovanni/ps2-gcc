	.file	1 "unwind-quad.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.align	2
	.p2align 3,,7
	.globl	f1__Fff
	.text
$LFB1:
	.ent	f1__Fff
f1__Fff:
	.frame	$sp,32,$31		# vars= 0, regs= 1/2, args= 0, extra= 0
	.mask	0x80000000,-32
	.fmask	0x00300000,-16
	subu	$sp,$sp,32
$LCFI0:
	s.s	$f20,8($sp)
$LCFI1:
	mov.s	$f20,$f13
	sd	$31,0($sp)
$LCFI2:
	s.s	$f21,16($sp)
$LCFI3:
	.set	noreorder
	.set	nomacro
	jal	k__Ff
	mov.s	$f21,$f12
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	jal	k__Ff
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	add.s	$f0,$f21,$f20
	ld	$31,0($sp)
	l.s	$f21,16($sp)
	l.s	$f20,8($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f1__Fff
$LFE1:
	.align	2
	.p2align 3,,7
	.globl	f2__FI80I80i
	.text
$LFB2:
	.ent	f2__FI80I80i
f2__FI80I80i:
	.frame	$sp,48,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI4:
	sq $16,0($sp)
$LCFI5:
	por $16,$0,$5
	sd	$17,32($sp)
$LCFI6:
	sq $18,16($sp)
$LCFI7:
	sd	$31,40($sp)
$LCFI8:
	.set	noreorder
	.set	nomacro
	jal	kt__FI80
	move	$17,$6
	.set	macro
	.set	reorder

	por $18,$0,$2
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L5
	por $4,$0,$16
	.set	macro
	.set	reorder

	jal	kt__FI80
$L5:
	por $2,$0,$18
	lq $16,0($sp)
	ld	$17,32($sp)
	lq $18,16($sp)
	ld	$31,40($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	f2__FI80I80i
$LFE2:
	.align	2
	.p2align 3,,7
	.globl	f3__Fiii
	.text
$LFB3:
	.ent	f3__Fiii
f3__Fiii:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80070000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI9:
	sd	$16,0($sp)
$LCFI10:
	move	$16,$5
	sd	$17,8($sp)
$LCFI11:
	sd	$18,16($sp)
$LCFI12:
	sd	$31,24($sp)
$LCFI13:
	.set	noreorder
	.set	nomacro
	jal	ki__Fi
	move	$17,$6
	.set	macro
	.set	reorder

	move	$18,$2
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L8
	move	$4,$16
	.set	macro
	.set	reorder

	jal	ki__Fi
$L8:
	move	$2,$18
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$31,24($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	f3__Fiii
$LFE3:
	.align	2
	.p2align 3,,7
	.globl	f4__FI80I80if
	.text
$LFB4:
	.ent	f4__FI80I80if
f4__FI80I80if:
	.frame	$sp,64,$31		# vars= 0, regs= 4/1, args= 0, extra= 0
	.mask	0x80070000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,64
$LCFI14:
	sq $16,0($sp)
$LCFI15:
	por $16,$0,$5
	sd	$17,32($sp)
$LCFI16:
	move	$17,$6
	sq $18,16($sp)
$LCFI17:
	s.s	$f20,48($sp)
$LCFI18:
	sd	$31,40($sp)
$LCFI19:
	.set	noreorder
	.set	nomacro
	jal	kt__FI80
	mov.s	$f20,$f12
	.set	macro
	.set	reorder

	por $18,$0,$2
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L11
	por $4,$0,$16
	.set	macro
	.set	reorder

	jal	kt__FI80
$L11:
	.set	noreorder
	.set	nomacro
	jal	k__Ff
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	por $2,$0,$18
	lq $16,0($sp)
	ld	$17,32($sp)
	lq $18,16($sp)
	ld	$31,40($sp)
	l.s	$f20,48($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	f4__FI80I80if
$LFE4:
	.align	2
	.p2align 3,,7
	.globl	f5__FI80I80ifi
	.text
$LFB5:
	.ent	f5__FI80I80ifi
f5__FI80I80ifi:
	.frame	$sp,112,$31		# vars= 0, regs= 7/1, args= 0, extra= 0
	.mask	0x803f0000,-24
	.fmask	0x00100000,-16
	subu	$sp,$sp,112
$LCFI20:
	sq $20,64($sp)
$LCFI21:
	por $20,$0,$5
	sd	$21,80($sp)
$LCFI22:
	move	$21,$6
	s.s	$f20,96($sp)
$LCFI23:
	mov.s	$f20,$f12
	sq $16,0($sp)
$LCFI24:
	sq $17,16($sp)
$LCFI25:
	sq $18,32($sp)
$LCFI26:
	sq $19,48($sp)
$LCFI27:
	sd	$31,88($sp)
$LCFI28:
 #APP
	#
 #NO_APP
	jal	kt__FI80
	por $4,$0,$20
	.set	noreorder
	.set	nomacro
	beq	$21,$0,$L14
	por $16,$0,$2
	.set	macro
	.set	reorder

	jal	kt__FI80
$L14:
	.set	noreorder
	.set	nomacro
	jal	k__Ff
	mov.s	$f12,$f20
	.set	macro
	.set	reorder

	por $2,$0,$16
	lq $17,16($sp)
	lq $16,0($sp)
	lq $18,32($sp)
	lq $19,48($sp)
	lq $20,64($sp)
	ld	$21,80($sp)
	ld	$31,88($sp)
	l.s	$f20,96($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,112
	.set	macro
	.set	reorder

	.end	f5__FI80I80ifi
$LFE5:

	.section .eh_frame,"aw",@progbits
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.byte	0x0
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.align	2
$LECIE1:
	.4byte	$LEFDE1-$LSFDE1
$LSFDE1:
	.4byte	$LSFDE1-__FRAME_BEGIN__
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0xb4
	.byte	0x3
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x5
	.byte	0x40
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0xb5
	.byte	0x2
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI4-$LFB2
	.byte	0xe
	.byte	0x30
	.byte	0x4
	.4byte	$LCFI5-$LCFI4
	.byte	0x90
	.byte	0x6
	.byte	0x5
	.byte	0x6a
	.byte	0x5
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x91
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI7-$LCFI6
	.byte	0x92
	.byte	0x4
	.byte	0x5
	.byte	0x6c
	.byte	0x3
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x5
	.byte	0x40
	.byte	0x1
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI9-$LFB3
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI10-$LCFI9
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI11-$LCFI10
	.byte	0x91
	.byte	0x3
	.byte	0x4
	.4byte	$LCFI12-$LCFI11
	.byte	0x92
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI13-$LCFI12
	.byte	0x5
	.byte	0x40
	.byte	0x1
	.align	2
$LEFDE5:
	.4byte	$LEFDE7-$LSFDE7
$LSFDE7:
	.4byte	$LSFDE7-__FRAME_BEGIN__
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.byte	0x4
	.4byte	$LCFI14-$LFB4
	.byte	0xe
	.byte	0x40
	.byte	0x4
	.4byte	$LCFI15-$LCFI14
	.byte	0x90
	.byte	0x8
	.byte	0x5
	.byte	0x6a
	.byte	0x7
	.byte	0x4
	.4byte	$LCFI16-$LCFI15
	.byte	0x91
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI17-$LCFI16
	.byte	0x92
	.byte	0x6
	.byte	0x5
	.byte	0x6c
	.byte	0x5
	.byte	0x4
	.4byte	$LCFI18-$LCFI17
	.byte	0xb4
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI19-$LCFI18
	.byte	0x5
	.byte	0x40
	.byte	0x3
	.align	2
$LEFDE7:
	.4byte	$LEFDE9-$LSFDE9
$LSFDE9:
	.4byte	$LSFDE9-__FRAME_BEGIN__
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.byte	0x4
	.4byte	$LCFI20-$LFB5
	.byte	0xe
	.byte	0x70
	.byte	0x4
	.4byte	$LCFI21-$LCFI20
	.byte	0x94
	.byte	0x6
	.byte	0x5
	.byte	0x6e
	.byte	0x5
	.byte	0x4
	.4byte	$LCFI22-$LCFI21
	.byte	0x95
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI23-$LCFI22
	.byte	0xb4
	.byte	0x2
	.byte	0x4
	.4byte	$LCFI24-$LCFI23
	.byte	0x90
	.byte	0xe
	.byte	0x5
	.byte	0x6a
	.byte	0xd
	.byte	0x4
	.4byte	$LCFI25-$LCFI24
	.byte	0x91
	.byte	0xc
	.byte	0x5
	.byte	0x6b
	.byte	0xb
	.byte	0x4
	.4byte	$LCFI26-$LCFI25
	.byte	0x92
	.byte	0xa
	.byte	0x5
	.byte	0x6c
	.byte	0x9
	.byte	0x4
	.4byte	$LCFI27-$LCFI26
	.byte	0x93
	.byte	0x8
	.byte	0x5
	.byte	0x6d
	.byte	0x7
	.byte	0x4
	.4byte	$LCFI28-$LCFI27
	.byte	0x5
	.byte	0x40
	.byte	0x3
	.align	2
$LEFDE9:
	.align	0
