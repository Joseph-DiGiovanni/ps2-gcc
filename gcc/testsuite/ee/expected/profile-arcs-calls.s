	.file	1 "profile-arcs-calls.c"
	.section .mdebug.eabi64
	.previous
	.text
	.align	2
	.globl	f
	.ent	f
f:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$fp,0($sp)
	sd	$31,8($sp)
	move	$fp,$sp
	la	$15,$LPBX2
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,8
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,16
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,24
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,32
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,40
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,48
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,56
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,64
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,72
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,80
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,88
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,96
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,104
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,112
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,120
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,128
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,136
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,144
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,152
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,160
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,168
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,176
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,184
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,192
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,200
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,208
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,216
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,224
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,232
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,240
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,248
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,256
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,264
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,272
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,280
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,288
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,296
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,304
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,312
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,320
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,328
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,336
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,344
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,352
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,360
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,368
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,376
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,384
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,392
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,400
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,408
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,416
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,424
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,432
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,440
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,448
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,456
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,464
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,472
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,480
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,488
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,496
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,504
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,512
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,520
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,528
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,536
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,544
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,552
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,560
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,568
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,576
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,584
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,592
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,600
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,608
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,616
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,624
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,632
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,640
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,648
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,656
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,664
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,672
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,680
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,688
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,696
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,704
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,712
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,720
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,728
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,736
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,744
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,752
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,760
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,768
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,776
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,784
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,792
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,800
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,808
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,816
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,824
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,832
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,840
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,848
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,856
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,864
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,872
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,880
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,888
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,896
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,904
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,912
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,920
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,928
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,936
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,944
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,952
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,960
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,968
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,976
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,984
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,992
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1000
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$14,6			# 0x6
	la	$15,$LPBX2
	addu	$15,$15,1008
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1016
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1024
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1032
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,2			# 0x2
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1040
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	li	$14,4			# 0x4
	la	$15,$LPBX2
	addu	$15,$15,1048
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1056
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1064
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,6			# 0x6
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1072
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$0,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1080
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,1			# 0x1
	sw	$15,a
	jal	g
	li	$14,2			# 0x2
	la	$15,$LPBX2
	addu	$15,$15,1088
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	sw	$14,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1096
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,3			# 0x3
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1104
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,4			# 0x4
	sw	$15,a
	jal	g
	la	$15,$LPBX2
	addu	$15,$15,1112
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	li	$15,5			# 0x5
	sw	$15,a
	jal	g
	li	$15,6			# 0x6
	sw	$15,a
	la	$15,$LPBX2
	addu	$15,$15,1120
	.set noat
	.set noreorder
	jal __gcov_inc_profile_edge
	move $1, $15
	.set reorder
	.set at
	move	$sp,$fp
	ld	$fp,0($sp)
	ld	$31,8($sp)
	addu	$sp,$sp,16
	j	$31
	.end	f
	.size	f, .-f
	.align	2
	.ent	_GLOBAL__I_fGCOV
_GLOBAL__I_fGCOV:
	.frame	$fp,16,$31		# vars= 0, regs= 2/0, args= 0, extra= 0
	.mask	0xc0000000,-8
	.fmask	0x00000000,0
	subu	$sp,$sp,16
	sd	$fp,0($sp)
	sd	$31,8($sp)
	move	$fp,$sp
	la	$15,$LPBX0
	move	$4,$15
	jal	__bb_init_func
	move	$sp,$fp
	ld	$fp,0($sp)
	ld	$31,8($sp)
	addu	$sp,$sp,16
	j	$31
	.end	_GLOBAL__I_fGCOV
	.size	_GLOBAL__I_fGCOV, .-_GLOBAL__I_fGCOV
	.section	.ctors,"aw",@progbits
	.align	2
	.word	_GLOBAL__I_fGCOV
	.data
	.align	4
$LPBX0:
	.dword	0x0
	.word	$LPBX1
	.word	$LPBX2
	.dword	0x8d
	.word	0
	.word	0
	.dword	0x58
	.word	0
	.word	0
	.word	0
	.dword	0x0
$LPBX1:
	.section	.bss
$LPBX2:
	.align	4
	.space	1128
	.previous
