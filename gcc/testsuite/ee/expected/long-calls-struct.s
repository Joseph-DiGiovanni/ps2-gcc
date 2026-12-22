	.file	1 "long-calls-struct.ii"
gcc2_compiled.:
__gnu_compiled_cplusplus:
	.text
	.p2align 3
	.globl	f1__Fv
	.file	2 "long-calls-struct.cc"
	.ent	f1__Fv
f1__Fv:
	.frame	$sp,80,$31		# vars= 64, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,80
	lui	$2,%hi(init__FP6matrix) # high
	sd	$31,64($sp)
	addiu	$2,$2,%lo(init__FP6matrix) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$4,$sp
	.set	macro
	.set	reorder

	lui	$2,%hi(det__FG6matrix) # high
	addiu	$2,$2,%lo(det__FG6matrix) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$4,$sp
	.set	macro
	.set	reorder

	ld	$31,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,80
	.set	macro
	.set	reorder

	.end	f1__Fv
	.p2align 3
	.globl	f2__FG6matrixi
	.ent	f2__FG6matrixi
f2__FG6matrixi:
	.frame	$sp,144,$31		# vars= 128, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	sd	$31,128($sp)
	ldl	$2,7($4)
	ldr	$2,0($4)
	ldl	$3,15($4)
	ldr	$3,8($4)
	ldl	$6,23($4)
	ldr	$6,16($4)
	ldl	$7,31($4)
	ldr	$7,24($4)
	sdl	$2,7($sp)
	sdr	$2,0($sp)
	sdl	$3,15($sp)
	sdr	$3,8($sp)
	sdl	$6,23($sp)
	sdr	$6,16($sp)
	sdl	$7,31($sp)
	sdr	$7,24($sp)
	ldl	$2,39($4)
	ldr	$2,32($4)
	ldl	$3,47($4)
	ldr	$3,40($4)
	ldl	$6,55($4)
	ldr	$6,48($4)
	ldl	$7,63($4)
	ldr	$7,56($4)
	sdl	$2,39($sp)
	sdr	$2,32($sp)
	sdl	$3,47($sp)
	sdr	$3,40($sp)
	sdl	$6,55($sp)
	sdr	$6,48($sp)
	sdl	$7,63($sp)
	.set	noreorder
	.set	nomacro
	beq	$5,$0,$L4
	sdr	$7,56($sp)
	.set	macro
	.set	reorder

	lui	$2,%hi(f2__FG6matrixi) # high
	addu	$5,$5,-1
	addiu	$2,$2,%lo(f2__FG6matrixi) # low
	ldl	$8,7($sp)
	ldr	$8,0($sp)
	ldl	$3,15($sp)
	ldr	$3,8($sp)
	ldl	$6,23($sp)
	ldr	$6,16($sp)
	ldl	$7,31($sp)
	ldr	$7,24($sp)
	sdl	$8,71($sp)
	sdr	$8,64($sp)
	sdl	$3,79($sp)
	sdr	$3,72($sp)
	sdl	$6,87($sp)
	sdr	$6,80($sp)
	sdl	$7,95($sp)
	sdr	$7,88($sp)
	ldl	$8,39($sp)
	ldr	$8,32($sp)
	ldl	$3,47($sp)
	ldr	$3,40($sp)
	ldl	$6,55($sp)
	ldr	$6,48($sp)
	ldl	$7,63($sp)
	ldr	$7,56($sp)
	sdl	$8,103($sp)
	sdr	$8,96($sp)
	sdl	$3,111($sp)
	sdr	$3,104($sp)
	sdl	$6,119($sp)
	sdr	$6,112($sp)
	sdl	$7,127($sp)
	sdr	$7,120($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$4,$sp,64
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L7
	ld	$31,128($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L4:
	lw	$2,4($sp)
	ld	$31,128($sp)
$L7:
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f2__FG6matrixi
	.p2align 3
	.globl	f3__Fi
	.ent	f3__Fi
f3__Fi:
	.frame	$sp,96,$31		# vars= 64, regs= 4/0, args= 0, extra= 0
	.mask	0x80010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,96
	lui	$2,%hi(init__FP6matrix) # high
	sd	$16,64($sp)
	addiu	$2,$2,%lo(init__FP6matrix) # low
	move	$16,$4
	sd	$31,80($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$4,$sp
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	beq	$16,$0,$L9
	lui	$2,%hi(det__FG6matrix) # high
	.set	macro
	.set	reorder

	addiu	$2,$2,%lo(det__FG6matrix) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	move	$4,$sp
	.set	macro
	.set	reorder

	lui	$3,%hi(f3__Fi) # high
	addiu	$3,$3,%lo(f3__Fi) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$3
	move	$4,$2
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	b	$L11
	ld	$31,80($sp)
	.set	macro
	.set	reorder

	.p2align 2
$L9:
	li	$2,1			# 0x1
	ld	$31,80($sp)
$L11:
	ld	$16,64($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,96
	.set	macro
	.set	reorder

	.end	f3__Fi
	.p2align 3
	.globl	f4__FG6matrix
	.ent	f4__FG6matrix
f4__FG6matrix:
	.frame	$sp,144,$31		# vars= 128, regs= 2/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,144
	lui	$2,%hi(det__FG6matrix) # high
	sd	$31,128($sp)
	addiu	$2,$2,%lo(det__FG6matrix) # low
	ldl	$3,7($4)
	ldr	$3,0($4)
	ldl	$5,15($4)
	ldr	$5,8($4)
	ldl	$6,23($4)
	ldr	$6,16($4)
	ldl	$7,31($4)
	ldr	$7,24($4)
	sdl	$3,7($sp)
	sdr	$3,0($sp)
	sdl	$5,15($sp)
	sdr	$5,8($sp)
	sdl	$6,23($sp)
	sdr	$6,16($sp)
	sdl	$7,31($sp)
	sdr	$7,24($sp)
	ldl	$3,39($4)
	ldr	$3,32($4)
	ldl	$5,47($4)
	ldr	$5,40($4)
	ldl	$6,55($4)
	ldr	$6,48($4)
	ldl	$7,63($4)
	ldr	$7,56($4)
	sdl	$3,39($sp)
	sdr	$3,32($sp)
	sdl	$5,47($sp)
	sdr	$5,40($sp)
	sdl	$6,55($sp)
	sdr	$6,48($sp)
	sdl	$7,63($sp)
	sdr	$7,56($sp)
	ldl	$3,7($sp)
	ldr	$3,0($sp)
	ldl	$5,15($sp)
	ldr	$5,8($sp)
	ldl	$6,23($sp)
	ldr	$6,16($sp)
	ldl	$7,31($sp)
	ldr	$7,24($sp)
	sdl	$3,71($sp)
	sdr	$3,64($sp)
	sdl	$5,79($sp)
	sdr	$5,72($sp)
	sdl	$6,87($sp)
	sdr	$6,80($sp)
	sdl	$7,95($sp)
	sdr	$7,88($sp)
	ldl	$3,39($sp)
	ldr	$3,32($sp)
	ldl	$5,47($sp)
	ldr	$5,40($sp)
	ldl	$6,55($sp)
	ldr	$6,48($sp)
	ldl	$7,63($sp)
	ldr	$7,56($sp)
	sdl	$3,103($sp)
	sdr	$3,96($sp)
	sdl	$5,111($sp)
	sdr	$5,104($sp)
	sdl	$6,119($sp)
	sdr	$6,112($sp)
	sdl	$7,127($sp)
	sdr	$7,120($sp)
	.set	noreorder
	.set	nomacro
	jal	$31,$2
	addu	$4,$sp,64
	.set	macro
	.set	reorder

	lui	$3,%hi(trace__Fi) # high
	addiu	$3,$3,%lo(trace__Fi) # low
	.set	noreorder
	.set	nomacro
	jal	$31,$3
	move	$4,$2
	.set	macro
	.set	reorder

	ld	$31,128($sp)
	#nop
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$sp,$sp,144
	.set	macro
	.set	reorder

	.end	f4__FG6matrix
