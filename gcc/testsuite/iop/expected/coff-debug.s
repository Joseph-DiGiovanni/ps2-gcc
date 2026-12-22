	.file	1 "coff-debug.c"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.def	.0fake;	.scl	12;	.etype	0x9;	.esize	4;	.endef
	.def	f;	.val	0;	.scl	11;	.etype	0x6;	.endef
	.def	c;	.val	0;	.scl	11;	.dim	4;	.esize	4;	.etype	0x32;	.endef
	.def	.eos;	.val	4;	.scl	102;	.tag	.0fake;	.esize	4;	.endef
	.def	node;	.scl	10;	.etype	0x8;	.esize	16;	.endef
	.def	next;	.val	0;	.scl	8;	.tag	node;	.esize	16;	.etype	0x18;	.endef
	.def	key;	.val	4;	.scl	8;	.etype	0x4;	.endef
	.def	bits;	.val	64;	.scl	18;	.etype	0xe;	.esize	5;	.endef
	.def	more;	.val	69;	.scl	18;	.etype	0xe;	.esize	11;	.endef
	.def	u;	.val	12;	.scl	8;	.tag	.0fake;	.esize	4;	.etype	0x9;	.endef
	.def	.eos;	.val	16;	.scl	102;	.tag	node;	.esize	16;	.endef
	.def	node;	.scl	13;	.tag	node;	.esize	16;	.etype	0x8;	.endef
	.def	color;	.scl	15;	.etype	0xa;	.esize	4;	.endef
	.def	red;	.val	0;	.scl	16;	.etype	0xb;	.endef
	.def	green;	.val	5;	.scl	16;	.etype	0xb;	.endef
	.def	blue;	.val	6;	.scl	16;	.etype	0xb;	.endef
	.def	.eos;	.val	4;	.scl	102;	.tag	color;	.esize	4;	.endef
	.globl	count
	.data
	.align	2
count:
	.word	3
	.globl	pi
	.rdata
	.align	3
pi:
	.word	0x00000000		# 3.5
	.word	0x400c0000
	.text
	.align	2
	.def	walk;	.val	walk;	.scl	3;	.etype	0x24;	.endef

	.loc	1 4

	.loc	1 4
	.ent	walk
walk:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	.def	n;	.val	4;	.scl	17;	.tag	node;	.esize	16;	.etype	0x18;	.endef
	.def	key;	.val	5;	.scl	17;	.etype	0x4;	.endef
	.def	c;	.val	6;	.scl	17;	.tag	color;	.esize	4;	.etype	0xa;	.endef
$Lb0:
	.begin	$Lb0	1
	.def	i;	.val	3;	.scl	4;	.etype	0x4;	.endef
$Lb1:
	.begin	$Lb1	1
	.def	inner;	.val	5;	.scl	4;	.etype	0x4;	.endef
	move	$3,$0
	.set	noreorder
	.set	nomacro
	beq	$4,$0,$L3
	addu	$5,$5,$6
	.set	macro
	.set	reorder

$L4:
	lw	$2,4($4)
	#nop
	beq	$2,$5,$L3
	lw	$4,0($4)
	#nop
	.set	noreorder
	.set	nomacro
	bne	$4,$0,$L4
	addu	$3,$3,1
	.set	macro
	.set	reorder

$L3:
$Le2:
	.bend	$Le2	1
$Le3:
	.bend	$Le3	1
	.set	noreorder
	.set	nomacro
	j	$31
	move	$2,$3
	.set	macro
	.set	reorder


	.loc	1 4
	.end	walk

	.lcomm	calls.4,4
	.align	2
	.def	find;	.val	find;	.scl	2;	.etype	0x24;	.endef
	.globl	find

	.loc	1 5

	.loc	1 5
	.ent	find
find:
	.frame	$sp,24,$31		# vars= 0, regs= 1/0, args= 16, extra= 0
	.mask	0x80000000,-8
	.fmask	0x00000000,0
	.def	key;	.val	4;	.scl	17;	.etype	0x4;	.endef
$Lb4:
	.begin	$Lb4	1
	.def	calls;	.val	calls.4;	.scl	3;	.etype	0x4;	.endef
$Le5:
	.bend	$Le5	1
	subu	$sp,$sp,24
	move	$5,$4
	lw	$2,calls.4
	lw	$4,head
	sw	$31,16($sp)
	addu	$2,$2,1
	sw	$2,calls.4
	.set	noreorder
	.set	nomacro
	jal	walk
	li	$6,6			# 0x00000006
	.set	macro
	.set	reorder

	lw	$31,16($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,24
	.set	macro
	.set	reorder


	.loc	1 5
	.end	find
	.def	head;	.val	head;	.scl	3;	.tag	node;	.esize	16;	.etype	0x18;	.endef

	.lcomm	head,4
	.def	count;	.val	count;	.scl	2;	.etype	0x4;	.endef
	.def	pi;	.val	pi;	.scl	2;	.etype	0x7;	.endef
