	.file	1 "multiline-strings-2.c"
	.section .mdebug.eabi64
	.previous
	.sdata
	.align	3
$LC0:
	.ascii	"one\n"
	.ascii	"two\000"
	.globl	a
	.align	2
	.type	a,@object
	.size	a,4
a:
	.word	$LC0
