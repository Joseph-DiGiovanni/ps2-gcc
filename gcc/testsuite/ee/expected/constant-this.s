	.file	1 "constant-this.cc"
	.section .mdebug.eabi64
	.previous
	.globl	d
	.data
	.align	3
	.type	d,@object
	.size	d,16
d:
	.space	16
	.text
	.align	2
	.p2align 3,,7
	.globl	main
$LFB1:
	.ent	main
main:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lui	$15,%hi(d+8) # high
	lui	$14,%hi(d+12) # high
	lw	$2,%lo(d+8)($15)
	lw	$15,%lo(d+12)($14)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	main
$LFE1:
	.size	main, .-main
	.align	2
	.p2align 3,,7
$LFB2:
	.ent	_Z41__static_initialization_and_destruction_0ii
_Z41__static_initialization_and_destruction_0ii:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	li	$15,65535			# 0xffff
	.set	noreorder
	.set	nomacro
	bne	$5,$15,$L10
	li	$15,1			# 0x1
	.set	macro
	.set	reorder

	.set	noreorder
	.set	nomacro
	bne	$4,$15,$L10
	li	$14,41			# 0x29
	.set	macro
	.set	reorder

	lui	$15,%hi(d+8) # high
	sw	$14,%lo(d+8)($15)
	li	$13,42			# 0x2a
	lui	$14,%hi(d+12) # high
	lui	$15,%hi(_ZTV1D+8) # high
	sw	$13,%lo(d+12)($14)
	addiu	$15,$15,%lo(_ZTV1D+8) # low
	lui	$14,%hi(d) # high
	sw	$15,%lo(d)($14)
$L10:
	j	$31
	.end	_Z41__static_initialization_and_destruction_0ii
$LFE2:
	.size	_Z41__static_initialization_and_destruction_0ii, .-_Z41__static_initialization_and_destruction_0ii
	.weak	_ZTV1D
	.section	.gnu.linkonce.d._ZTV1D,"aw",@progbits
	.align	3
	.type	_ZTV1D,@object
	.size	_ZTV1D,12
_ZTV1D:
	.word	0
	.word	_ZTI1D
	.word	_ZN1D1gEv
	.section	.gnu.linkonce.t._ZN1D1gEv,"ax",@progbits
	.align	2
	.p2align 3,,7
	.weak	_ZN1D1gEv
$LFB3:
	.ent	_ZN1D1gEv
_ZN1D1gEv:
	.frame	$sp,0,$31		# vars= 0, regs= 0/0, args= 0, extra= 0
	.mask	0x00000000,0
	.fmask	0x00000000,0
	lw	$15,12($4)
	lw	$2,8($4)
	.set	noreorder
	.set	nomacro
	j	$31
	addu	$2,$2,$15
	.set	macro
	.set	reorder

	.end	_ZN1D1gEv
$LFE3:
	.size	_ZN1D1gEv, .-_ZN1D1gEv
	.weak	_ZTI1D
	.section	.gnu.linkonce.d._ZTI1D,"aw",@progbits
	.align	3
	.type	_ZTI1D,@object
	.size	_ZTI1D,64
_ZTI1D:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1D
	.word	9
	.word	2
	.word	_ZTI1B
	.space	4
	.dword	0x402
	.word	_ZTI1C
	.space	4
	.dword	0xc02
	.space	16
	.weak	_ZTS1D
	.section	.gnu.linkonce.s._ZTS1D,"a",@progbits
	.align	3
	.type	_ZTS1D,@object
	.size	_ZTS1D,3
_ZTS1D:
	.ascii	"1D\000"
	.weak	_ZTI1B
	.section	.gnu.linkonce.d._ZTI1B,"aw",@progbits
	.align	3
	.type	_ZTI1B,@object
	.size	_ZTI1B,64
_ZTI1B:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1B
	.word	8
	.word	2
	.word	_ZTI1P
	.space	4
	.dword	0x2
	.word	_ZTI1A
	.space	4
	.dword	0x402
	.space	16
	.weak	_ZTI1C
	.section	.gnu.linkonce.d._ZTI1C,"aw",@progbits
	.align	3
	.type	_ZTI1C,@object
	.size	_ZTI1C,12
_ZTI1C:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS1C
	.word	_ZTI1A
	.weak	_ZTS1B
	.section	.gnu.linkonce.s._ZTS1B,"a",@progbits
	.align	3
	.type	_ZTS1B,@object
	.size	_ZTS1B,3
_ZTS1B:
	.ascii	"1B\000"
	.weak	_ZTS1C
	.section	.gnu.linkonce.s._ZTS1C,"a",@progbits
	.align	3
	.type	_ZTS1C,@object
	.size	_ZTS1C,3
_ZTS1C:
	.ascii	"1C\000"
	.weak	_ZTI1P
	.section	.gnu.linkonce.s._ZTI1P,"aw",@progbits
	.align	3
	.type	_ZTI1P,@object
	.size	_ZTI1P,8
_ZTI1P:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS1P
	.weak	_ZTI1A
	.section	.gnu.linkonce.s._ZTI1A,"aw",@progbits
	.align	3
	.type	_ZTI1A,@object
	.size	_ZTI1A,8
_ZTI1A:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS1A
	.weak	_ZTS1P
	.section	.gnu.linkonce.s._ZTS1P,"a",@progbits
	.align	3
	.type	_ZTS1P,@object
	.size	_ZTS1P,3
_ZTS1P:
	.ascii	"1P\000"
	.weak	_ZTS1A
	.section	.gnu.linkonce.s._ZTS1A,"a",@progbits
	.align	3
	.type	_ZTS1A,@object
	.size	_ZTS1A,3
_ZTS1A:
	.ascii	"1A\000"
	.text
	.align	2
	.p2align 3,,7
$LFB4:
	.ent	_GLOBAL__I_d
_GLOBAL__I_d:
	.frame	$sp,16,$31		# vars= 0, regs= 1/0, args= 0, extra= 0
	.mask	0x80000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,16
$LCFI0:
	li	$4,1			# 0x1
	sd	$31,0($sp)
$LCFI1:
	li	$5,65535			# 0xffff
	ld	$31,0($sp)
	.set	noreorder
	.set	nomacro
	j	_Z41__static_initialization_and_destruction_0ii
	addu	$sp,$sp,16
	.set	macro
	.set	reorder

	.end	_GLOBAL__I_d
$LFE4:
	.size	_GLOBAL__I_d, .-_GLOBAL__I_d
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_d
