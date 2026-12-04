
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

43b07780 <.data+0x5c6780>:
43b07780:	2803      	cmp	r0, #3
43b07782:	d105      	bne.n	0x43b07790
43b07784:	b131      	cbz	r1, 0x43b07794
43b07786:	292d      	cmp	r1, #45	@ 0x2d
43b07788:	bf14      	ite	ne
43b0778a:	2002      	movne	r0, #2
43b0778c:	2001      	moveq	r0, #1
43b0778e:	4770      	bx	lr
43b07790:	2000      	movs	r0, #0
43b07792:	4770      	bx	lr
43b07794:	2001      	movs	r0, #1
43b07796:	4770      	bx	lr
43b07798:	b570      	push	{r4, r5, r6, lr}
43b0779a:	4615      	mov	r5, r2
43b0779c:	f8d0 24f8 	ldr.w	r2, [r0, #1272]	@ 0x4f8
43b077a0:	460c      	mov	r4, r1
43b077a2:	2a02      	cmp	r2, #2
43b077a4:	d00e      	beq.n	0x43b077c4
43b077a6:	2a01      	cmp	r2, #1
43b077a8:	d106      	bne.n	0x43b077b8
43b077aa:	f8d0 34fc 	ldr.w	r3, [r0, #1276]	@ 0x4fc
43b077ae:	2b01      	cmp	r3, #1
43b077b0:	d102      	bne.n	0x43b077b8
43b077b2:	f7e8 f0a1 	bl	0x436ef8f8
43b077b6:	4604      	mov	r4, r0
43b077b8:	4628      	mov	r0, r5
43b077ba:	f7e8 f0f1 	bl	0x436ef9a0
43b077be:	1820      	adds	r0, r4, r0
43b077c0:	b280      	uxth	r0, r0
43b077c2:	e000      	b.n	0x43b077c6
43b077c4:	4608      	mov	r0, r1
43b077c6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
43b077ca:	f7ff be25 	b.w	0x43b07418
43b077ce:	2900      	cmp	r1, #0
43b077d0:	db06      	blt.n	0x43b077e0
43b077d2:	1808      	adds	r0, r1, r0
43b077d4:	f1b0 7f80 	cmp.w	r0, #16777216	@ 0x1000000
43b077d8:	d30a      	bcc.n	0x43b077f0
43b077da:	f100 407f 	add.w	r0, r0, #4278190080	@ 0xff000000
43b077de:	4770      	bx	lr
43b077e0:	424b      	negs	r3, r1
43b077e2:	4298      	cmp	r0, r3
43b077e4:	d301      	bcc.n	0x43b077ea
43b077e6:	1808      	adds	r0, r1, r0
43b077e8:	4770      	bx	lr
43b077ea:	f100 7080 	add.w	r0, r0, #16777216	@ 0x1000000
43b077ee:	1840      	adds	r0, r0, r1
43b077f0:	4770      	bx	lr
43b077f2:	f8d0 3504 	ldr.w	r3, [r0, #1284]	@ 0x504
43b077f6:	2b01      	cmp	r3, #1
43b077f8:	d006      	beq.n	0x43b07808
43b077fa:	f8d0 04fc 	ldr.w	r0, [r0, #1276]	@ 0x4fc
43b077fe:	f1d0 0001 	rsbs	r0, r0, #1
43b07802:	bf38      	it	cc
43b07804:	2000      	movcc	r0, #0
43b07806:	4770      	bx	lr
43b07808:	2000      	movs	r0, #0
43b0780a:	4770      	bx	lr
43b0780c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
43b07810:	b085      	sub	sp, #20
43b07812:	460f      	mov	r7, r1
43b07814:	4604      	mov	r4, r0
43b07816:	2100      	movs	r1, #0
43b07818:	9d0e      	ldr	r5, [sp, #56]	@ 0x38
43b0781a:	f8ad 100e 	strh.w	r1, [sp, #14]
43b0781e:	469b      	mov	fp, r3
43b07820:	2101      	movs	r1, #1
43b07822:	9e0f      	ldr	r6, [sp, #60]	@ 0x3c
43b07824:	f8ad 100c 	strh.w	r1, [sp, #12]
43b07828:	2b00      	cmp	r3, #0
43b0782a:	d048      	beq.n	0x43b078be
43b0782c:	1ed3      	subs	r3, r2, #3
43b0782e:	2b02      	cmp	r3, #2
43b07830:	d90e      	bls.n	0x43b07850
43b07832:	2a01      	cmp	r2, #1
43b07834:	d06b      	beq.n	0x43b0790e
43b07836:	b10a      	cbz	r2, 0x43b0783c
43b07838:	2a02      	cmp	r2, #2
43b0783a:	d109      	bne.n	0x43b07850
43b0783c:	2c01      	cmp	r4, #1
43b0783e:	bf0c      	ite	eq
43b07840:	46a0      	moveq	r8, r4
43b07842:	f04f 0801 	movne.w	r8, #1
43b07846:	bf0c      	ite	eq
43b07848:	46a2      	moveq	sl, r4
43b0784a:	f04f 0a00 	movne.w	sl, #0
43b0784e:	e00c      	b.n	0x43b0786a
43b07850:	b144      	cbz	r4, 0x43b07864
43b07852:	2c01      	cmp	r4, #1
43b07854:	46a0      	mov	r8, r4
43b07856:	f04f 0a00 	mov.w	sl, #0
43b0785a:	d006      	beq.n	0x43b0786a
43b0785c:	2c02      	cmp	r4, #2
43b0785e:	d107      	bne.n	0x43b07870
