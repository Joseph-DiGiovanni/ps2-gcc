	.file	1 "coff-nameless.i"
gcc2_compiled.:
__gnu_compiled_c:
	.text
	.def	.0fake;	.scl	12;	.etype	0x9;	.esize	4;	.endef
	.def	i;	.val	0;	.scl	11;	.etype	0x4;	.endef
	.def	f;	.val	0;	.scl	11;	.etype	0x6;	.endef
	.def	.eos;	.val	4;	.scl	102;	.tag	.0fake;	.esize	4;	.endef
	.def	s;	.scl	10;	.etype	0x8;	.esize	12;	.endef
	.def	u;	.val	0;	.scl	8;	.tag	.0fake;	.esize	4;	.etype	0x9;	.endef
	.def	.1fake;	.val	32;	.scl	18;	.etype	0x4;	.esize	5;	.endef
	.def	j;	.val	37;	.scl	18;	.etype	0x4;	.esize	7;	.endef
	.def	.2fake;	.val	64;	.scl	18;	.etype	0x4;	.esize	0;	.endef
	.def	k;	.val	8;	.scl	8;	.etype	0x4;	.endef
	.def	.eos;	.val	12;	.scl	102;	.tag	s;	.esize	12;	.endef
	.p2align 3
	.def	f;	.val	f;	.scl	2;	.etype	0x21;	.endef
	.globl	f
	.text

	.loc	1 6
	.file	2 "coff-nameless.c"

	.loc	2 6
	.ent	f
f:
	.frame	$fp,64,$31		# vars= 0, regs= 4/0, args= 0, extra= 0
	.mask	0xc0000000,-16
	.fmask	0x00000000,0
$Lb0:
	.begin	$Lb0	1
	.def	a;	.val	0;	.scl	4;	.dim	0;	.esize	4;	.etype	0xd4;	.endef
	subu	$sp,$sp,64
	lui	$5,%hi(v) # high
	sd	$fp,32($sp)
	addiu	$5,$5,%lo(v) # low
	sd	$31,48($sp)
	move	$fp,$sp
	lw	$2,n
	#nop
	sll	$2,$2,5
	srl	$2,$2,3
	addu	$2,$2,15
	srl	$2,$2,4
	sll	$2,$2,4
	subu	$sp,$sp,$2
	.set	noreorder
	.set	nomacro
	jal	g
	move	$4,$sp
	.set	macro
	.set	reorder

	move	$sp,$fp
	ld	$31,48($sp)
	ld	$fp,32($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,64
	.set	macro
	.set	reorder

$Le1:
	.bend	$Le1	1

	.loc	2 6
	.end	f
	.def	v;	.val	v;	.scl	2;	.tag	s;	.esize	12;	.etype	0x8;	.endef

	.comm	v,12,8

	.extern	n, 4
