	.file	1 "trapv.c"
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
	move	$2,$5
	add	$2,$4,$2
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
	move	$2,$5
	sub	$2,$4,$2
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
	move	$2,$5
	mult	$2,$4,$2
	pmfhl.lw	$3
	tne	$2,$3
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
	move	$2,$4
	sub	$2,$0,$2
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
	move	$2,$4
	.set	noreorder
	bltzl	$2,1f
	sub	$2,$0,$2
1:
	.set	reorder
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
	move	$2,$4
	.set	noreorder
	bltzl	$2,1f
	sub	$2,$0,$2
1:
	.set	reorder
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
	move	$2,$4
	add	$2,$2,1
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
	move	$2,$4
	add	$2,$2,-1
	j	$31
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
	li	$2,65536			# 0x10000
	ori	$2,$2,0x86a0
	add	$2,$4,$2
	j	$31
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
	li	$2,4294836224			# 0xfffe0000
	ori	$2,$2,0x7960
	add	$2,$4,$2
	j	$31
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
	li	$2,4			# 0x4
	mult	$2,$4,$2
	pmfhl.lw	$3
	tne	$2,$3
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
	li	$2,7			# 0x7
	mult	$2,$4,$2
	pmfhl.lw	$3
	tne	$2,$3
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
	li	$3,7			# 0x7
	div	$0,$4,$3
	.set	noreorder
	beql	$3,$0,1f
	break	7
1:
	.set	reorder
	mflo	$2
	#nop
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
	slt	$5,$4,0
	addu	$6,$4,3
	move	$2,$4
	li	$3,4			# 0x4
	movn	$2,$6,$5
	sra	$2,$2,2
	mult	$2,$2,$3
	pmfhl.lw	$5
	tne	$2,$5
	.set	noreorder
	.set	nomacro
	j	$31
	subu	$2,$4,$2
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
	move	$2,$4
	add	$4,$4,1
	j	$31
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
	lw	$2,0($4)
	#nop
	add	$2,$2,1
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,0($4)
	.set	macro
	.set	reorder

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
	sll	$5,$5,2
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,0($5)
	.set	macro
	.set	reorder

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
	sll	$5,$5,2
	addu	$5,$5,$4
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($5)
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
	lw	$3,12($4)
	#nop
	add	$3,$3,5
	lw	$2,16($4)
	sw	$3,12($4)
	add	$2,$2,-6
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$2,16($4)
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
	dadd	$2,$4,$5
	j	$31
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
	dsub	$2,$4,$5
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
	pextlw	$3,$4,$4            
	pextlw	$6,$5,$5            
	psravw	$3,$3,$0		
	psravw	$6,$6,$0		
	pmultuw	$2,$3,$6           
	mtsah	$0,4			
	qfsrv	$3,$3,$3             
	pmultuw	$3,$3,$6           
	dsrl32	$7,$2,0             
	qfsrv	$6,$0,$2		
	daddu	$3,$3,$7             
	dsrl32	$7,$3,0             
	daddu	$6,$6,$7             
	pextlw	$7,$0,$3		
	qfsrv	$3,$0,$3		
	daddu	$3,$3,$7             
	dsrl32	$7,$3,0             
	daddu	$6,$6,$7                          
	pextlw	$2,$3,$2            
	dsra32	$7,$4,31            
	dsra32	$3,$5,31            
	and	$7,$7,$5               
	and	$3,$3,$4               
	dsubu	$6,$6,$7             
	dsra32	$7,$2,31            
	dsubu	$6,$6,$3             
	tne	$6,$7
	j	$31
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
	dsub	$2,$0,$4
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
	.set	noreorder
	bgez	$4,1f
	move	$2,$4
	dsub	$2,$0,$2
1:
	.set	reorder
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
	.set	noreorder
	bgez	$4,1f
	move	$2,$4
	dsub	$2,$0,$2
1:
	.set	reorder
	j	$31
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
	dadd	$2,$4,1
	j	$31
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
	dli	$2,0x186a0		# 100000
	dadd	$2,$4,$2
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
	dli	$2,0xfffffffffffe7960		# -100000
	dadd	$2,$4,$2
	j	$31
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
	sll	$2,$4,16
	sll	$5,$5,16
	sra	$2,$2,16
	sra	$5,$5,16
	add	$2,$2,$5
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,16
	.set	macro
	.set	reorder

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
	sll	$2,$4,24
	sll	$5,$5,24
	sra	$2,$2,24
	sra	$5,$5,24
	sub	$2,$2,$5
	sll	$2,$2,24
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,24
	.set	macro
	.set	reorder

	.end	f30
