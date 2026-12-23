	.file	1 "short-loops.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	f0
	.text
	.ent	f0
f0:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$7,$6,$L9
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$4,12($4)
	.p2align 3,,7
$L5:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$7,$6,$L5
	movz	$2,$2,$4
	.set	macro
	.set	reorder

$L9:
	j	$31
	.end	f0
	.align	2
	.p2align 3,,7
	.globl	f1
	.text
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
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
	.set	noreorder
	.set	nomacro
	blez	$5,$L24
	move	$2,$0
	.set	macro
	.set	reorder

	move	$2,$5
	addu	$2,$2,-1
	.p2align 3,,7
$L23:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L23
	addu	$2,$2,-1
	.set	macro
	.set	reorder

	move	$2,$5
$L24:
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
	move	$3,$0
	.p2align 3,,7
$L29:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L33
	move	$2,$0
	.set	macro
	.set	reorder

	addu	$3,$3,1
	slt	$2,$3,8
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
	.set	nomacro
	bne	$2,$0,$L29
	move	$2,$3
	.set	macro
	.set	reorder

$L33:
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
	.p2align 3,,7
$L38:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L38
	move	$2,$0
	.set	macro
	.set	reorder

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
	.p2align 3,,7
$L43:
	sw	$0,4($4)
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
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L43
	addu	$4,$4,4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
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
	lw	$2,e
	#nop
	bltz	$2,$L53
	move	$3,$2
	.p2align 3,,7
$L48:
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
	.set	noreorder
	nop
	.set	reorder
	bgez	$3,$L48
$L53:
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
	lw	$7,0($7)
$L66:
	.set	noreorder
	.set	nomacro
	blez	$5,$L59
	move	$3,$0
	.set	macro
	.set	reorder

	lw	$2,e
	#nop
	bne	$2,$0,$L59
	move	$4,$0
	addu	$3,$3,1
	.p2align 3,,7
$L67:
	slt	$2,$3,$5
	beq	$2,$0,$L59
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L67
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L59:
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L66
	move	$2,$0
	.set	macro
	.set	reorder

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
	move	$2,$0
	xor	$2,$2,$5
	.p2align 3,,7
$L73:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L73
	xor	$2,$2,$5
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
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
	.set	noreorder
	.set	nomacro
	beql	$5,$0,$L76
	sw	$0,0($7)
	.set	macro
	.set	reorder

$L76:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f9
	.align	2
	.p2align 3,,7
	.globl	f10
	.text
	.ent	f10
f10:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$3,0($7)
	move	$4,$0
	.p2align 3,,7
$L84:
	addu	$4,$4,$3
	sw	$4,e
	lw	$2,0($7)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L84
	move	$3,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f10
	.align	2
	.p2align 3,,7
	.globl	f11
	.text
	.ent	f11
f11:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	beq	$5,$6,$L99
	move	$2,$0
	.set	macro
	.set	reorder

	slt	$8,$5,0
	.p2align 3,,7
$L88:
	.set	noreorder
	.set	nomacro
	beql	$8,$0,$L100
	lw	$2,0($4)
	.set	macro
	.set	reorder

	lw	$3,4($4)
	#nop
	.set	noreorder
	.set	nomacro
	bltz	$3,$L99
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,0($4)
$L100:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L86
	move	$3,$0
	.set	macro
	.set	reorder

	move	$7,$0
	addu	$3,$3,1
	.p2align 3,,7
$L101:
	slt	$2,$3,4
	beq	$2,$0,$L86
	.set	noreorder
	.set	nomacro
	beql	$7,$0,$L101
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L86:
	.set	noreorder
	.set	nomacro
	bne	$5,$6,$L88
	move	$2,$0
	.set	macro
	.set	reorder

$L99:
	j	$31
	.end	f11
	.align	2
	.p2align 3,,7
	.globl	f12
	.text
	.ent	f12
f12:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$4,$0
	.set	noreorder
	.set	nomacro
	beq	$6,$4,$L109
	move	$2,$0
	.set	macro
	.set	reorder

	slt	$3,$0,$6
	.p2align 3,,7
$L105:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L109
	move	$2,$0
	.set	macro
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$6,$L105
$L109:
	j	$31
	.end	f12
	.align	2
	.p2align 3,,7
	.globl	f13
	.text
	.ent	f13
f13:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,e
	#nop
	.set	noreorder
	.set	nomacro
	beql	$2,$6,$L117
	move	$2,$0
	.set	macro
	.set	reorder

	move	$4,$2
	slt	$3,$0,$6
	.p2align 3,,7
$L113:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L117
	move	$2,$0
	.set	macro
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$6,$L113
$L117:
	j	$31
	.end	f13
	.align	2
	.p2align 3,,7
	.globl	f14
	.text
	.ent	f14
f14:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L120
	move	$3,$0
	.set	macro
	.set	reorder

	addu	$3,$3,1
	.p2align 3,,7
$L125:
	slt	$2,$3,8
	beq	$2,$0,$L120
	.set	noreorder
	.set	nomacro
	beql	$6,$0,$L125
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L120:
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f14
	.align	2
	.p2align 3,,7
	.globl	f15
	.text
	.ent	f15
f15:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f15
	.align	2
	.p2align 3,,7
	.globl	f16
	.text
	.ent	f16
f16:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,e
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$6,$L155
	move	$7,$0
	.set	macro
	.set	reorder

	lw	$5,12($4)
	.p2align 3,,7
$L152:
	.set	noreorder
	.set	nomacro
	beq	$7,$5,$L156
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$2,8($4)
	#nop
	sw	$2,4($4)
	lw	$3,e
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$3,$6,$L152
$L155:
	move	$2,$0
$L156:
	j	$31
	.end	f16
	.align	2
	.p2align 3,,7
	.globl	f17
	.text
	.ent	f17
f17:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L164
	move	$4,$0
	.set	macro
	.set	reorder

	sw	$4,0($7)
	.p2align 3,,7
$L165:
	addu	$7,$7,4
	move	$2,$4
	addu	$4,$4,1
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L166
	slt	$3,$4,$5
	.set	macro
	.set	reorder

	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$3,$0,$L165
	sw	$4,0($7)
	.set	macro
	.set	reorder

$L164:
	move	$2,$0
$L166:
	j	$31
	.end	f17
	.align	2
	.p2align 3,,7
	.globl	f18
	.text
	.ent	f18
f18:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$0,e
	.set	noreorder
	.set	nomacro
	j	$31
	li	$2,8			# 0x8
	.set	macro
	.set	reorder

	.end	f18
	.align	2
	.p2align 3,,7
	.globl	f19
	.text
	.ent	f19
f19:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,4($4)
	move	$5,$0
	slt	$6,$0,$2
	.p2align 3,,7
$L195:
	lw	$2,0($7)
	#nop
	sw	$2,8($4)
	lw	$3,e
	#nop
	xor	$2,$5,$3
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L195
	movn	$5,$2,$6
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	f19
	.align	2
	.p2align 3,,7
	.globl	f20
	.text
	.ent	f20
f20:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L198
	move	$3,$0
	.set	macro
	.set	reorder

	lw	$2,e
	#nop
	bne	$2,$0,$L198
	.p2align 3,,7
$L201:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	beq	$6,$0,$L201
	addu	$3,$3,1
	.set	macro
	.set	reorder

	sw	$0,e
$L198:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	f20
	.align	2
	.p2align 3,,7
	.globl	f21
	.text
	.ent	f21
f21:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$4,0($4)
	.p2align 3,,7
$L208:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L208
	lw	$2,e
	.set	macro
	.set	reorder

	j	$31
	.end	f21
	.align	2
	.p2align 3,,7
	.globl	f22
	.text
	.ent	f22
f22:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L215
	move	$3,$0
	.set	macro
	.set	reorder

	addu	$3,$3,2
	.p2align 3,,7
$L216:
	slt	$2,$3,$5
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
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L216
	addu	$3,$3,2
	.set	macro
	.set	reorder

$L215:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	f22
	.align	2
	.p2align 3,,7
	.globl	f23
	.text
	.ent	f23
f23:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L227
	move	$3,$0
	.set	macro
	.set	reorder

	lw	$4,0($4)
	#nop
	slt	$7,$6,$4
	.p2align 3,,7
$L221:
	.set	noreorder
	.set	nomacro
	bne	$7,$0,$L229
	move	$2,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	blez	$4,$L228
	addu	$3,$3,1
	.set	macro
	.set	reorder

	beq	$6,$0,$L229
$L228:
	slt	$2,$3,$5
	bne	$2,$0,$L221
$L227:
	move	$2,$3
$L229:
	j	$31
	.end	f23
	.align	2
	.p2align 3,,7
	.globl	f24
	.text
	.ent	f24
f24:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$0
	.p2align 3,,7
$L234:
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L233
	sw	$0,4($4)
	.set	macro
	.set	reorder

	lw	$3,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$5,$L239
	move	$2,$0
	.set	macro
	.set	reorder

$L233:
	addu	$5,$5,1
	slt	$2,$5,8
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L234
	move	$2,$5
	.set	macro
	.set	reorder

$L239:
	j	$31
	.end	f24
	.align	2
	.p2align 3,,7
	.globl	f25
	.text
	.ent	f25
f25:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,7			# 0x7
	addu	$2,$2,-1
	.p2align 3,,7
$L254:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bgezl	$2,$L254
	addu	$2,$2,-1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f25
	.align	2
	.p2align 3,,7
	.globl	f26
	.text
	.ent	f26
f26:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$5,12($4)
	.set	noreorder
	.set	nomacro
	b	$L264
	move	$3,$0
	.set	macro
	.set	reorder

	.p2align 3,,7
$L258:
$L265:
	slt	$2,$3,8
	beq	$2,$0,$L257
	sw	$5,12($4)
$L264:
	lw	$2,0($7)
	#nop
	.set	noreorder
	.set	nomacro
	bnel	$2,$3,$L265
	addu	$3,$3,1
	.set	macro
	.set	reorder

	lw	$2,e
	#nop
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L258
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L257:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f26
	.align	2
	.p2align 3,,7
	.globl	f27
	.text
	.ent	f27
f27:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$4,3			# 0x3
	.p2align 3,,7
$L275:
$L279:
	.set	noreorder
	.set	nomacro
	beq	$6,$4,$L280
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L277
	lw	$3,0($7)
	.set	macro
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$3,$0,$L279
	li	$4,3			# 0x3
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L278
	lw	$2,e
	.set	macro
	.set	reorder

	.p2align 3,,7
$L277:
	#nop
	lw	$2,e
$L278:
	xor	$3,$6,$3
	movz	$2,$0,$3
	sw	$2,e
	lw	$3,0($7)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L275
	move	$2,$0
	.set	macro
	.set	reorder

$L280:
	j	$31
	.end	f27
	.align	2
	.p2align 3,,7
	.globl	f28
	.text
	.ent	f28
f28:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,e
	.p2align 3,,7
$L286:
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
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L286
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f28
	.align	2
	.p2align 3,,7
	.globl	f29
	.text
	.ent	f29
f29:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L289
	move	$6,$0
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L298
	sw	$0,e
	.set	macro
	.set	reorder

	.p2align 3,,7
$L292:
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L299
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$3,e
	addu	$6,$6,1
	slt	$2,$6,$5
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L289
	sw	$3,12($4)
	.set	macro
	.set	reorder

	sw	$0,e
$L298:
	lw	$2,8($4)
	#nop
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L292
	lw	$3,0($7)
	.set	macro
	.set	reorder

$L289:
	move	$2,$0
$L299:
	j	$31
	.end	f29
	.align	2
	.p2align 3,,7
	.globl	f30
	.text
	.ent	f30
f30:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$4,$0
	move	$9,$0
	.set	noreorder
	.set	nomacro
	beq	$6,$4,$L302
	move	$8,$0
	.set	macro
	.set	reorder

	lw	$2,0($7)
	#nop
	slt	$2,$4,$2
	movn	$4,$5,$2
	.p2align 3,,7
$L305:
	.set	noreorder
	.set	nomacro
	bltz	$5,$L310
	li	$2,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$9,$6,$L302
	xor	$3,$4,$5
	.set	macro
	.set	reorder

	lw	$2,0($7)
	#nop
	slt	$2,$8,$2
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
	.set	nomacro
	b	$L305
	movn	$4,$3,$2
	.set	macro
	.set	reorder

	.p2align 3,,7
$L302:
	move	$2,$4
$L310:
	j	$31
	.end	f30
	.align	2
	.p2align 3,,7
	.globl	f31
	.text
	.ent	f31
f31:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f31
	.align	2
	.p2align 3,,7
	.globl	f32
	.text
	.ent	f32
f32:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	blez	$5,$L325
	addu	$5,$5,-1
	.p2align 3,,7
$L326:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L326
	addu	$5,$5,-1
	.set	macro
	.set	reorder

$L325:
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f32
	.align	2
	.p2align 3,,7
	.globl	f33
	.text
	.ent	f33
f33:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L338
	move	$2,$0
	.set	macro
	.set	reorder

	.p2align 3,,7
$L331:
	addu	$2,$2,-1
	sw	$0,4($4)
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
	.set	nomacro
	bne	$2,$0,$L331
	addu	$4,$4,16
	.set	macro
	.set	reorder

$L338:
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f33
	.align	2
	.p2align 3,,7
	.globl	f34
	.text
	.ent	f34
f34:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3,,7
$L349:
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
	.set	noreorder
	nop
	.set	reorder
	b	$L349
	.end	f34
	.align	2
	.p2align 3,,7
	.globl	f35
	.text
	.ent	f35
f35:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$2,7			# 0x7
	addu	$2,$2,-1
	.p2align 3,,7
$L360:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bgezl	$2,$L360
	addu	$2,$2,-1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f35
	.align	2
	.p2align 3,,7
	.globl	f36
	.text
	.ent	f36
f36:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.p2align 3,,7
$L365:
	sw	$0,0($7)
	addu	$7,$7,4
	lw	$2,e
	#nop
	sw	$2,0($7)
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$5,$0,$L365
	addu	$7,$7,4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f36
	.align	2
	.p2align 3,,7
	.globl	f37
	.text
	.ent	f37
f37:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f37
	.align	2
	.p2align 3,,7
	.globl	f38
	.text
	.ent	f38
f38:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sw	$0,e
	lw	$2,12($4)
	.p2align 3,,7
$L382:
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
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$0,$L382
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f38
	.align	2
	.p2align 3,,7
	.globl	f39
	.text
	.ent	f39
f39:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	beq	$6,$2,$L390
	addu	$2,$2,$5
	.p2align 3,,7
$L389:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$6,$L389
	addu	$2,$2,$5
	.set	macro
	.set	reorder

$L390:
	j	$31
	.end	f39
	.align	2
	.p2align 3,,7
	.globl	f40
	.text
	.ent	f40
f40:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	slt	$6,$5,3
	li	$8,3			# 0x3
	.p2align 3,,7
$L392:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L398
	move	$2,$0
	.set	macro
	.set	reorder

	lw	$3,4($4)
	lw	$2,0($7)
	#nop
	slt	$2,$2,$3
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$2,$0,$L392
	.set	noreorder
	.set	nomacro
	beq	$5,$8,$L392
	move	$2,$5
	.set	macro
	.set	reorder

$L398:
	j	$31
	.end	f40
	.align	2
	.p2align 3,,7
	.globl	f41
	.text
	.ent	f41
f41:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f41
	.align	2
	.p2align 3,,7
	.globl	f42
	.text
	.ent	f42
f42:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
$L412:
	lw	$2,0($7)
$L413:
	.set	noreorder
	.set	nomacro
	beq	$2,$6,$L411
	addu	$4,$4,4
	.set	macro
	.set	reorder

	sw	$5,4($4)
	lw	$2,e
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	beql	$2,$6,$L412
	sw	$6,0($4)
	.set	macro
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
	.set	noreorder
	.set	nomacro
	b	$L413
	lw	$2,0($7)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L411:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f42
	.align	2
	.p2align 3,,7
	.globl	f43
	.text
	.ent	f43
f43:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	blez	$5,$L420
	addu	$5,$5,-1
	.p2align 3,,7
$L421:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$5,$0,$L421
	addu	$5,$5,-1
	.set	macro
	.set	reorder

$L420:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f43
	.align	2
	.p2align 3,,7
	.globl	f44
	.text
	.ent	f44
f44:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L429
	move	$3,$0
	.set	macro
	.set	reorder

	.p2align 3,,7
$L426:
	.set	noreorder
	.set	nomacro
	bgezl	$5,$L427
	addu	$3,$3,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($4)
	.set	macro
	.set	reorder

	.p2align 3,,7
$L427:
	#nop
	slt	$2,$3,$5
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L426
	sw	$6,12($4)
	.set	macro
	.set	reorder

$L429:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	f44
	.align	2
	.p2align 3,,7
	.globl	f45
	.text
	.ent	f45
f45:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$3,$0
	.p2align 3,,7
$L434:
	sw	$3,0($4)
	addu	$3,$3,1
	slt	$2,$3,8
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L434
	lw	$5,e
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	f45
	.align	2
	.p2align 3,,7
	.globl	f46
	.text
	.ent	f46
f46:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	#nop
	beq	$7,$6,$L443
	.p2align 3,,7
$L441:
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
	.set	noreorder
	nop
	.set	reorder
	bne	$7,$6,$L441
$L443:
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f46
	.align	2
	.p2align 3,,7
	.globl	f47
	.text
	.ent	f47
f47:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,e
	.set	noreorder
	.set	nomacro
	b	$L451
	move	$3,$0
	.set	macro
	.set	reorder

	.p2align 3,,7
$L447:
	addu	$3,$3,1
	slt	$2,$3,8
	beq	$2,$0,$L446
	lw	$2,e
$L451:
	sw	$2,0($7)
	lw	$2,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$2,$0,$L447
	addu	$7,$7,4
	.set	macro
	.set	reorder

$L446:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f47
	.align	2
	.p2align 3,,7
	.globl	f48
	.text
	.ent	f48
f48:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$5,$0
	move	$4,$5
	addu	$5,$5,$4
	.p2align 3,,7
$L467:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L455
	move	$3,$0
	.set	macro
	.set	reorder

	addu	$3,$3,1
	.p2align 3,,7
$L466:
	slt	$2,$3,4
	.set	noreorder
	.set	nomacro
	beql	$2,$0,$L465
	addu	$4,$4,1
	.set	macro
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	beql	$6,$0,$L466
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L455:
	addu	$4,$4,1
$L465:
	slt	$2,$4,8
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L467
	addu	$5,$5,$4
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$5
	.set	macro
	.set	reorder

	.end	f48
	.align	2
	.p2align 3,,7
	.globl	f49
	.text
	.ent	f49
f49:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L476
	move	$2,$0
	.set	macro
	.set	reorder

	move	$2,$5
	addu	$2,$2,-1
	.p2align 3,,7
$L475:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bnel	$2,$0,$L475
	addu	$2,$2,-1
	.set	macro
	.set	reorder

	move	$2,$5
$L476:
	j	$31
	.end	f49
	.align	2
	.p2align 3,,7
	.globl	f50
	.text
	.ent	f50
f50:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.end	f50
	.align	2
	.p2align 3,,7
	.globl	f51
	.text
	.ent	f51
f51:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$4,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	beq	$4,$6,$L490
	move	$7,$0
	.set	macro
	.set	reorder

	li	$3,3			# 0x3
	.p2align 3,,7
$L486:
	bne	$5,$6,$L484
	.set	noreorder
	.set	nomacro
	bne	$7,$3,$L491
	move	$2,$0
	.set	macro
	.set	reorder

$L484:
	bne	$4,$6,$L486
$L490:
	move	$2,$0
$L491:
	j	$31
	.end	f51
	.align	2
	.p2align 3,,7
	.globl	f52
	.text
	.ent	f52
f52:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$7,0($7)
	#nop
	move	$6,$7
	.p2align 3,,7
$L493:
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	blez	$5,$L493
	move	$3,$0
	.set	macro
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
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L493
	move	$4,$7
	.set	macro
	.set	reorder

	addu	$3,$3,1
	.p2align 3,,7
$L502:
	slt	$2,$3,$5
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	beq	$2,$0,$L493
	.set	noreorder
	.set	nomacro
	beql	$4,$0,$L502
	addu	$3,$3,1
	.set	macro
	.set	reorder

	b	$L493
	.end	f52
	.align	2
	.p2align 3,,7
	.globl	f53
	.text
	.ent	f53
f53:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$8,e
	move	$6,$4
	move	$7,$0
	slt	$5,$0,$7
	.p2align 3,,7
$L510:
	addu	$7,$7,1
	addu	$4,$6,4
	movn	$6,$4,$5
	lw	$3,12($6)
	#nop
	.set	noreorder
	.set	nomacro
	bltz	$3,$L511
	move	$2,$0
	.set	macro
	.set	reorder

	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	.set	nomacro
	bne	$8,$0,$L510
	slt	$5,$0,$7
	.set	macro
	.set	reorder

$L511:
	j	$31
	.end	f53
	.align	2
	.p2align 3,,7
	.globl	f54
	.text
	.ent	f54
f54:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,e
	#nop
	beq	$2,$6,$L517
	.p2align 3,,7
$L515:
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
	.set	noreorder
	nop
	.set	reorder
	bne	$2,$6,$L515
$L517:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f54
	.align	2
	.p2align 3,,7
	.globl	f55
	.text
	.ent	f55
f55:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$3,$0
	.p2align 3,,7
$L529:
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L522
	lw	$2,e
	.set	macro
	.set	reorder

	#nop
	beq	$2,$0,$L523
	sw	$6,0($7)
	.set	noreorder
	.set	nomacro
	b	$L521
	addu	$7,$7,4
	.set	macro
	.set	reorder

	.p2align 3,,7
$L523:
	beq	$3,$0,$L525
	.set	noreorder
	.set	nomacro
	b	$L521
	addu	$7,$7,8
	.set	macro
	.set	reorder

	.p2align 3,,7
$L525:
	.set	noreorder
	.set	nomacro
	bnel	$5,$6,$L530
	lw	$2,0($7)
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$6
	.set	macro
	.set	reorder

	.p2align 3,,7
$L522:
	addu	$3,$3,$6
$L521:
	lw	$2,0($7)
$L530:
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L529
	move	$2,$0
	.set	macro
	.set	reorder

	j	$31
	.end	f55
	.align	2
	.p2align 3,,7
	.globl	f56
	.text
	.ent	f56
f56:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	blez	$5,$L543
	move	$3,$0
	.set	macro
	.set	reorder

	li	$7,3			# 0x3
	.p2align 3,,7
$L535:
	.set	noreorder
	.set	nomacro
	bne	$6,$0,$L534
	sw	$6,4($4)
	.set	macro
	.set	reorder

	lw	$2,8($4)
	#nop
	.set	noreorder
	.set	nomacro
	beql	$2,$7,$L544
	addu	$3,$3,1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,e
	.set	macro
	.set	reorder

	.p2align 3,,7
$L534:
	addu	$3,$3,1
$L544:
	slt	$2,$3,$5
	bne	$2,$0,$L535
$L543:
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder

	.end	f56
	.align	2
	.p2align 3,,7
	.globl	f57
	.text
	.ent	f57
f57:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	.set	noreorder
	.set	nomacro
	blez	$5,$L551
	move	$3,$0
	.set	macro
	.set	reorder

	move	$3,$5
	.p2align 3,,7
$L549:
	addu	$3,$3,-1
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
	.set	noreorder
	.set	nomacro
	bne	$3,$0,$L549
	addu	$2,$2,$5
	.set	macro
	.set	reorder

	move	$3,$5
$L551:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$3
	.set	macro
	.set	reorder

	.end	f57
	.align	2
	.p2align 3,,7
	.globl	f58
	.text
	.ent	f58
f58:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	move	$2,$0
	.p2align 3,,7
$L556:
	sw	$2,0($7)
	addu	$2,$2,1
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
	.set	nomacro
	bne	$2,$0,$L556
	addu	$7,$7,12
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$0
	.set	macro
	.set	reorder

	.end	f58

	.extern	e, 4
