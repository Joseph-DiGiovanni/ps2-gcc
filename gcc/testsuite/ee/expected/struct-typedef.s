	.file	1 "struct-typedef.cc"
	.section .mdebug.eabi64
	.previous
	.stabs	"DIR/",100,0,0,$Ltext0
	.stabs	"struct-typedef.cc",100,0,0,$Ltext0
	.text
$Ltext0:
	.stabs	"gcc2_compiled.",60,0,0,0
	.stabs	"int:t1=r1;-2147483648;2147483647;",128,0,0,0
	.stabs	"char:t2=r2;0;127;",128,0,0,0
	.stabs	"long int:t3=@s64;r3;001000000000000000000000;000777777777777777777777;",128,0,0,0
	.stabs	"unsigned int:t4=r4;000000000000000000000000;000000000000037777777777;",128,0,0,0
	.stabs	"long unsigned int:t5=@s64;r5;000000000000000000000000;001777777777777777777777;",128,0,0,0
	.stabs	"long long int:t6=@s64;r6;001000000000000000000000;000777777777777777777777;",128,0,0,0
	.stabs	"long long unsigned int:t7=@s64;r7;000000000000000000000000;001777777777777777777777;",128,0,0,0
	.stabs	"short int:t8=@s16;r8;-32768;32767;",128,0,0,0
	.stabs	"short unsigned int:t9=@s16;r9;0;65535;",128,0,0,0
	.stabs	"signed char:t10=@s8;r10;-128;127;",128,0,0,0
	.stabs	"unsigned char:t11=@s8;r11;0;255;",128,0,0,0
	.stabs	"__int128_t:t12=@s128;r12;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
	.stabs	"__uint128_t:t13=@s128;r13;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
	.stabs	"float:t14=r1;4;0;",128,0,0,0
	.stabs	"double:t15=r1;8;0;",128,0,0,0
	.stabs	"long double:t16=r1;8;0;",128,0,0,0
	.stabs	"complex int:t17=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
	.stabs	"complex float:t18=r18;8;0;",128,0,0,0
	.stabs	"complex double:t19=r19;16;0;",128,0,0,0
	.stabs	"complex long double:t20=r20;16;0;",128,0,0,0
	.stabs	"wchar_t:t21=r21;-2147483648;2147483647;",128,0,0,0
	.stabs	"__builtin_va_list:t22=*23=23",128,0,0,0
	.stabs	"bool:t24=@s8;-16;",128,0,0,0
	.stabs	"__vtbl_ptr_type:t25=*26=f1",128,0,0,0
	.stabs	"DL:Tt27=s8a:1,0,32;b:1,32,32;operator=::28=#27,29=&27,30=*27,31=&32=k27,23;:_ZN2DLaSERKS_;2A.;__base_ctor::33=#27,23,30,31,23;:_ZN2DLC2ERKS_;2A.;__comp_ctor::33:_ZN2DLC1ERKS_;2A.;__base_ctor::34=#27,23,30,23;:_ZN2DLC2Ev;2A.;__comp_ctor::34:_ZN2DLC1Ev;2A.;;",128,0,3,0
	.stabs	"DL:t35=27",128,0,3,0
	.stabs	"P:Tt36=s4q:1,0,32;operator=::37=#36,38=&36,39=*36,40=&41=k36,23;:_ZN1PaSERKS_;2A.;__base_ctor::42=#36,23,39,40,23;:_ZN1PC2ERKS_;2A.;__comp_ctor::42:_ZN1PC1ERKS_;2A.;__base_ctor::43=#36,23,39,23;:_ZN1PC2Ev;2A.;__comp_ctor::43:_ZN1PC1Ev;2A.;;",128,0,4,0
	.stabs	"P:t44=36",128,0,5,0
	.stabs	"DL2:t45=35",128,0,6,0
	.globl	x
	.sdata
	.align	3
	.type	x,@object
	.size	x,8
x:
	.space	8
	.globl	y
	.align	3
	.type	y,@object
	.size	y,4
y:
	.space	4
	.globl	w
	.align	3
	.type	w,@object
	.size	w,8
w:
	.space	8
	.stabs	"x:G35",32,0,7,0
	.stabs	"y:G44",32,0,8,0
	.stabs	"w:G45",32,0,9,0
