	.section .mdebug.eabi64
	.previous
	.file 1 "dwarf2-varargs.c"
	.section	.debug_abbrev,"",@progbits
$Ldebug_abbrev0:
	.section	.debug_info,"",@progbits
$Ldebug_info0:
	.section	.debug_line,"",@progbits
$Ldebug_line0:
	.text
$Ltext0:
	.align	2
	.p2align 3,,7
	.globl	f
$LFB1:
	.loc 1 6 0
	.ent	f
f:
	.frame	$sp,80,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0x80010000,-72
	.fmask	0x00000000,0
	subu	$sp,$sp,80
$LCFI0:
	sd	$16,0($sp)
$LCFI1:
	sd	$5,24($sp)
	move	$16,$4
	sd	$31,8($sp)
$LCFI2:
	sd	$6,32($sp)
	sd	$7,40($sp)
	sd	$8,48($sp)
	sd	$9,56($sp)
	sd	$10,64($sp)
	sd	$11,72($sp)
	.loc 1 11 0
$LBB2:
	.set	noreorder
	.set	nomacro
	jal	g
	lw	$4,24($sp)
	.set	macro
	.set	reorder

	.loc 1 12 0
	addu	$2,$2,$16
	.loc 1 13 0
$LBE2:
	ld	$31,8($sp)
	ld	$16,0($sp)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f
$LFE1:
	.size	f, .-f
	.section	.debug_frame,"",@progbits
$Lframe0:
	.4byte	$LECIE0-$LSCIE0
$LSCIE0:
	.4byte	0xffffffff
	.byte	0x1
	.ascii	"\000"
	.uleb128 0x1
	.sleb128 4
	.byte	0x1f
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x0
	.align	2
$LECIE0:
$LSFDE0:
	.4byte	$LEFDE0-$LASFDE0
$LASFDE0:
	.4byte	$Lframe0
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.uleb128 0x50
	.byte	0x4
	.4byte	$LCFI1-$LCFI0
	.byte	0x11
	.uleb128 0x10
	.sleb128 -20
	.byte	0x4
	.4byte	$LCFI2-$LCFI1
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -18
	.align	2
$LEFDE0:
	.align	0
	.text
$Letext0:
	.section	.debug_info
	.4byte	0x6a
	.2byte	0x2
	.4byte	$Ldebug_abbrev0
	.byte	0x4
	.uleb128 0x1
	.4byte	$Ldebug_line0
	.4byte	$Letext0
	.4byte	$Ltext0
	.4byte	$LC0
	.4byte	$LC1
	.4byte	$LC2
	.byte	0x1
	.uleb128 0x2
	.4byte	0x64
	.byte	0x1
	.ascii	"f\000"
	.byte	0x1
	.byte	0x6
	.byte	0x1
	.4byte	0x64
	.4byte	$LFB1
	.4byte	$LFE1
	.4byte	$LSFDE0
	.byte	0x1
	.byte	0x6d
	.uleb128 0x3
	.ascii	"a\000"
	.byte	0x1
	.byte	0x5
	.4byte	0x64
	.byte	0x1
	.byte	0x60
	.uleb128 0x4
	.uleb128 0x5
	.ascii	"ap\000"
	.byte	0x1
	.byte	0x7
	.4byte	0x6b
	.uleb128 0x6
	.ascii	"r\000"
	.byte	0x1
	.byte	0x8
	.4byte	0x64
	.byte	0x1
	.byte	0x52
	.byte	0x0
	.uleb128 0x7
	.ascii	"int\000"
	.byte	0x4
	.byte	0x5
	.uleb128 0x8
	.byte	0x4
	.byte	0x0
	.section	.debug_abbrev
	.uleb128 0x1
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x10
	.uleb128 0x6
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x1b
	.uleb128 0xe
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.byte	0x0
	.byte	0x0
	.uleb128 0x2
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x1
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0xc
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0xc
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x1
	.uleb128 0x2001
	.uleb128 0x6
	.uleb128 0x40
	.uleb128 0xa
	.byte	0x0
	.byte	0x0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0x0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0x0
	.byte	0x0
	.uleb128 0x4
	.uleb128 0x18
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.uleb128 0x5
	.uleb128 0x34
	.byte	0x0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0x0
	.byte	0x0
	.uleb128 0x6
	.uleb128 0x34
	.byte	0x0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0xa
	.byte	0x0
	.byte	0x0
	.uleb128 0x7
	.uleb128 0x24
	.byte	0x0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.byte	0x0
	.byte	0x0
	.uleb128 0x8
	.uleb128 0xf
	.byte	0x0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0x0
	.byte	0x0
	.byte	0x0
	.section	.debug_pubnames,"",@progbits
	.4byte	0x14
	.2byte	0x2
	.4byte	$Ldebug_info0
	.4byte	0x6e
	.4byte	0x25
	.ascii	"f\000"
	.4byte	0x0
	.section	.debug_aranges,"",@progbits
	.4byte	0x1c
	.2byte	0x2
	.4byte	$Ldebug_info0
	.byte	0x4
	.byte	0x0
	.2byte	0x0
	.2byte	0x0
	.4byte	$Ltext0
	.4byte	$Letext0-$Ltext0
	.4byte	0x0
	.4byte	0x0
	.section	.debug_str,"MS",@progbits,1
$LC0:
	.ascii	"dwarf2-varargs.c\000"
$LC2:
	.ascii	"GNU C 3.2-ee-030926 -g\000"
