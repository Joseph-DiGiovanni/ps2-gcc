	.file	1 "new-template.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	main
$LFB1:
	.file	2 "new-template.cc"
	.ent	main
main:
	.frame	$sp,64,$31		# vars= 0, regs= 8/0, args= 0, extra= 0
	.mask	0x80070000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,64
$LCFI0:
	sd	$18,32($sp)
$LCFI1:
	sd	$17,16($sp)
$LCFI2:
	sd	$16,0($sp)
$LCFI3:
	sd	$31,48($sp)
$LCFI4:
	jal	__main
	.set	noreorder
	.set	nomacro
	jal	__builtin_new
	li	$4,4			# 0x4
	.set	macro
	.set	reorder

	move	$16,$2
$LEHB38:
	move	$18,$16
	lw	$17,0($16)
	#nop
	sll	$4,$17,2
	.set	noreorder
	.set	nomacro
	jal	__builtin_vec_new
	addu	$4,$4,8
	.set	macro
	.set	reorder

	addu	$4,$17,-1
	addu	$3,$2,8
	.set	noreorder
	.set	nomacro
	beq	$17,$0,$L40
	sw	$17,0($2)
	.set	macro
	.set	reorder

	lui	$2,%hi(_vt$4Elem) # high
	li	$5,-1			# 0xffffffffffffffff
	addiu	$2,$2,%lo(_vt$4Elem) # low
	.p2align 3
$L53:
	sw	$2,0($3)
	addu	$4,$4,-1
	addu	$3,$3,4
	.set	noreorder
	nop
	.set	reorder
	.set	noreorder
	nop
	.set	reorder
	bne	$4,$5,$L53
$L40:
$LEHE38:
	.set	noreorder
	.set	nomacro
	b	$L45
	move	$2,$18
	.set	macro
	.set	reorder

	.p2align 3
$L39:
	jal	__throw
	.p2align 2
$L45:
	.set	noreorder
	.set	nomacro
	b	$L52
	lw	$2,0($2)
	.set	macro
	.set	reorder

$LEHB49:
	.p2align 2
$L38:
	.set	noreorder
	.set	nomacro
	jal	__builtin_delete
	move	$4,$16
	.set	macro
	.set	reorder

	b	$L39
$LEHE49:
	.p2align 2
$L49:
	jal	terminate__Fv
	.p2align 2
$L52:
	ld	$31,48($sp)
	ld	$18,32($sp)
	ld	$17,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

	.end	main
$LFE1:
	.weak	_vt$4Elem
	.rdata
	.align	3
	.type	 _vt$4Elem,@object
	.size	 _vt$4Elem,16
_vt$4Elem:
	.half	0
	.half	0
	.word	__tf4Elem
	.half	0
	.half	0
	.word	_$_4Elem
	.text
	.p2align 3
	.weak	_$_4Elem
$LFB2:
	.ent	_$_4Elem
_$_4Elem:
	.frame	$sp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	lui	$2,%hi(_vt$4Elem) # high
	subu	$sp,$sp,16
$LCFI5:
	addiu	$2,$2,%lo(_vt$4Elem) # low
	sd	$31,0($sp)
$LCFI6:
	andi	$5,$5,0x1
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L5
	sw	$2,0($4)
	.set	macro
	.set	reorder

	jal	__builtin_delete
$L5:
	ld	$31,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_$_4Elem
$LFE2:

	.comm	__ti4Elem,8,8
	.rdata
	.align	3
$LC0:
	.ascii	"4Elem\000"
	.text
	.p2align 3
	.weak	__tf4Elem
$LFB3:
	.ent	__tf4Elem
__tf4Elem:
	.frame	$sp,32,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI7:
	lui	$3,%hi(__ti4Elem) # high
	sd	$16,0($sp)
$LCFI8:
	lw	$2,%lo(__ti4Elem)($3)
	addiu	$16,$3,%lo(__ti4Elem) # low
	.set	noreorder
	.set	nomacro
	bne	$2,$0,$L56
	sd	$31,16($sp)
$LCFI9:
	.set	macro
	.set	reorder

	lui	$5,%hi($LC0) # high
	move	$4,$16
	.set	noreorder
	.set	nomacro
	jal	__rtti_user
	addiu	$5,$5,%lo($LC0) # low
	.set	macro
	.set	reorder

$L56:
	move	$2,$16
	ld	$31,16($sp)
	ld	$16,0($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

	.end	__tf4Elem
$LFE3:
	.section .gcc_except_table,"aw",@progbits
	.align	2
__EXCEPTION_TABLE__:
	.word	$LEHB38
	.word	$LEHE38
	.word	$L38

	.word	$LEHB49
	.word	$LEHE49
	.word	$L49

$LRTH1:
	.word	-1
	.word	-1


	.data
	.align	2
	.globl	_GLOBAL_$F$main
_GLOBAL_$F$main:
__FRAME_BEGIN__:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"eh\000"

	.4byte	__EXCEPTION_TABLE__
	.byte	0x1
	.byte	0x78
	.byte	0x40
	.byte	0xc
	.byte	0x1d
	.byte	0x0
	.byte	0x9
	.byte	0x40
	.byte	0x1f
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
	.byte	0x40
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x92
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x91
	.byte	0x6
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x90
	.byte	0x8
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE1:
	.4byte	$LEFDE3-$LSFDE3
$LSFDE3:
	.4byte	$LSFDE3-__FRAME_BEGIN__
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.byte	0x4
	.4byte	$LCFI5-$LFB2
	.byte	0xe
	.byte	0x10
	.byte	0x4
	.4byte	$LCFI6-$LCFI5
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE3:
	.4byte	$LEFDE5-$LSFDE5
$LSFDE5:
	.4byte	$LSFDE5-__FRAME_BEGIN__
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.byte	0x4
	.4byte	$LCFI7-$LFB3
	.byte	0xe
	.byte	0x20
	.byte	0x4
	.4byte	$LCFI8-$LCFI7
	.byte	0x90
	.byte	0x4
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
	.byte	0x5
	.byte	0x40
	.byte	0x2
	.align	2
$LEFDE5:
	.4byte	0x0
	.align	0
