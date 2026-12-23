	.file	1 "unaligned-pointers.c"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.align	2
	.p2align 3,,7
	.globl	load
	.text
	.ent	load
load:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	j	$31
	.end	load
	.align	2
	.p2align 3,,7
	.globl	load_short
	.text
	.ent	load_short
load_short:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lbu	$2,1($4)
	lbu	$3,0($4)
	dsll	$2,$2,8
	or	$2,$2,$3
	dsll	$2,$2,48
	dsra	$2,$2,48
	andi	$2,$2,0xffff
	sll	$2,$2,16
	.set	noreorder
	.set	nomacro
	j	$31
	sra	$2,$2,16
	.set	macro
	.set	reorder

	.end	load_short
	.align	2
	.p2align 3,,7
	.globl	load_float
	.text
	.ent	load_float
load_float:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($4)
	#nop
	mtc1	$2,$f0
	j	$31
	.end	load_float
	.align	2
	.p2align 3,,7
	.globl	load_long
	.text
	.ent	load_long
load_long:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	uld	$2,0($4)
	j	$31
	.end	load_long
	.align	2
	.p2align 3,,7
	.globl	store
	.text
	.ent	store
store:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	usw	$5,0($4)
	j	$31
	.end	store
	.align	2
	.p2align 3,,7
	.globl	copy
	.text
	.ent	copy
copy:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$2,0($5)
	#nop
	usw	$2,0($4)
	j	$31
	.end	copy
	.align	2
	.p2align 3,,7
	.globl	element
	.text
	.ent	element
element:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,2
	addu	$5,$5,$4
	ulw	$2,0($5)
	j	$31
	.end	element
	.align	2
	.p2align 3,,7
	.globl	member
	.text
	.ent	member
member:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($4)
	.set	macro
	.set	reorder

	.end	member
	.align	2
	.p2align 3,,7
	.globl	set_member
	.text
	.ent	set_member
set_member:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.set	noreorder
	.set	nomacro
	j	$31
	sw	$5,4($4)
	.set	macro
	.set	reorder

	.end	set_member
	.align	2
	.p2align 3,,7
	.globl	member_array
	.text
	.ent	member_array
member_array:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	sll	$5,$5,2
	addu	$4,$4,$5
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,12($4)
	.set	macro
	.set	reorder

	.end	member_array
	.align	2
	.p2align 3,,7
	.globl	next_member
	.text
	.ent	next_member
next_member:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	ulw	$3,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	lw	$2,4($3)
	.set	macro
	.set	reorder

	.end	next_member
