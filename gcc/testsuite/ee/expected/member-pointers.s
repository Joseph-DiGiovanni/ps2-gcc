	.file	1 "member-pointers.cc"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z4callP1SP1A
$LFB1:
	.ent	_Z4callP1SP1A
_Z4callP1SP1A:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	move	$13,$4
	sd	$31,0($sp)
$LCFI1:
	lw	$4,8($5)
	sra	$14,$4,1
	andi	$15,$4,0x1
	andi	$15,$15,0x00ff
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L2
	addu	$14,$13,$14
	.set	macro
	.set	reorder

	lw	$15,4($5)
	lw	$14,0($14)
	srl	$15,$15,2
	sll	$15,$15,2
	addu	$15,$15,$14
	lw	$14,0($15)
$L3:
	sra	$4,$4,1
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	$31,$14
	addu	$4,$13,$4
	.set	macro
	.set	reorder

	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

$L2:
	.set	noreorder
	.set	nomacro
	b	$L3
	lw	$14,4($5)
	.set	macro
	.set	reorder

	.end	_Z4callP1SP1A
$LFE1:
	.size	_Z4callP1SP1A, .-_Z4callP1SP1A
	.align	2
	.p2align 3,,7
	.globl	_Z5call2P1SMS_FvPvE
$LFB2:
	.ent	_Z5call2P1SMS_FvPvE
_Z5call2P1SMS_FvPvE:
	.frame	$sp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI2:
	move	$13,$4
	sd	$5,0($sp)
	sd	$31,16($sp)
$LCFI3:
	lw	$4,4($sp)
	sra	$14,$4,1
	andi	$15,$4,0x1
	andi	$15,$15,0x00ff
	.set	noreorder
	.set	nomacro
	beq	$15,$0,$L5
	addu	$14,$13,$14
	.set	macro
	.set	reorder

	lw	$15,0($sp)
	lw	$14,0($14)
	srl	$15,$15,2
	sll	$15,$15,2
	addu	$15,$15,$14
	lw	$14,0($15)
$L6:
	sra	$4,$4,1
	move	$5,$0
	.set	noreorder
	.set	nomacro
	jal	$31,$14
	addu	$4,$13,$4
	.set	macro
	.set	reorder

	ld	$31,16($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,32
	.set	macro
	.set	reorder

$L5:
	.set	noreorder
	.set	nomacro
	b	$L6
	lw	$14,0($sp)
	.set	macro
	.set	reorder

	.end	_Z5call2P1SMS_FvPvE
$LFE2:
	.size	_Z5call2P1SMS_FvPvE, .-_Z5call2P1SMS_FvPvE
	.globl	q
	.sdata
	.align	3
	.type	q,@object
	.size	q,8
q:
	.word	_ZN1S1gEPv
	.word	0
	.globl	r
	.align	3
	.type	r,@object
	.size	r,8
r:
	.word	0
	.word	1
	.align	3
$LC0:
	.word	0
	.word	1
	.text
	.align	2
	.p2align 3,,7
	.globl	_Z4makev
$LFB3:
	.ent	_Z4makev
_Z4makev:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi($LC0) # high
	move	$2,$4
	addiu	$14,$15,%lo($LC0) # low
	lw	$13,%lo($LC0)($15)
	lw	$12,4($14)
	sw	$13,0($4)
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$12,4($4)
	.set	macro
	.set	reorder

	.end	_Z4makev
$LFE3:
	.size	_Z4makev, .-_Z4makev
	.section	.eh_frame,"aw",@progbits
$Lframe1:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"zP\000"
	.uleb128 0x1
	.sleb128 4
	.byte	0x1f
	.uleb128 0x5
	.byte	0x0
	.4byte	__gxx_personality_v0
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x0
	.align	2
$LECIE1:
$LSFDE1:
	.4byte	$LEFDE1-$LASFDE1
$LASFDE1:
	.4byte	$LASFDE1-$Lframe1
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.uleb128 0x10
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.align	2
$LEFDE1:
$LSFDE3:
	.4byte	$LEFDE3-$LASFDE3
$LASFDE3:
	.4byte	$LASFDE3-$Lframe1
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI2-$LFB2
	.byte	0xe
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI3-$LCFI2
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.align	2
$LEFDE3:
	.align	0
