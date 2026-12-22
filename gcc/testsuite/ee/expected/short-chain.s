	.file	1 "short-chain.i"
gcc2_compiled.:
__gnu_compiled_c:
	.rdata
	.align	3
$LC0:
	.ascii	"a string of thirty characters.\000"
	.text
	.p2align 3
	.globl	f1
	.file	2 "short-chain.c"
	.ent	f1
f1:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(p) # high
	lui	$4,%hi($LC0) # high
	lw	$3,%lo(p)($2)
	#nop
	addiu	$7,$4,%lo($LC0)
	ldl	$2,7($7)
	ldr	$2,0($7)
	ldl	$5,15($7)
	ldr	$5,8($7)
	ldl	$6,23($7)
	ldr	$6,16($7)
	sdl	$2,11($3)
	sdr	$2,4($3)
	sdl	$5,19($3)
	sdr	$5,12($3)
	sdl	$6,27($3)
	sdr	$6,20($3)
	lwl	$2,27($7)
	lwr	$2,24($7)
	lb	$5,28($7)
	lb	$6,29($7)
	swl	$2,31($3)
	swr	$2,28($3)
	sb	$5,32($3)
	sb	$6,33($3)
	lb	$2,30($7)
	sb	$2,34($3)
	j	$31
	.end	f1
	.p2align 3
	.globl	f2
	.ent	f2
f2:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi(p) # high
	lui	$4,%hi($LC0) # high
	lw	$3,%lo(p)($2)
	#nop
	addiu	$7,$4,%lo($LC0)
	ldl	$2,7($7)
	ldr	$2,0($7)
	ldl	$5,15($7)
	ldr	$5,8($7)
	ldl	$6,23($7)
	ldr	$6,16($7)
	sdl	$2,47($3)
	sdr	$2,40($3)
	sdl	$5,55($3)
	sdr	$5,48($3)
	sdl	$6,63($3)
	sdr	$6,56($3)
	lw	$2,24($7)
	lh	$5,28($7)
	lb	$6,30($7)
	sw	$2,64($3)
	sh	$5,68($3)
	sb	$6,70($3)
	j	$31
	.end	f2
	.p2align 3
	.globl	f3
	.ent	f3
f3:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$2,%hi($LC0) # high
	addiu	$7,$2,%lo($LC0)
	ldl	$3,7($7)
	ldr	$3,0($7)
	ldl	$5,15($7)
	ldr	$5,8($7)
	ldl	$6,23($7)
	ldr	$6,16($7)
	sdl	$3,11($4)
	sdr	$3,4($4)
	sdl	$5,19($4)
	sdr	$5,12($4)
	sdl	$6,27($4)
	sdr	$6,20($4)
	lwl	$3,27($7)
	lwr	$3,24($7)
	lb	$5,28($7)
	lb	$6,29($7)
	swl	$3,31($4)
	swr	$3,28($4)
	sb	$5,32($4)
	sb	$6,33($4)
	lb	$3,30($7)
	sb	$3,34($4)
	j	$31
	.end	f3
	.p2align 3
	.globl	f4
	.ent	f4
f4:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	dli	$3,0xfffffffffffffffe		# -2
	andi	$5,$5,0x1
	and	$2,$4,$3
	.set	noreorder
	.set	nomacro
	j	$31
	or	$2,$2,$5
	.set	macro
	.set	reorder

	.end	f4

	.comm	p,4,4
