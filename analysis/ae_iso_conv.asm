
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

4382fd40 <.data+0x2eed40>:
4382fd40:	619c      	str	r4, [r3, #24]
4382fd42:	0000      	movs	r0, r0
4382fd44:	06ec      	lsls	r4, r5, #27
4382fd46:	007d      	lsls	r5, r7, #1
4382fd48:	4802      	ldr	r0, [pc, #8]	@ (0x4382fd54)  ; =0x7d06ca (signed 8193738)
4382fd4a:	4478      	add	r0, pc  ; -> VA 0x44000418 [0x0000000b, 0x43f9b4bc]
4382fd4c:	6800      	ldr	r0, [r0, #0]
4382fd4e:	b2c0      	uxtb	r0, r0
4382fd50:	4770      	bx	lr
4382fd52:	bf00      	nop
4382fd54:	06ca      	lsls	r2, r1, #27
4382fd56:	007d      	lsls	r5, r7, #1
4382fd58:	b538      	push	{r3, r4, r5, lr}
4382fd5a:	4604      	mov	r4, r0
4382fd5c:	f7ff fff4 	bl	0x4382fd48
4382fd60:	4d07      	ldr	r5, [pc, #28]	@ (0x4382fd80)  ; =0x7ef17a (signed 8319354)
4382fd62:	2103      	movs	r1, #3
4382fd64:	4b07      	ldr	r3, [pc, #28]	@ (0x4382fd84)  ; =0x619c (signed 24988)
4382fd66:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
4382fd68:	58eb      	ldr	r3, [r5, r3]
4382fd6a:	681b      	ldr	r3, [r3, #0]
4382fd6c:	f893 3180 	ldrb.w	r3, [r3, #384]	@ 0x180
4382fd70:	1ac0      	subs	r0, r0, r3
4382fd72:	0200      	lsls	r0, r0, #8
4382fd74:	f52f fff8 	bl	0x4355fd68
4382fd78:	1820      	adds	r0, r4, r0
4382fd7a:	b280      	uxth	r0, r0
4382fd7c:	bd38      	pop	{r3, r4, r5, pc}
4382fd7e:	bf00      	nop
4382fd80:	f17a 007e 	sbcs.w	r0, sl, #126	@ 0x7e
4382fd84:	619c      	str	r4, [r3, #24]
4382fd86:	0000      	movs	r0, r0
4382fd88:	4603      	mov	r3, r0
4382fd8a:	b921      	cbnz	r1, 0x4382fd96
4382fd8c:	2a00      	cmp	r2, #0
4382fd8e:	bf14      	ite	ne
4382fd90:	2202      	movne	r2, #2
4382fd92:	2200      	moveq	r2, #0
4382fd94:	e000      	b.n	0x4382fd98
4382fd96:	2201      	movs	r2, #1
4382fd98:	4906      	ldr	r1, [pc, #24]	@ (0x4382fdb4)  ; =0x3c3bd8 (signed 3947480)
4382fd9a:	2001      	movs	r0, #1
4382fd9c:	4479      	add	r1, pc  ; -> VA 0x43bf3978 [0x17a517e8, 0x15e817a5]
4382fd9e:	eb01 0242 	add.w	r2, r1, r2, lsl #1
4382fda2:	88d1      	ldrh	r1, [r2, #6]
4382fda4:	4299      	cmp	r1, r3
4382fda6:	d903      	bls.n	0x4382fdb0
4382fda8:	3001      	adds	r0, #1
4382fdaa:	3206      	adds	r2, #6
4382fdac:	2840      	cmp	r0, #64	@ 0x40
4382fdae:	d1f8      	bne.n	0x4382fda2
4382fdb0:	4770      	bx	lr
4382fdb2:	bf00      	nop
4382fdb4:	3bd8      	subs	r3, #216	@ 0xd8
4382fdb6:	003c      	movs	r4, r7
4382fdb8:	2840      	cmp	r0, #64	@ 0x40
4382fdba:	bf28      	it	cs
4382fdbc:	2040      	movcs	r0, #64	@ 0x40
4382fdbe:	b921      	cbnz	r1, 0x4382fdca
4382fdc0:	2a00      	cmp	r2, #0
4382fdc2:	bf14      	ite	ne
4382fdc4:	2202      	movne	r2, #2
4382fdc6:	2200      	moveq	r2, #0
4382fdc8:	e000      	b.n	0x4382fdcc
4382fdca:	2201      	movs	r2, #1
4382fdcc:	4b03      	ldr	r3, [pc, #12]	@ (0x4382fddc)  ; =0x3c3ba0 (signed 3947424)
4382fdce:	eb00 0040 	add.w	r0, r0, r0, lsl #1
4382fdd2:	1882      	adds	r2, r0, r2
4382fdd4:	447b      	add	r3, pc  ; -> VA 0x43bf3978 [0x17a517e8, 0x15e817a5]
4382fdd6:	f833 0012 	ldrh.w	r0, [r3, r2, lsl #1]
4382fdda:	4770      	bx	lr
4382fddc:	3ba0      	subs	r3, #160	@ 0xa0
4382fdde:	003c      	movs	r4, r7
4382fde0:	b510      	push	{r4, lr}
4382fde2:	2420      	movs	r4, #32
4382fde4:	b088      	sub	sp, #32
4382fde6:	2100      	movs	r1, #0
4382fde8:	4622      	mov	r2, r4
4382fdea:	4668      	mov	r0, sp
4382fdec:	f195 ee0a 	blx	0x439c5a04
4382fdf0:	4669      	mov	r1, sp
4382fdf2:	4804      	ldr	r0, [pc, #16]	@ (0x4382fe04)  ; =0x910042 (signed 9502786)
4382fdf4:	9400      	str	r4, [sp, #0]
4382fdf6:	f531 fa25 	bl	0x43561244
4382fdfa:	9806      	ldr	r0, [sp, #24]
4382fdfc:	9907      	ldr	r1, [sp, #28]
4382fdfe:	b008      	add	sp, #32
4382fe00:	bd10      	pop	{r4, pc}
4382fe02:	bf00      	nop
4382fe04:	0042      	lsls	r2, r0, #1
4382fe06:	0091      	lsls	r1, r2, #2
4382fe08:	4b0b      	ldr	r3, [pc, #44]	@ (0x4382fe38)  ; =0x7ef0d4 (signed 8319188)
4382fe0a:	4a0c      	ldr	r2, [pc, #48]	@ (0x4382fe3c)  ; =0x4898 (signed 18584)
4382fe0c:	447b      	add	r3, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
4382fe0e:	589a      	ldr	r2, [r3, r2]
4382fe10:	7812      	ldrb	r2, [r2, #0]
4382fe12:	2a01      	cmp	r2, #1
4382fe14:	d005      	beq.n	0x4382fe22
4382fe16:	f5b0 6f30 	cmp.w	r0, #2816	@ 0xb00
4382fe1a:	bf2c      	ite	cs
4382fe1c:	2000      	movcs	r0, #0
4382fe1e:	2001      	movcc	r0, #1
4382fe20:	e000      	b.n	0x4382fe24
4382fe22:	2000      	movs	r0, #0
4382fe24:	4a06      	ldr	r2, [pc, #24]	@ (0x4382fe40)  ; =0x5f74 (signed 24436)
4382fe26:	589b      	ldr	r3, [r3, r2]
4382fe28:	f893 3102 	ldrb.w	r3, [r3, #258]	@ 0x102
4382fe2c:	f003 0308 	and.w	r3, r3, #8
4382fe30:	2b00      	cmp	r3, #0
4382fe32:	bf18      	it	ne
4382fe34:	2000      	movne	r0, #0
4382fe36:	4770      	bx	lr
4382fe38:	f0d4 007e 			@ <UNDEFINED> instruction: 0xf0d4007e
4382fe3c:	4898      	ldr	r0, [pc, #608]	@ (0x438300a0)  ; =0xf8bd4689 (signed -121813367)
4382fe3e:	0000      	movs	r0, r0
4382fe40:	5f74      	ldrsh	r4, [r6, r5]
4382fe42:	0000      	movs	r0, r0
4382fe44:	2901      	cmp	r1, #1
4382fe46:	b510      	push	{r4, lr}
4382fe48:	9c02      	ldr	r4, [sp, #8]
4382fe4a:	d118      	bne.n	0x4382fe7e
4382fe4c:	2800      	cmp	r0, #0
4382fe4e:	bfb8      	it	lt
4382fe50:	4240      	neglt	r0, r0
4382fe52:	4290      	cmp	r0, r2
4382fe54:	da0e      	bge.n	0x4382fe74
4382fe56:	7822      	ldrb	r2, [r4, #0]
4382fe58:	429a      	cmp	r2, r3
4382fe5a:	d903      	bls.n	0x4382fe64
4382fe5c:	4b0a      	ldr	r3, [pc, #40]	@ (0x4382fe88)  ; =0x76b512 (signed 7779602)
4382fe5e:	447b      	add	r3, pc  ; -> VA 0x43f9b374 [0x00000000, 0x00000000]
4382fe60:	7019      	strb	r1, [r3, #0]
4382fe62:	e00c      	b.n	0x4382fe7e
4382fe64:	4b09      	ldr	r3, [pc, #36]	@ (0x4382fe8c)  ; =0x76b506 (signed 7779590)
4382fe66:	2100      	movs	r1, #0
4382fe68:	2aff      	cmp	r2, #255	@ 0xff
4382fe6a:	447b      	add	r3, pc  ; -> VA 0x43f9b374 [0x00000000, 0x00000000]
4382fe6c:	7019      	strb	r1, [r3, #0]
4382fe6e:	d006      	beq.n	0x4382fe7e
4382fe70:	3201      	adds	r2, #1
4382fe72:	e003      	b.n	0x4382fe7c
4382fe74:	4b06      	ldr	r3, [pc, #24]	@ (0x4382fe90)  ; =0x76b4f8 (signed 7779576)
4382fe76:	2200      	movs	r2, #0
4382fe78:	447b      	add	r3, pc  ; -> VA 0x43f9b374 [0x00000000, 0x00000000]
4382fe7a:	701a      	strb	r2, [r3, #0]
4382fe7c:	7022      	strb	r2, [r4, #0]
4382fe7e:	4b05      	ldr	r3, [pc, #20]	@ (0x4382fe94)  ; =0x76b4f0 (signed 7779568)
4382fe80:	447b      	add	r3, pc  ; -> VA 0x43f9b374 [0x00000000, 0x00000000]
4382fe82:	7818      	ldrb	r0, [r3, #0]
4382fe84:	bd10      	pop	{r4, pc}
4382fe86:	bf00      	nop
4382fe88:	b512      	push	{r1, r4, lr}
4382fe8a:	0076      	lsls	r6, r6, #1
4382fe8c:	b506      	push	{r1, r2, lr}
4382fe8e:	0076      	lsls	r6, r6, #1
4382fe90:	b4f8      	push	{r3, r4, r5, r6, r7}
4382fe92:	0076      	lsls	r6, r6, #1
4382fe94:	b4f0      	push	{r4, r5, r6, r7}
4382fe96:	0076      	lsls	r6, r6, #1
4382fe98:	231f      	movs	r3, #31
4382fe9a:	2800      	cmp	r0, #0
4382fe9c:	db02      	blt.n	0x4382fea4
4382fe9e:	0040      	lsls	r0, r0, #1
4382fea0:	3b01      	subs	r3, #1
4382fea2:	d1fa      	bne.n	0x4382fe9a
4382fea4:	4a09      	ldr	r2, [pc, #36]	@ (0x4382fecc)  ; =0x7fe00000 (signed 2145386496)
4382fea6:	ea00 0202 	and.w	r2, r0, r2
4382feaa:	0d51      	lsrs	r1, r2, #21
4382feac:	3101      	adds	r1, #1
4382feae:	1049      	asrs	r1, r1, #1
4382feb0:	f5b1 7f00 	cmp.w	r1, #512	@ 0x200
4382feb4:	d102      	bne.n	0x4382febc
4382feb6:	3301      	adds	r3, #1
4382feb8:	0418      	lsls	r0, r3, #16
4382feba:	4770      	bx	lr
4382febc:	4a04      	ldr	r2, [pc, #16]	@ (0x4382fed0)  ; =0x3c3c3a (signed 3947578)
4382febe:	041b      	lsls	r3, r3, #16
4382fec0:	447a      	add	r2, pc  ; -> VA 0x43bf3afe [0x00b80000, 0x02280171]
4382fec2:	f832 0011 	ldrh.w	r0, [r2, r1, lsl #1]
4382fec6:	18c0      	adds	r0, r0, r3
4382fec8:	4770      	bx	lr
4382feca:	bf00      	nop
4382fecc:	0000      	movs	r0, r0
4382fece:	7fe0      	ldrb	r0, [r4, #31]
4382fed0:	3c3a      	subs	r4, #58	@ 0x3a
4382fed2:	003c      	movs	r4, r7
4382fed4:	09c2      	lsrs	r2, r0, #7
4382fed6:	4b08      	ldr	r3, [pc, #32]	@ (0x4382fef8)  ; =0x3c4060 (signed 3948640)
4382fed8:	0c01      	lsrs	r1, r0, #16
4382feda:	05d2      	lsls	r2, r2, #23
4382fedc:	447b      	add	r3, pc  ; -> VA 0x43bf3f40 [0x00590000, 0x010b00b2]
4382fede:	0dd2      	lsrs	r2, r2, #23
4382fee0:	290f      	cmp	r1, #15
4382fee2:	f833 0012 	ldrh.w	r0, [r3, r2, lsl #1]
4382fee6:	f500 3080 	add.w	r0, r0, #65536	@ 0x10000
4382feea:	dc01      	bgt.n	0x4382fef0
4382feec:	4088      	lsls	r0, r1
4382feee:	4770      	bx	lr
4382fef0:	f04f 30ff 	mov.w	r0, #4294967295	@ 0xffffffff
4382fef4:	4770      	bx	lr
4382fef6:	bf00      	nop
4382fef8:	4060      	eors	r0, r4
4382fefa:	003c      	movs	r4, r7
4382fefc:	4b10      	ldr	r3, [pc, #64]	@ (0x4382ff40)  ; =0x7eefdc (signed 8318940)
4382fefe:	f5b0 5f80 	cmp.w	r0, #4096	@ 0x1000
4382ff02:	4a10      	ldr	r2, [pc, #64]	@ (0x4382ff44)  ; =0x619c (signed 24988)
4382ff04:	447b      	add	r3, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
4382ff06:	589b      	ldr	r3, [r3, r2]
4382ff08:	681b      	ldr	r3, [r3, #0]
4382ff0a:	f8b3 3050 	ldrh.w	r3, [r3, #80]	@ 0x50
4382ff0e:	d012      	beq.n	0x4382ff36
4382ff10:	f5a0 5288 	sub.w	r2, r0, #4352	@ 0x1100
4382ff14:	3a01      	subs	r2, #1
4382ff16:	b292      	uxth	r2, r2
4382ff18:	2a7e      	cmp	r2, #126	@ 0x7e
4382ff1a:	d809      	bhi.n	0x4382ff30
4382ff1c:	b200      	sxth	r0, r0
4382ff1e:	f5a0 508c 	sub.w	r0, r0, #4480	@ 0x1180
4382ff22:	4343      	muls	r3, r0
4382ff24:	bf48      	it	mi
4382ff26:	337f      	addmi	r3, #127	@ 0x7f
4382ff28:	11d8      	asrs	r0, r3, #7
4382ff2a:	4240      	negs	r0, r0
4382ff2c:	b280      	uxth	r0, r0
4382ff2e:	4770      	bx	lr
4382ff30:	f5b0 5f88 	cmp.w	r0, #4352	@ 0x1100
4382ff34:	d901      	bls.n	0x4382ff3a
4382ff36:	2000      	movs	r0, #0
4382ff38:	4770      	bx	lr
4382ff3a:	4618      	mov	r0, r3
4382ff3c:	4770      	bx	lr
4382ff3e:	bf00      	nop
4382ff40:	efdc 007e 	vshr.s16	q8, q15, #4
4382ff44:	619c      	str	r4, [r3, #24]
4382ff46:	0000      	movs	r0, r0
4382ff48:	4b0e      	ldr	r3, [pc, #56]	@ (0x4382ff84)  ; =0x7eef96 (signed 8318870)
4382ff4a:	447b      	add	r3, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
4382ff4c:	b920      	cbnz	r0, 0x4382ff58
4382ff4e:	4a0e      	ldr	r2, [pc, #56]	@ (0x4382ff88)  ; =0x619c (signed 24988)
4382ff50:	589b      	ldr	r3, [r3, r2]
4382ff52:	681b      	ldr	r3, [r3, #0]
4382ff54:	8bd8      	ldrh	r0, [r3, #30]
4382ff56:	4770      	bx	lr
4382ff58:	282c      	cmp	r0, #44	@ 0x2c
4382ff5a:	dd07      	ble.n	0x4382ff6c
4382ff5c:	382d      	subs	r0, #45	@ 0x2d
4382ff5e:	280e      	cmp	r0, #14
4382ff60:	d80c      	bhi.n	0x4382ff7c
4382ff62:	4b0a      	ldr	r3, [pc, #40]	@ (0x4382ff8c)  ; =0x3c38f6 (signed 3946742)
4382ff64:	447b      	add	r3, pc  ; -> VA 0x43bf385e [0x11001000, 0x10001080]
4382ff66:	f833 0010 	ldrh.w	r0, [r3, r0, lsl #1]
4382ff6a:	4770      	bx	lr
4382ff6c:	f1c0 004b 	rsb	r0, r0, #75	@ 0x4b
4382ff70:	b2c0      	uxtb	r0, r0
4382ff72:	284a      	cmp	r0, #74	@ 0x4a
4382ff74:	bf28      	it	cs
4382ff76:	204a      	movcs	r0, #74	@ 0x4a
4382ff78:	f2d7 ba98 	b.w	0x43b074ac
4382ff7c:	f44f 5080 	mov.w	r0, #4096	@ 0x1000
4382ff80:	4770      	bx	lr
4382ff82:	bf00      	nop
4382ff84:	ef96 007e 	vshr.s16	q0, q15, #10
4382ff88:	619c      	str	r4, [r3, #24]
4382ff8a:	0000      	movs	r0, r0
4382ff8c:	38f6      	subs	r0, #246	@ 0xf6
4382ff8e:	003c      	movs	r4, r7

firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

438306f0 <.data+0x2ef6f0>:
438306f0:	f8d2 32b0 	ldr.w	r3, [r2, #688]	@ 0x2b0
438306f4:	2b05      	cmp	r3, #5
438306f6:	d101      	bne.n	0x438306fc
438306f8:	0040      	lsls	r0, r0, #1
438306fa:	b280      	uxth	r0, r0
438306fc:	4770      	bx	lr
438306fe:	bf00      	nop
43830700:	3cc4      	subs	r4, #196	@ 0xc4
43830702:	003c      	movs	r4, r7
43830704:	4602      	mov	r2, r0
43830706:	f8d1 0294 	ldr.w	r0, [r1, #660]	@ 0x294
4383070a:	4b12      	ldr	r3, [pc, #72]	@ (0x43830754)  ; =0x7ee7d2 (signed 8316882)
4383070c:	2814      	cmp	r0, #20
4383070e:	447b      	add	r3, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
43830710:	b510      	push	{r4, lr}
43830712:	d116      	bne.n	0x43830742
43830714:	4810      	ldr	r0, [pc, #64]	@ (0x43830758)  ; =0x619c (signed 24988)
43830716:	581c      	ldr	r4, [r3, r0]
43830718:	6823      	ldr	r3, [r4, #0]
4383071a:	f893 306a 	ldrb.w	r3, [r3, #106]	@ 0x6a
4383071e:	b94b      	cbnz	r3, 0x43830734
43830720:	f8d1 0330 	ldr.w	r0, [r1, #816]	@ 0x330
43830724:	b130      	cbz	r0, 0x43830734
43830726:	f7ff fc0f 	bl	0x4382ff48
4383072a:	6823      	ldr	r3, [r4, #0]
4383072c:	f8b3 20a2 	ldrh.w	r2, [r3, #162]	@ 0xa2
43830730:	1a82      	subs	r2, r0, r2
43830732:	b292      	uxth	r2, r2
43830734:	6823      	ldr	r3, [r4, #0]
43830736:	f8b3 00b2 	ldrh.w	r0, [r3, #178]	@ 0xb2
4383073a:	4282      	cmp	r2, r0
4383073c:	bf28      	it	cs
4383073e:	4610      	movcs	r0, r2
43830740:	bd10      	pop	{r4, pc}
43830742:	f8d1 0330 	ldr.w	r0, [r1, #816]	@ 0x330
43830746:	b118      	cbz	r0, 0x43830750
43830748:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
4383074c:	f7ff bbfc 	b.w	0x4382ff48
43830750:	4610      	mov	r0, r2
43830752:	bd10      	pop	{r4, pc}
43830754:	e7d2      	b.n	0x438306fc
43830756:	007e      	lsls	r6, r7, #1
43830758:	619c      	str	r4, [r3, #24]
4383075a:	0000      	movs	r0, r0
4383075c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
43830760:	b0c1      	sub	sp, #260	@ 0x104
43830762:	4605      	mov	r5, r0
43830764:	f8df 8a74 	ldr.w	r8, [pc, #2676]	@ 0x438311dc
43830768:	9110      	str	r1, [sp, #64]	@ 0x40
4383076a:	4616      	mov	r6, r2
4383076c:	994a      	ldr	r1, [sp, #296]	@ 0x128
4383076e:	44f8      	add	r8, pc
43830770:	9317      	str	r3, [sp, #92]	@ 0x5c
43830772:	9c4b      	ldr	r4, [sp, #300]	@ 0x12c
43830774:	f2d7 fa69 	bl	0x43b07c4a
43830778:	f8d5 34f8 	ldr.w	r3, [r5, #1272]	@ 0x4f8
4383077c:	b933      	cbnz	r3, 0x4383078c
4383077e:	4628      	mov	r0, r5
43830780:	9910      	ldr	r1, [sp, #64]	@ 0x40
43830782:	9a4a      	ldr	r2, [sp, #296]	@ 0x128
43830784:	4623      	mov	r3, r4
43830786:	f0a7 f9ad 	bl	0x438d7ae4
4383078a:	e0a9      	b.n	0x438308e0
4383078c:	2b01      	cmp	r3, #1
4383078e:	d14d      	bne.n	0x4383082c
