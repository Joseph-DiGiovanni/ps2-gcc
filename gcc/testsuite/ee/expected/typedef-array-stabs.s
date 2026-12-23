	.file	1 "typedef-array-stabs.cc"
	.section .mdebug.eabi64
	.previous
gcc2_compiled.:
__gnu_compiled_cplusplus:
.stabs "DIR/",100,0,0,$Ltext0
.stabs "typedef-array-stabs.cc",100,0,0,$Ltext0
	.text
$Ltext0:
.stabs "int:t1=r1;-2147483648;2147483647;",128,0,0,0
.stabs "char:t2=r2;0;127;",128,0,0,0
.stabs "long int:t3=@s64;r3;001000000000000000000000;000777777777777777777777;",128,0,0,0
.stabs "unsigned int:t4=r4;000000000000000000000000;000000000000037777777777;",128,0,0,0
.stabs "long unsigned int:t5=@s64;r5;000000000000000000000000;001777777777777777777777;",128,0,0,0
.stabs "long long int:t6=@s64;r6;001000000000000000000000;000777777777777777777777;",128,0,0,0
.stabs "long long unsigned int:t7=@s64;r7;000000000000000000000000;001777777777777777777777;",128,0,0,0
.stabs "short int:t8=@s16;r8;-32768;32767;",128,0,0,0
.stabs "short unsigned int:t9=@s16;r9;0;65535;",128,0,0,0
.stabs "__int128_t:t10=@s128;r10;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
.stabs "__uint128_t:t11=@s128;r11;000000000000000000000000;0377777777777777777777777777777777;",128,0,0,0
.stabs "signed char:t12=@s8;r12;-128;127;",128,0,0,0
.stabs "unsigned char:t13=@s8;r13;0;255;",128,0,0,0
.stabs "bool:t14=@s32;-16;",128,0,0,0
.stabs "float:t15=r1;4;0;",128,0,0,0
.stabs "double:t16=r1;8;0;",128,0,0,0
.stabs "long double:t17=r1;8;0;",128,0,0,0
.stabs "complex int:t18=s8real:1,0,32;imag:1,32,32;;",128,0,0,0
.stabs "complex float:t19=r19;8;0;",128,0,0,0
.stabs "complex double:t20=r20;16;0;",128,0,0,0
.stabs "complex long double:t21=r21;16;0;",128,0,0,0
.stabs "__builtin_va_list:t22=*23=23",128,0,0,0
.stabs "__wchar_t:t24=r24;000000000000000000000000;000000000000037777777777;",128,0,0,0
.stabs "__vtbl_ptr_type:t25=s8__delta:8,0,16;__index:8,16,16;__pfn:22,32,32;__delta2:8,32,16;;",128,0,0,0
.stabs "triple:t26=27=ar28=r28;000000000000000000000000;000000000000037777777777;;0;2;1",128,0,3,0
.stabs "c:T29=s12t:30=27,0,96;operator=::31=##32=&29;:__as__1cRC1c;2A.;c::33=##34=*29;:RC1c;2A.35=##34;:;2A.;;",128,0,0,0
.stabs "c:Tt29",128,0,9,0
	.rdata
.stabs "one:S30",38,0,7,one
	.align	3
	.type	 one,@object
	.size	 one,12
one:
	.word	1
	.word	2
	.word	3
	.globl	two
	.data
.stabs "two:G30",32,0,8,0
	.align	3
	.type	 two,@object
	.size	 two,12
two:
	.space	12
	.globl	three
.stabs "three:G29",32,0,10,0
	.align	3
	.type	 three,@object
	.size	 three,12
three:
	.space	12
