
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

43b21600 <.data+0x5e0600>:
43b21600:	d001      	beq.n	0x43b21606
43b21602:	3201      	adds	r2, #1
43b21604:	b2d2      	uxtb	r2, r2
43b21606:	3301      	adds	r3, #1
43b21608:	b2db      	uxtb	r3, r3
43b2160a:	428b      	cmp	r3, r1
43b2160c:	dbe7      	blt.n	0x43b215de
43b2160e:	1e10      	subs	r0, r2, #0
43b21610:	bf18      	it	ne
43b21612:	2001      	movne	r0, #1
43b21614:	bd70      	pop	{r4, r5, r6, pc}
43b21616:	f7ce b633 	b.w	0x436f0280
43b2161a:	f7ce b60f 	b.w	0x436f023c
43b2161e:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
43b21622:	2500      	movs	r5, #0
43b21624:	4680      	mov	r8, r0
43b21626:	4607      	mov	r7, r0
43b21628:	462e      	mov	r6, r5
43b2162a:	e01e      	b.n	0x43b2166a
43b2162c:	f837 9f02 	ldrh.w	r9, [r7, #2]!
43b21630:	2400      	movs	r4, #0
43b21632:	e010      	b.n	0x43b21656
43b21634:	f7ff fff1 	bl	0x43b2161a
43b21638:	fa5f fa84 	uxtb.w	sl, r4
43b2163c:	4582      	cmp	sl, r0
43b2163e:	bf24      	itt	cs
43b21640:	f100 3aff 	addcs.w	sl, r0, #4294967295	@ 0xffffffff
43b21644:	fa5f fa8a 	uxtbcs.w	sl, sl
43b21648:	2100      	movs	r1, #0
43b2164a:	4650      	mov	r0, sl
43b2164c:	f7ce f4a6 	bl	0x436eff9c
43b21650:	4581      	cmp	r9, r0
43b21652:	d004      	beq.n	0x43b2165e
43b21654:	3401      	adds	r4, #1
43b21656:	f7ff ffe0 	bl	0x43b2161a
43b2165a:	4284      	cmp	r4, r0
43b2165c:	d3ea      	bcc.n	0x43b21634
43b2165e:	f7ff ffdc 	bl	0x43b2161a
43b21662:	4284      	cmp	r4, r0
43b21664:	bf08      	it	eq
43b21666:	3601      	addeq	r6, #1
43b21668:	3501      	adds	r5, #1
43b2166a:	f898 3000 	ldrb.w	r3, [r8]
43b2166e:	429d      	cmp	r5, r3
43b21670:	d3dc      	bcc.n	0x43b2162c
43b21672:	1e30      	subs	r0, r6, #0
43b21674:	bf18      	it	ne
43b21676:	2001      	movne	r0, #1
43b21678:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
43b2167c:	3801      	subs	r0, #1
43b2167e:	2802      	cmp	r0, #2
43b21680:	bf8c      	ite	hi
43b21682:	2000      	movhi	r0, #0
43b21684:	2001      	movls	r0, #1
43b21686:	4770      	bx	lr
43b21688:	f8d0 34fc 	ldr.w	r3, [r0, #1276]	@ 0x4fc
43b2168c:	b510      	push	{r4, lr}
43b2168e:	4604      	mov	r4, r0
43b21690:	b963      	cbnz	r3, 0x43b216ac
43b21692:	f8d0 02bc 	ldr.w	r0, [r0, #700]	@ 0x2bc
43b21696:	f7ff fff1 	bl	0x43b2167c
43b2169a:	b948      	cbnz	r0, 0x43b216b0
43b2169c:	f8d4 0504 	ldr.w	r0, [r4, #1284]	@ 0x504
43b216a0:	f1a0 0301 	sub.w	r3, r0, #1
43b216a4:	4258      	negs	r0, r3
43b216a6:	eb40 0003 	adc.w	r0, r0, r3
43b216aa:	bd10      	pop	{r4, pc}
43b216ac:	2000      	movs	r0, #0
43b216ae:	bd10      	pop	{r4, pc}
43b216b0:	2001      	movs	r0, #1
43b216b2:	bd10      	pop	{r4, pc}
43b216b4:	b141      	cbz	r1, 0x43b216c8
43b216b6:	f241 23a5 	movw	r3, #4773	@ 0x12a5
43b216ba:	f241 22e8 	movw	r2, #4840	@ 0x12e8
43b216be:	2800      	cmp	r0, #0
43b216c0:	bf0c      	ite	eq
43b216c2:	4610      	moveq	r0, r2
43b216c4:	4618      	movne	r0, r3
43b216c6:	4770      	bx	lr
43b216c8:	b138      	cbz	r0, 0x43b216da
43b216ca:	f241 33a5 	movw	r3, #5029	@ 0x13a5
43b216ce:	f241 30bd 	movw	r0, #5053	@ 0x13bd
43b216d2:	2a01      	cmp	r2, #1
43b216d4:	bf08      	it	eq
43b216d6:	4618      	moveq	r0, r3
43b216d8:	4770      	bx	lr
43b216da:	f241 430f 	movw	r3, #5135	@ 0x140f
43b216de:	f241 30e8 	movw	r0, #5096	@ 0x13e8
43b216e2:	2a01      	cmp	r2, #1
43b216e4:	bf08      	it	eq
43b216e6:	4618      	moveq	r0, r3
43b216e8:	4770      	bx	lr
43b216ea:	2300      	movs	r3, #0
43b216ec:	5ac2      	ldrh	r2, [r0, r3]
43b216ee:	52ca      	strh	r2, [r1, r3]
43b216f0:	3302      	adds	r3, #2
43b216f2:	2b28      	cmp	r3, #40	@ 0x28
43b216f4:	d1fa      	bne.n	0x43b216ec
43b216f6:	4770      	bx	lr
43b216f8:	f5b0 5f80 	cmp.w	r0, #4096	@ 0x1000
43b216fc:	bfa8      	it	ge
43b216fe:	f44f 5080 	movge.w	r0, #4096	@ 0x1000
43b21702:	4770      	bx	lr
43b21704:	b510      	push	{r4, lr}
43b21706:	4604      	mov	r4, r0
43b21708:	f7ff ff85 	bl	0x43b21616
43b2170c:	4284      	cmp	r4, r0
43b2170e:	d301      	bcc.n	0x43b21714
43b21710:	1e44      	subs	r4, r0, #1
43b21712:	b2e4      	uxtb	r4, r4
43b21714:	4620      	mov	r0, r4
43b21716:	2101      	movs	r1, #1
43b21718:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
43b2171c:	f7ce b4ca 	b.w	0x436f00b4
