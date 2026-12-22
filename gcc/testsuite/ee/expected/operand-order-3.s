	.file	1 "operand-order-3.cc"
	.section .mdebug.eabi64
	.previous
	.section	.gnu.linkonce.t._ZN4userIiE2f1Ev,"ax",@progbits
	.align	2
	.weak	_ZN4userIiE2f1Ev
$LFB1:
	.ent	_ZN4userIiE2f1Ev
_ZN4userIiE2f1Ev:
	.frame	$fp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI0:
	sd	$16,16($sp)
$LCFI1:
	sd	$fp,24($sp)
$LCFI2:
	sd	$31,32($sp)
$LCFI3:
	move	$fp,$sp
$LCFI4:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN5itemsIiEclEv
	sb	$2,6($fp)
	addu	$16,$fp,6
	addu	$15,$fp,5
	move	$4,$15
	jal	_ZN5valueIiEclEv
	sw	$2,8($fp)
	move	$4,$16
	lw	$5,8($fp)
	jal	_ZN4itemIiEaSE3any
	move	$sp,$fp
	ld	$16,16($sp)
	ld	$fp,24($sp)
	ld	$31,32($sp)
	addu	$sp,$sp,48
	j	$31
	.end	_ZN4userIiE2f1Ev
$LFE1:
	.size	_ZN4userIiE2f1Ev, .-_ZN4userIiE2f1Ev
	.section	.gnu.linkonce.t._ZN4userIiE2f2Ev,"ax",@progbits
	.align	2
	.weak	_ZN4userIiE2f2Ev
$LFB2:
	.ent	_ZN4userIiE2f2Ev
_ZN4userIiE2f2Ev:
	.frame	$fp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI5:
	sd	$16,16($sp)
$LCFI6:
	sd	$fp,24($sp)
$LCFI7:
	sd	$31,32($sp)
$LCFI8:
	move	$fp,$sp
$LCFI9:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN5itemsIsEclEv
	sb	$2,6($fp)
	addu	$16,$fp,6
	addu	$15,$fp,5
	move	$4,$15
	jal	_ZN5indexIsEclEv
	move	$15,$2
	move	$4,$16
	move	$5,$15
	jal	_ZN4itemIsEixEi
	move	$15,$2
	move	$2,$15
	move	$sp,$fp
	ld	$16,16($sp)
	ld	$fp,24($sp)
	ld	$31,32($sp)
	addu	$sp,$sp,48
	j	$31
	.end	_ZN4userIiE2f2Ev
$LFE2:
	.size	_ZN4userIiE2f2Ev, .-_ZN4userIiE2f2Ev
	.section	.gnu.linkonce.t._ZN4userIiE2f3Ev,"ax",@progbits
	.align	2
	.weak	_ZN4userIiE2f3Ev
$LFB3:
	.ent	_ZN4userIiE2f3Ev
_ZN4userIiE2f3Ev:
	.frame	$fp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI10:
	sd	$16,16($sp)
$LCFI11:
	sd	$fp,24($sp)
$LCFI12:
	sd	$31,32($sp)
$LCFI13:
	move	$fp,$sp
$LCFI14:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN5itemsIcEclEv
	sb	$2,6($fp)
	addu	$16,$fp,6
	addu	$15,$fp,5
	move	$4,$15
	jal	_ZN5indexIcEclEv
	move	$15,$2
	move	$4,$16
	move	$5,$15
	jal	_ZN4itemIcE1hEi
	move	$sp,$fp
	ld	$16,16($sp)
	ld	$fp,24($sp)
	ld	$31,32($sp)
	addu	$sp,$sp,48
	j	$31
	.end	_ZN4userIiE2f3Ev
$LFE3:
	.size	_ZN4userIiE2f3Ev, .-_ZN4userIiE2f3Ev
	.section	.gnu.linkonce.t._ZN4userIiE2f4Ev,"ax",@progbits
	.align	2
	.weak	_ZN4userIiE2f4Ev
$LFB4:
	.ent	_ZN4userIiE2f4Ev
_ZN4userIiE2f4Ev:
	.frame	$fp,48,$31		# vars= 16, regs= 3/0, args= 0, extra= 0
	.mask	0xc0010000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,48
$LCFI15:
	sd	$16,16($sp)
$LCFI16:
	sd	$fp,24($sp)
$LCFI17:
	sd	$31,32($sp)
$LCFI18:
	move	$fp,$sp
$LCFI19:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN7pointerIlEclEv
	move	$16,$2
	addu	$15,$fp,5
	move	$4,$15
	jal	_ZN5indexIlEclEv
	move	$15,$2
	move	$4,$16
	move	$5,$15
	jal	_ZN4itemIlE1hEi
	move	$sp,$fp
	ld	$16,16($sp)
	ld	$fp,24($sp)
	ld	$31,32($sp)
	addu	$sp,$sp,48
	j	$31
	.end	_ZN4userIiE2f4Ev
$LFE4:
	.size	_ZN4userIiE2f4Ev, .-_ZN4userIiE2f4Ev
	.section	.gnu.linkonce.t._ZN5itemsIiEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5itemsIiEclEv
$LFB5:
	.ent	_ZN5itemsIiEclEv
_ZN5itemsIiEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI20:
	sd	$fp,16($sp)
$LCFI21:
	sd	$31,24($sp)
$LCFI22:
	move	$fp,$sp
$LCFI23:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN4itemIiEC1Ev
	lbu	$15,4($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5itemsIiEclEv
$LFE5:
	.size	_ZN5itemsIiEclEv, .-_ZN5itemsIiEclEv
	.section	.gnu.linkonce.t._ZN5valueIiEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5valueIiEclEv
$LFB6:
	.ent	_ZN5valueIiEclEv
_ZN5valueIiEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI24:
	sd	$fp,16($sp)
$LCFI25:
	move	$fp,$sp
$LCFI26:
	sw	$4,0($fp)
	sw	$0,4($fp)
	lw	$15,4($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5valueIiEclEv
$LFE6:
	.size	_ZN5valueIiEclEv, .-_ZN5valueIiEclEv
	.section	.gnu.linkonce.t._ZN4itemIiEaSE3any,"ax",@progbits
	.align	2
	.weak	_ZN4itemIiEaSE3any
$LFB7:
	.ent	_ZN4itemIiEaSE3any
_ZN4itemIiEaSE3any:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI27:
	sd	$fp,16($sp)
$LCFI28:
	move	$fp,$sp
$LCFI29:
	sw	$4,0($fp)
	sw	$5,4($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIiEaSE3any
$LFE7:
	.size	_ZN4itemIiEaSE3any, .-_ZN4itemIiEaSE3any
	.section	.gnu.linkonce.t._ZN5itemsIsEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5itemsIsEclEv
$LFB8:
	.ent	_ZN5itemsIsEclEv
_ZN5itemsIsEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI30:
	sd	$fp,16($sp)
$LCFI31:
	sd	$31,24($sp)
$LCFI32:
	move	$fp,$sp
$LCFI33:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN4itemIsEC1Ev
	lbu	$15,4($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5itemsIsEclEv
$LFE8:
	.size	_ZN5itemsIsEclEv, .-_ZN5itemsIsEclEv
	.section	.gnu.linkonce.t._ZN5indexIsEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5indexIsEclEv
$LFB9:
	.ent	_ZN5indexIsEclEv
_ZN5indexIsEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI34:
	sd	$fp,16($sp)
$LCFI35:
	move	$fp,$sp
$LCFI36:
	sw	$4,0($fp)
	li	$15,2			# 0x2
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5indexIsEclEv
$LFE9:
	.size	_ZN5indexIsEclEv, .-_ZN5indexIsEclEv
	.section	.gnu.linkonce.t._ZN4itemIsEixEi,"ax",@progbits
	.align	2
	.weak	_ZN4itemIsEixEi
$LFB10:
	.ent	_ZN4itemIsEixEi
_ZN4itemIsEixEi:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI37:
	sd	$fp,16($sp)
$LCFI38:
	move	$fp,$sp
$LCFI39:
	sw	$4,0($fp)
	sw	$5,4($fp)
	li	$15,1			# 0x1
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIsEixEi
$LFE10:
	.size	_ZN4itemIsEixEi, .-_ZN4itemIsEixEi
	.section	.gnu.linkonce.t._ZN5itemsIcEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5itemsIcEclEv
$LFB11:
	.ent	_ZN5itemsIcEclEv
_ZN5itemsIcEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI40:
	sd	$fp,16($sp)
$LCFI41:
	sd	$31,24($sp)
$LCFI42:
	move	$fp,$sp
$LCFI43:
	sw	$4,0($fp)
	addu	$15,$fp,4
	move	$4,$15
	jal	_ZN4itemIcEC1Ev
	lbu	$15,4($fp)
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	ld	$31,24($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5itemsIcEclEv
$LFE11:
	.size	_ZN5itemsIcEclEv, .-_ZN5itemsIcEclEv
	.section	.gnu.linkonce.t._ZN5indexIcEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5indexIcEclEv
$LFB12:
	.ent	_ZN5indexIcEclEv
_ZN5indexIcEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI44:
	sd	$fp,16($sp)
$LCFI45:
	move	$fp,$sp
$LCFI46:
	sw	$4,0($fp)
	li	$15,2			# 0x2
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5indexIcEclEv
$LFE12:
	.size	_ZN5indexIcEclEv, .-_ZN5indexIcEclEv
	.section	.gnu.linkonce.t._ZN4itemIcE1hEi,"ax",@progbits
	.align	2
	.weak	_ZN4itemIcE1hEi
$LFB13:
	.ent	_ZN4itemIcE1hEi
_ZN4itemIcE1hEi:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI47:
	sd	$fp,16($sp)
$LCFI48:
	move	$fp,$sp
$LCFI49:
	sw	$4,0($fp)
	sw	$5,4($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIcE1hEi
$LFE13:
	.size	_ZN4itemIcE1hEi, .-_ZN4itemIcE1hEi
	.section	.gnu.linkonce.t._ZN7pointerIlEclEv,"ax",@progbits
	.align	2
	.weak	_ZN7pointerIlEclEv
$LFB14:
	.ent	_ZN7pointerIlEclEv
_ZN7pointerIlEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI50:
	sd	$fp,16($sp)
$LCFI51:
	move	$fp,$sp
$LCFI52:
	sw	$4,0($fp)
	move	$15,$0
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN7pointerIlEclEv
$LFE14:
	.size	_ZN7pointerIlEclEv, .-_ZN7pointerIlEclEv
	.section	.gnu.linkonce.t._ZN5indexIlEclEv,"ax",@progbits
	.align	2
	.weak	_ZN5indexIlEclEv
$LFB15:
	.ent	_ZN5indexIlEclEv
_ZN5indexIlEclEv:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI53:
	sd	$fp,16($sp)
$LCFI54:
	move	$fp,$sp
$LCFI55:
	sw	$4,0($fp)
	li	$15,2			# 0x2
	move	$2,$15
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN5indexIlEclEv
$LFE15:
	.size	_ZN5indexIlEclEv, .-_ZN5indexIlEclEv
	.section	.gnu.linkonce.t._ZN4itemIlE1hEi,"ax",@progbits
	.align	2
	.weak	_ZN4itemIlE1hEi
$LFB16:
	.ent	_ZN4itemIlE1hEi
_ZN4itemIlE1hEi:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI56:
	sd	$fp,16($sp)
$LCFI57:
	move	$fp,$sp
$LCFI58:
	sw	$4,0($fp)
	sw	$5,4($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIlE1hEi
$LFE16:
	.size	_ZN4itemIlE1hEi, .-_ZN4itemIlE1hEi
	.section	.gnu.linkonce.t._ZN4itemIiEC1Ev,"ax",@progbits
	.align	2
	.weak	_ZN4itemIiEC1Ev
$LFB17:
	.ent	_ZN4itemIiEC1Ev
_ZN4itemIiEC1Ev:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI59:
	sd	$fp,16($sp)
$LCFI60:
	move	$fp,$sp
$LCFI61:
	sw	$4,0($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIiEC1Ev
$LFE17:
	.size	_ZN4itemIiEC1Ev, .-_ZN4itemIiEC1Ev
	.section	.gnu.linkonce.t._ZN4itemIsEC1Ev,"ax",@progbits
	.align	2
	.weak	_ZN4itemIsEC1Ev
$LFB18:
	.ent	_ZN4itemIsEC1Ev
_ZN4itemIsEC1Ev:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI62:
	sd	$fp,16($sp)
$LCFI63:
	move	$fp,$sp
$LCFI64:
	sw	$4,0($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIsEC1Ev
$LFE18:
	.size	_ZN4itemIsEC1Ev, .-_ZN4itemIsEC1Ev
	.section	.gnu.linkonce.t._ZN4itemIcEC1Ev,"ax",@progbits
	.align	2
	.weak	_ZN4itemIcEC1Ev
$LFB19:
	.ent	_ZN4itemIcEC1Ev
_ZN4itemIcEC1Ev:
	.frame	$fp,32,$31		# vars= 16, regs= 1/0, args= 0, extra= 0
	.mask	0x40000000,-16
	.fmask	0x00000000,0
	subu	$sp,$sp,32
$LCFI65:
	sd	$fp,16($sp)
$LCFI66:
	move	$fp,$sp
$LCFI67:
	sw	$4,0($fp)
	move	$sp,$fp
	ld	$fp,16($sp)
	addu	$sp,$sp,32
	j	$31
	.end	_ZN4itemIcEC1Ev
$LFE19:
	.size	_ZN4itemIcEC1Ev, .-_ZN4itemIcEC1Ev
	.section	.eh_frame,"aw",@progbits
$Lframe1:
	.4byte	$LECIE1-$LSCIE1
$LSCIE1:
	.4byte	0x0
	.byte	0x1
	.ascii	"zP\000"
	.uleb128 0x1
	.sleb128 4
	.byte	0x1f
	.uleb128 0x5
	.byte	0x0
	.4byte	__gxx_personality_v0
	.byte	0xc
	.uleb128 0x1d
	.uleb128 0x0
	.align	2
$LECIE1:
$LSFDE1:
	.4byte	$LEFDE1-$LASFDE1
$LASFDE1:
	.4byte	$LASFDE1-$Lframe1
	.4byte	$LFB1
	.4byte	$LFE1-$LFB1
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI0-$LFB1
	.byte	0xe
	.uleb128 0x30
	.byte	0x4
	.4byte	$LCFI3-$LCFI0
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -6
	.byte	0x11
	.uleb128 0x10
	.sleb128 -8
	.byte	0x4
	.4byte	$LCFI4-$LCFI3
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x30
	.align	2
$LEFDE1:
$LSFDE3:
	.4byte	$LEFDE3-$LASFDE3
$LASFDE3:
	.4byte	$LASFDE3-$Lframe1
	.4byte	$LFB2
	.4byte	$LFE2-$LFB2
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI5-$LFB2
	.byte	0xe
	.uleb128 0x30
	.byte	0x4
	.4byte	$LCFI8-$LCFI5
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -6
	.byte	0x11
	.uleb128 0x10
	.sleb128 -8
	.byte	0x4
	.4byte	$LCFI9-$LCFI8
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x30
	.align	2
$LEFDE3:
$LSFDE5:
	.4byte	$LEFDE5-$LASFDE5
$LASFDE5:
	.4byte	$LASFDE5-$Lframe1
	.4byte	$LFB3
	.4byte	$LFE3-$LFB3
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI10-$LFB3
	.byte	0xe
	.uleb128 0x30
	.byte	0x4
	.4byte	$LCFI13-$LCFI10
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -6
	.byte	0x11
	.uleb128 0x10
	.sleb128 -8
	.byte	0x4
	.4byte	$LCFI14-$LCFI13
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x30
	.align	2
$LEFDE5:
$LSFDE7:
	.4byte	$LEFDE7-$LASFDE7
$LASFDE7:
	.4byte	$LASFDE7-$Lframe1
	.4byte	$LFB4
	.4byte	$LFE4-$LFB4
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI15-$LFB4
	.byte	0xe
	.uleb128 0x30
	.byte	0x4
	.4byte	$LCFI18-$LCFI15
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -4
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -6
	.byte	0x11
	.uleb128 0x10
	.sleb128 -8
	.byte	0x4
	.4byte	$LCFI19-$LCFI18
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x30
	.align	2
$LEFDE7:
$LSFDE9:
	.4byte	$LEFDE9-$LASFDE9
$LASFDE9:
	.4byte	$LASFDE9-$Lframe1
	.4byte	$LFB5
	.4byte	$LFE5-$LFB5
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI20-$LFB5
	.byte	0xe
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI22-$LCFI20
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -4
	.byte	0x4
	.4byte	$LCFI23-$LCFI22
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x20
	.align	2
$LEFDE9:
$LSFDE15:
	.4byte	$LEFDE15-$LASFDE15
$LASFDE15:
	.4byte	$LASFDE15-$Lframe1
	.4byte	$LFB8
	.4byte	$LFE8-$LFB8
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI30-$LFB8
	.byte	0xe
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI32-$LCFI30
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -4
	.byte	0x4
	.4byte	$LCFI33-$LCFI32
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x20
	.align	2
$LEFDE15:
$LSFDE21:
	.4byte	$LEFDE21-$LASFDE21
$LASFDE21:
	.4byte	$LASFDE21-$Lframe1
	.4byte	$LFB11
	.4byte	$LFE11-$LFB11
	.uleb128 0x0
	.byte	0x4
	.4byte	$LCFI40-$LFB11
	.byte	0xe
	.uleb128 0x20
	.byte	0x4
	.4byte	$LCFI42-$LCFI40
	.byte	0x11
	.uleb128 0x1f
	.sleb128 -2
	.byte	0x11
	.uleb128 0x1e
	.sleb128 -4
	.byte	0x4
	.4byte	$LCFI43-$LCFI42
	.byte	0xc
	.uleb128 0x1e
	.uleb128 0x20
	.align	2
$LEFDE21:
	.align	0
