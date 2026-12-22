	.file	1 "wide-literals.i"
gcc2_compiled.:
__gnu_compiled_c:
	.globl	a
	.data
	.align	3
	.type	 a,@object
a:
	.dword	0x7fffffffffffffff
	.dword	0x8000000000000000
	.dword	0x8000000000000000
	.dword	0xffffffffffffffff
	.dword	0x0
	.dword	0xabcdef0123456789
	.dword	0xffffffffffffffff
	.size	 a,56
	.globl	sizes
	.align	3
	.type	 sizes,@object
sizes:
	.word	8
	.word	16
	.word	16
	.word	8
	.size	 sizes,16
	.globl	t
	.align	4
	.type	 t,@object
	.size	 t,16
t:
	.octa	0x123456789abcdef0123456789
	.globl	u
	.align	4
	.type	 u,@object
	.size	 u,16
u:
	.octa	0xffffffffffffffff
