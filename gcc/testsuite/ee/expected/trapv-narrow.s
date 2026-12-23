	.file	1 "trapv-narrow.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	subtract_constants
	.text
	.ent	subtract_constants
subtract_constants:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$2,0($4)
	li	$5,32769			# 0x8001
	li	$6,-32768			# 0xffffffffffff8000
	dli	$7,0x8000		# 32768
	add	$2,$2,$5
	lh	$3,16($4)
	sw	$2,0($4)
	sub	$3,$3,$6
	ld	$5,8($4)
	sll	$2,$3,16
	sh	$3,16($4)
	sra	$2,$2,16
	dadd	$5,$5,$7
	sd	$5,8($4)
	add	$2,$2,32767
	.set	noreorder
	.set	nomacro
	j	$31
	sh	$2,16($4)
	.set	macro
	.set	reorder

	.end	subtract_constants
	.align	2
	.p2align 3,,7
	.globl	subtract_from_constants
	.text
	.ent	subtract_from_constants
subtract_from_constants:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$2,$5,16
	sll	$3,$5,24
	sra	$2,$2,16
	sra	$3,$3,24
	sub	$2,$0,$2
	li	$6,1024			# 0x400
	sh	$2,16($4)
	sub	$3,$0,$3
	sb	$3,18($4)
	sub	$6,$6,$5
	ld	$3,16($4)
	andi	$6,$6,0x1ff
	dli	$5,0xfffffe00ffffffff		# -2194728288257
	ld	$2,8($4)
	dsll	$6,$6,32
	and	$3,$3,$5
	or	$3,$3,$6
	sd	$3,16($4)
	dsub	$2,$0,$2
	.set	noreorder
	.set	nomacro
	j	$31
	sd	$2,8($4)
	.set	macro
	.set	reorder

	.end	subtract_from_constants
	.align	2
	.p2align 3,,7
	.globl	square_and_double
	.text
	.ent	square_and_double
square_and_double:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	mult	$3,$4,$4
	move	$2,$5
	add	$2,$2,$2
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$3,$2
	.set	macro
	.set	reorder

	.end	square_and_double
	.align	2
	.p2align 3,,7
	.globl	products
	.text
	.ent	products
products:
	.frame	$sp,48,$31		# vars= 0, regs= 5/0, args= 0, extra= 0
	.mask	0x800f0000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
	li	$2,-1			# 0xffffffffffffffff
	sd	$16,0($sp)
	move	$16,$6
	sd	$17,8($sp)
	move	$17,$4
	sd	$18,16($sp)
	move	$18,$5
	sd	$19,24($sp)
	dli	$4,0x1		# 1
	sd	$31,32($sp)
	add	$16,$16,-1
	.set	noreorder
	.set	nomacro
	beq	$16,$2,$L10
	li	$19,-1			# 0xffffffffffffffff
	.set	macro
	.set	reorder

	.p2align 3,,7
$L8:
	jal	el
	move	$3,$16
	pextlw	$5,$2,$2            
	pextlw	$6,$17,$17            
	psravw	$5,$5,$0		
	psravw	$6,$6,$0		
	pmultuw	$4,$5,$6           
	mtsah	$0,4			
	qfsrv	$5,$5,$5             
	pmultuw	$5,$5,$6           
	dsrl32	$7,$4,0             
	qfsrv	$6,$0,$4		
	daddu	$5,$5,$7             
	dsrl32	$7,$5,0             
	daddu	$6,$6,$7             
	pextlw	$7,$0,$5		
	qfsrv	$5,$0,$5		
	daddu	$5,$5,$7             
	dsrl32	$7,$5,0             
	daddu	$6,$6,$7                          
	pextlw	$4,$5,$4            
	dsra32	$7,$2,31            
	dsra32	$5,$17,31            
	and	$7,$7,$17               
	and	$5,$5,$2               
	dsubu	$6,$6,$7             
	dsra32	$7,$4,31            
	dsubu	$6,$6,$5             
	tne	$6,$7
	pextlw	$4,$18,$18            
	pextlw	$5,$3,$3            
	psravw	$4,$4,$0		
	psravw	$5,$5,$0		
	pmultuw	$2,$4,$5           
	mtsah	$0,4			
	qfsrv	$4,$4,$4             
	pmultuw	$4,$4,$5           
	dsrl32	$6,$2,0             
	qfsrv	$5,$0,$2		
	daddu	$4,$4,$6             
	dsrl32	$6,$4,0             
	daddu	$5,$5,$6             
	pextlw	$6,$0,$4		
	qfsrv	$4,$0,$4		
	daddu	$4,$4,$6             
	dsrl32	$6,$4,0             
	daddu	$5,$5,$6                          
	pextlw	$2,$4,$2            
	dsra32	$6,$18,31            
	dsra32	$4,$3,31            
	and	$6,$6,$3               
	and	$4,$4,$18               
	dsubu	$5,$5,$6             
	dsra32	$6,$2,31            
	dsubu	$5,$5,$4             
	tne	$5,$6
	dsub	$4,$4,$2
	add	$16,$16,-1
	bne	$16,$19,$L8
$L10:
	pextlw	$5,$4,$4            
	pextlw	$6,$17,$17            
	psravw	$5,$5,$0		
	psravw	$6,$6,$0		
	pmultuw	$2,$5,$6           
	mtsah	$0,4			
	qfsrv	$5,$5,$5             
	pmultuw	$5,$5,$6           
	dsrl32	$7,$2,0             
	qfsrv	$6,$0,$2		
	daddu	$5,$5,$7             
	dsrl32	$7,$5,0             
	daddu	$6,$6,$7             
	pextlw	$7,$0,$5		
	qfsrv	$5,$0,$5		
	daddu	$5,$5,$7             
	dsrl32	$7,$5,0             
	daddu	$6,$6,$7                          
	pextlw	$2,$5,$2            
	dsra32	$7,$4,31            
	dsra32	$5,$17,31            
	and	$7,$7,$17               
	and	$5,$5,$4               
	dsubu	$6,$6,$7             
	dsra32	$7,$2,31            
	dsubu	$6,$6,$5             
	tne	$6,$7
	ld	$16,0($sp)
	ld	$17,8($sp)
	ld	$18,16($sp)
	ld	$19,24($sp)
	ld	$31,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,48
	.set	macro
	.set	reorder

	.end	products
