
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

43b253d0 <.data+0x5e43d0>:
43b253d0:	4288      	cmp	r0, r1
43b253d2:	d303      	bcc.n	0x43b253dc
43b253d4:	4282      	cmp	r2, r0
43b253d6:	bf38      	it	cc
43b253d8:	4610      	movcc	r0, r2
43b253da:	4770      	bx	lr
43b253dc:	4608      	mov	r0, r1
43b253de:	4770      	bx	lr
43b253e0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
43b253e4:	461f      	mov	r7, r3
43b253e6:	eb02 0341 	add.w	r3, r2, r1, lsl #1
43b253ea:	b087      	sub	sp, #28
43b253ec:	4604      	mov	r4, r0
43b253ee:	4615      	mov	r5, r2
43b253f0:	f8b3 30a2 	ldrh.w	r3, [r3, #162]	@ 0xa2
43b253f4:	4283      	cmp	r3, r0
43b253f6:	d901      	bls.n	0x43b253fc
43b253f8:	460e      	mov	r6, r1
43b253fa:	e015      	b.n	0x43b25428
43b253fc:	7812      	ldrb	r2, [r2, #0]
43b253fe:	460e      	mov	r6, r1
43b25400:	e006      	b.n	0x43b25410
43b25402:	eb05 0146 	add.w	r1, r5, r6, lsl #1
43b25406:	f8b1 10a4 	ldrh.w	r1, [r1, #164]	@ 0xa4
43b2540a:	42a1      	cmp	r1, r4
43b2540c:	d80e      	bhi.n	0x43b2542c
43b2540e:	b2de      	uxtb	r6, r3
43b25410:	1c73      	adds	r3, r6, #1
43b25412:	4293      	cmp	r3, r2
43b25414:	dbf5      	blt.n	0x43b25402
43b25416:	e009      	b.n	0x43b2542c
43b25418:	eb05 0346 	add.w	r3, r5, r6, lsl #1
43b2541c:	f8b3 30a2 	ldrh.w	r3, [r3, #162]	@ 0xa2
43b25420:	42a3      	cmp	r3, r4
43b25422:	d303      	bcc.n	0x43b2542c
43b25424:	3e01      	subs	r6, #1
43b25426:	b2f6      	uxtb	r6, r6
43b25428:	2e00      	cmp	r6, #0
43b2542a:	d1f5      	bne.n	0x43b25418
43b2542c:	f895 9000 	ldrb.w	r9, [r5]
43b25430:	1c70      	adds	r0, r6, #1
43b25432:	f109 39ff 	add.w	r9, r9, #4294967295	@ 0xffffffff
43b25436:	b2c0      	uxtb	r0, r0
43b25438:	fa5f f989 	uxtb.w	r9, r9
43b2543c:	4649      	mov	r1, r9
43b2543e:	f7c6 fa51 	bl	0x43aeb8e4
43b25442:	4649      	mov	r1, r9
43b25444:	4680      	mov	r8, r0
43b25446:	4630      	mov	r0, r6
43b25448:	f7c6 fa4c 	bl	0x43aeb8e4
43b2544c:	eb05 0348 	add.w	r3, r5, r8, lsl #1
43b25450:	f8b3 207a 	ldrh.w	r2, [r3, #122]	@ 0x7a
43b25454:	eb05 0340 	add.w	r3, r5, r0, lsl #1
43b25458:	eb05 0940 	add.w	r9, r5, r0, lsl #1
43b2545c:	f8b3 307a 	ldrh.w	r3, [r3, #122]	@ 0x7a
43b25460:	1ad3      	subs	r3, r2, r3
43b25462:	9303      	str	r3, [sp, #12]
43b25464:	eb05 0348 	add.w	r3, r5, r8, lsl #1
43b25468:	f8b3 2052 	ldrh.w	r2, [r3, #82]	@ 0x52
43b2546c:	eb05 0340 	add.w	r3, r5, r0, lsl #1
43b25470:	f8b3 3052 	ldrh.w	r3, [r3, #82]	@ 0x52
43b25474:	1ad3      	subs	r3, r2, r3
43b25476:	9302      	str	r3, [sp, #8]
43b25478:	eb05 0348 	add.w	r3, r5, r8, lsl #1
43b2547c:	885a      	ldrh	r2, [r3, #2]
43b2547e:	f839 3f02 	ldrh.w	r3, [r9, #2]!
43b25482:	1ad3      	subs	r3, r2, r3
43b25484:	9300      	str	r3, [sp, #0]
43b25486:	eb05 0348 	add.w	r3, r5, r8, lsl #1
43b2548a:	8d5a      	ldrh	r2, [r3, #42]	@ 0x2a
43b2548c:	eb05 0340 	add.w	r3, r5, r0, lsl #1
43b25490:	eb05 0040 	add.w	r0, r5, r0, lsl #1
43b25494:	eb05 0548 	add.w	r5, r5, r8, lsl #1
43b25498:	8d5b      	ldrh	r3, [r3, #42]	@ 0x2a
43b2549a:	f8b0 b0a2 	ldrh.w	fp, [r0, #162]	@ 0xa2
43b2549e:	f8b5 80a2 	ldrh.w	r8, [r5, #162]	@ 0xa2
43b254a2:	2500      	movs	r5, #0
43b254a4:	1ad3      	subs	r3, r2, r3
43b254a6:	9301      	str	r3, [sp, #4]
43b254a8:	ebcb 0808 	rsb	r8, fp, r8
43b254ac:	ebcb 0b04 	rsb	fp, fp, r4
43b254b0:	ac04      	add	r4, sp, #16
43b254b2:	fa1f fb8b 	uxth.w	fp, fp
43b254b6:	f8b9 a000 	ldrh.w	sl, [r9]
43b254ba:	f824 ab02 	strh.w	sl, [r4], #2
43b254be:	f1b8 0f00 	cmp.w	r8, #0
43b254c2:	d009      	beq.n	0x43b254d8
43b254c4:	f85d 0005 	ldr.w	r0, [sp, r5]
43b254c8:	4641      	mov	r1, r8
43b254ca:	fb00 f00b 	mul.w	r0, r0, fp
43b254ce:	f63a f44b 	bl	0x4355fd68
43b254d2:	4450      	add	r0, sl
43b254d4:	f824 0c02 	strh.w	r0, [r4, #-2]
43b254d8:	3504      	adds	r5, #4
43b254da:	f109 0928 	add.w	r9, r9, #40	@ 0x28
43b254de:	2d10      	cmp	r5, #16
43b254e0:	d1e9      	bne.n	0x43b254b6
43b254e2:	f8bd 3016 	ldrh.w	r3, [sp, #22]
43b254e6:	723e      	strb	r6, [r7, #8]
43b254e8:	80bb      	strh	r3, [r7, #4]
43b254ea:	f8bd 3014 	ldrh.w	r3, [sp, #20]
43b254ee:	807b      	strh	r3, [r7, #2]
43b254f0:	f8bd 3010 	ldrh.w	r3, [sp, #16]
43b254f4:	803b      	strh	r3, [r7, #0]
43b254f6:	f8bd 3012 	ldrh.w	r3, [sp, #18]
43b254fa:	80fb      	strh	r3, [r7, #6]
43b254fc:	b007      	add	sp, #28
43b254fe:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b25502:	b51f      	push	{r0, r1, r2, r3, r4, lr}
43b25504:	460b      	mov	r3, r1
43b25506:	4614      	mov	r4, r2
43b25508:	f892 10e2 	ldrb.w	r1, [r2, #226]	@ 0xe2
43b2550c:	461a      	mov	r2, r3
43b2550e:	ab01      	add	r3, sp, #4
43b25510:	f7ff ff66 	bl	0x43b253e0
43b25514:	f8bd 3004 	ldrh.w	r3, [sp, #4]
43b25518:	f8a4 3186 	strh.w	r3, [r4, #390]	@ 0x186
43b2551c:	f8bd 3006 	ldrh.w	r3, [sp, #6]
43b25520:	f8a4 318a 	strh.w	r3, [r4, #394]	@ 0x18a
43b25524:	f8bd 3008 	ldrh.w	r3, [sp, #8]
43b25528:	f8a4 318c 	strh.w	r3, [r4, #396]	@ 0x18c
43b2552c:	f8bd 300a 	ldrh.w	r3, [sp, #10]
43b25530:	f8a4 3188 	strh.w	r3, [r4, #392]	@ 0x188
43b25534:	f89d 300c 	ldrb.w	r3, [sp, #12]
43b25538:	f884 30e2 	strb.w	r3, [r4, #226]	@ 0xe2
43b2553c:	bd1f      	pop	{r0, r1, r2, r3, r4, pc}
43b2553e:	b5f0      	push	{r4, r5, r6, r7, lr}
43b25540:	4605      	mov	r5, r0
43b25542:	b085      	sub	sp, #20
43b25544:	460e      	mov	r6, r1
43b25546:	f8d0 02b4 	ldr.w	r0, [r0, #692]	@ 0x2b4
43b2554a:	4614      	mov	r4, r2
43b2554c:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
43b25550:	f892 70e3 	ldrb.w	r7, [r2, #227]	@ 0xe3
43b25554:	f7e2 f914 	bl	0x43b07780
43b25558:	2802      	cmp	r0, #2
43b2555a:	d115      	bne.n	0x43b25588
43b2555c:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
43b25560:	2b17      	cmp	r3, #23
43b25562:	d111      	bne.n	0x43b25588
43b25564:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
43b25566:	b97b      	cbnz	r3, 0x43b25588
43b25568:	f8b5 06ae 	ldrh.w	r0, [r5, #1710]	@ 0x6ae
43b2556c:	f8b4 328c 	ldrh.w	r3, [r4, #652]	@ 0x28c
43b25570:	f8b4 1076 	ldrh.w	r1, [r4, #118]	@ 0x76
43b25574:	18c0      	adds	r0, r0, r3
43b25576:	f8b4 2078 	ldrh.w	r2, [r4, #120]	@ 0x78
43b2557a:	b280      	uxth	r0, r0
43b2557c:	f8a4 028c 	strh.w	r0, [r4, #652]	@ 0x28c
43b25580:	f7ff ff26 	bl	0x43b253d0
43b25584:	f8a4 028c 	strh.w	r0, [r4, #652]	@ 0x28c
43b25588:	ab01      	add	r3, sp, #4
43b2558a:	f8b4 028c 	ldrh.w	r0, [r4, #652]	@ 0x28c
43b2558e:	4639      	mov	r1, r7
43b25590:	4632      	mov	r2, r6
43b25592:	f7ff ff25 	bl	0x43b253e0
43b25596:	f8bd 3004 	ldrh.w	r3, [sp, #4]
43b2559a:	f8a4 318e 	strh.w	r3, [r4, #398]	@ 0x18e
43b2559e:	f8bd 3006 	ldrh.w	r3, [sp, #6]
43b255a2:	f8a4 3192 	strh.w	r3, [r4, #402]	@ 0x192
43b255a6:	f8bd 3008 	ldrh.w	r3, [sp, #8]
43b255aa:	f8a4 3194 	strh.w	r3, [r4, #404]	@ 0x194
43b255ae:	f8bd 300a 	ldrh.w	r3, [sp, #10]
43b255b2:	f8a4 3190 	strh.w	r3, [r4, #400]	@ 0x190
43b255b6:	f89d 300c 	ldrb.w	r3, [sp, #12]
43b255ba:	f884 30e3 	strb.w	r3, [r4, #227]	@ 0xe3
43b255be:	b005      	add	sp, #20
43b255c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
43b255c2:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
43b255c6:	4605      	mov	r5, r0
43b255c8:	f892 70e1 	ldrb.w	r7, [r2, #225]	@ 0xe1
43b255cc:	b08a      	sub	sp, #40	@ 0x28
43b255ce:	460e      	mov	r6, r1
43b255d0:	f8d0 92b4 	ldr.w	r9, [r0, #692]	@ 0x2b4
43b255d4:	ab07      	add	r3, sp, #28
43b255d6:	f8b2 028a 	ldrh.w	r0, [r2, #650]	@ 0x28a
43b255da:	4614      	mov	r4, r2
43b255dc:	4639      	mov	r1, r7
43b255de:	4632      	mov	r2, r6
43b255e0:	f7ff fefe 	bl	0x43b253e0
43b255e4:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
43b255e8:	2b02      	cmp	r3, #2
43b255ea:	d128      	bne.n	0x43b2563e
43b255ec:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
43b255f0:	2b01      	cmp	r3, #1
43b255f2:	d024      	beq.n	0x43b2563e
43b255f4:	4628      	mov	r0, r5
43b255f6:	f50b f86f 	bl	0x438306d8
43b255fa:	f8b4 106c 	ldrh.w	r1, [r4, #108]	@ 0x6c
43b255fe:	f8b4 206e 	ldrh.w	r2, [r4, #110]	@ 0x6e
43b25602:	4680      	mov	r8, r0
43b25604:	f8b4 028a 	ldrh.w	r0, [r4, #650]	@ 0x28a
43b25608:	4440      	add	r0, r8
43b2560a:	b280      	uxth	r0, r0
43b2560c:	f7ff fee0 	bl	0x43b253d0
43b25610:	4639      	mov	r1, r7
43b25612:	4632      	mov	r2, r6
43b25614:	ab04      	add	r3, sp, #16
43b25616:	f7ff fee3 	bl	0x43b253e0
43b2561a:	f8b4 328a 	ldrh.w	r3, [r4, #650]	@ 0x28a
43b2561e:	f8b4 106c 	ldrh.w	r1, [r4, #108]	@ 0x6c
43b25622:	ebc8 0803 	rsb	r8, r8, r3
43b25626:	f8b4 206e 	ldrh.w	r2, [r4, #110]	@ 0x6e
43b2562a:	fa1f f088 	uxth.w	r0, r8
43b2562e:	f7ff fecf 	bl	0x43b253d0
43b25632:	4639      	mov	r1, r7
43b25634:	4632      	mov	r2, r6
43b25636:	ab01      	add	r3, sp, #4
43b25638:	f7ff fed2 	bl	0x43b253e0
43b2563c:	e008      	b.n	0x43b25650
43b2563e:	ab07      	add	r3, sp, #28
43b25640:	ae04      	add	r6, sp, #16
43b25642:	e893 0007 	ldmia.w	r3, {r0, r1, r2}
43b25646:	c603      	stmia	r6!, {r0, r1}
43b25648:	8032      	strh	r2, [r6, #0]
43b2564a:	ae01      	add	r6, sp, #4
43b2564c:	c603      	stmia	r6!, {r0, r1}
43b2564e:	8032      	strh	r2, [r6, #0]
43b25650:	f8bd 001e 	ldrh.w	r0, [sp, #30]
43b25654:	f50a fbd8 	bl	0x4382fe08
43b25658:	2801      	cmp	r0, #1
43b2565a:	d072      	beq.n	0x43b25742
43b2565c:	4648      	mov	r0, r9
43b2565e:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
43b25662:	f7e2 f88d 	bl	0x43b07780
43b25666:	2802      	cmp	r0, #2
43b25668:	d16b      	bne.n	0x43b25742
43b2566a:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
43b2566e:	2b02      	cmp	r3, #2
43b25670:	d001      	beq.n	0x43b25676
43b25672:	2b17      	cmp	r3, #23
43b25674:	d165      	bne.n	0x43b25742
43b25676:	4628      	mov	r0, r5
43b25678:	f50b f82e 	bl	0x438306d8
43b2567c:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
43b2567e:	2b03      	cmp	r3, #3
43b25680:	d135      	bne.n	0x43b256ee
43b25682:	f8bd 301c 	ldrh.w	r3, [sp, #28]
43b25686:	f8b5 26ae 	ldrh.w	r2, [r5, #1710]	@ 0x6ae
43b2568a:	f8b5 60b6 	ldrh.w	r6, [r5, #182]	@ 0xb6
43b2568e:	18d2      	adds	r2, r2, r3
43b25690:	f8b5 70b4 	ldrh.w	r7, [r5, #180]	@ 0xb4
43b25694:	f8bd 9010 	ldrh.w	r9, [sp, #16]
43b25698:	4631      	mov	r1, r6
43b2569a:	f8bd a004 	ldrh.w	sl, [sp, #4]
43b2569e:	b292      	uxth	r2, r2
43b256a0:	4481      	add	r9, r0
43b256a2:	ebc0 0a0a 	rsb	sl, r0, sl
43b256a6:	4638      	mov	r0, r7
43b256a8:	f7b5 fd13 	bl	0x43adb0d2
43b256ac:	fa1f f989 	uxth.w	r9, r9
43b256b0:	4631      	mov	r1, r6
43b256b2:	464a      	mov	r2, r9
43b256b4:	fa1f fa8a 	uxth.w	sl, sl
43b256b8:	4680      	mov	r8, r0
43b256ba:	f8ad 001c 	strh.w	r0, [sp, #28]
43b256be:	4638      	mov	r0, r7
43b256c0:	f7b5 fd07 	bl	0x43adb0d2
43b256c4:	4631      	mov	r1, r6
43b256c6:	4652      	mov	r2, sl
43b256c8:	f8ad 0010 	strh.w	r0, [sp, #16]
43b256cc:	4638      	mov	r0, r7
43b256ce:	f7b5 fd00 	bl	0x43adb0d2
43b256d2:	f8b5 150e 	ldrh.w	r1, [r5, #1294]	@ 0x50e
43b256d6:	f8ad 0004 	strh.w	r0, [sp, #4]
43b256da:	4640      	mov	r0, r8
43b256dc:	f7b5 fbde 	bl	0x43adae9c
43b256e0:	f8bd 301e 	ldrh.w	r3, [sp, #30]
43b256e4:	4283      	cmp	r3, r0
43b256e6:	d92c      	bls.n	0x43b25742
43b256e8:	f8ad 001e 	strh.w	r0, [sp, #30]
43b256ec:	e029      	b.n	0x43b25742
43b256ee:	bb43      	cbnz	r3, 0x43b25742
43b256f0:	f8bd 301e 	ldrh.w	r3, [sp, #30]
43b256f4:	f8b5 26ae 	ldrh.w	r2, [r5, #1710]	@ 0x6ae
43b256f8:	f8b5 60c2 	ldrh.w	r6, [r5, #194]	@ 0xc2
43b256fc:	18d2      	adds	r2, r2, r3
43b256fe:	f8b5 70c0 	ldrh.w	r7, [r5, #192]	@ 0xc0
43b25702:	f8bd 8012 	ldrh.w	r8, [sp, #18]
43b25706:	4631      	mov	r1, r6
43b25708:	f8bd a006 	ldrh.w	sl, [sp, #6]
43b2570c:	b292      	uxth	r2, r2
43b2570e:	4480      	add	r8, r0
43b25710:	ebc0 0a0a 	rsb	sl, r0, sl
43b25714:	4638      	mov	r0, r7
43b25716:	f7b5 fcdc 	bl	0x43adb0d2
43b2571a:	fa1f f888 	uxth.w	r8, r8
43b2571e:	4631      	mov	r1, r6
43b25720:	4642      	mov	r2, r8
43b25722:	fa1f fa8a 	uxth.w	sl, sl
43b25726:	f8ad 001e 	strh.w	r0, [sp, #30]
43b2572a:	4638      	mov	r0, r7
43b2572c:	f7b5 fcd1 	bl	0x43adb0d2
43b25730:	4631      	mov	r1, r6
43b25732:	4652      	mov	r2, sl
43b25734:	f8ad 0012 	strh.w	r0, [sp, #18]
43b25738:	4638      	mov	r0, r7
43b2573a:	f7b5 fcca 	bl	0x43adb0d2
43b2573e:	f8ad 0006 	strh.w	r0, [sp, #6]
43b25742:	f8bd 301c 	ldrh.w	r3, [sp, #28]
43b25746:	f8a4 3136 	strh.w	r3, [r4, #310]	@ 0x136
43b2574a:	f8bd 301e 	ldrh.w	r3, [sp, #30]
43b2574e:	f8a4 313a 	strh.w	r3, [r4, #314]	@ 0x13a
43b25752:	f8bd 3020 	ldrh.w	r3, [sp, #32]
43b25756:	f8a4 313c 	strh.w	r3, [r4, #316]	@ 0x13c
43b2575a:	f8bd 3022 	ldrh.w	r3, [sp, #34]	@ 0x22
43b2575e:	f8a4 3138 	strh.w	r3, [r4, #312]	@ 0x138
43b25762:	f89d 3024 	ldrb.w	r3, [sp, #36]	@ 0x24
43b25766:	f884 30e1 	strb.w	r3, [r4, #225]	@ 0xe1
43b2576a:	f8bd 3010 	ldrh.w	r3, [sp, #16]
43b2576e:	f8a4 316e 	strh.w	r3, [r4, #366]	@ 0x16e
43b25772:	f8bd 3012 	ldrh.w	r3, [sp, #18]
43b25776:	f8a4 3172 	strh.w	r3, [r4, #370]	@ 0x172
43b2577a:	f8bd 3014 	ldrh.w	r3, [sp, #20]
43b2577e:	f8a4 3174 	strh.w	r3, [r4, #372]	@ 0x174
43b25782:	f8bd 3016 	ldrh.w	r3, [sp, #22]
43b25786:	f8a4 3170 	strh.w	r3, [r4, #368]	@ 0x170
43b2578a:	f8bd 3004 	ldrh.w	r3, [sp, #4]
43b2578e:	f8a4 3176 	strh.w	r3, [r4, #374]	@ 0x176
43b25792:	f8bd 3006 	ldrh.w	r3, [sp, #6]
43b25796:	f8a4 317a 	strh.w	r3, [r4, #378]	@ 0x17a
43b2579a:	f8bd 3008 	ldrh.w	r3, [sp, #8]
43b2579e:	f8a4 317c 	strh.w	r3, [r4, #380]	@ 0x17c
43b257a2:	f8bd 300a 	ldrh.w	r3, [sp, #10]
43b257a6:	f8a4 3178 	strh.w	r3, [r4, #376]	@ 0x178
43b257aa:	b00a      	add	sp, #40	@ 0x28
43b257ac:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
43b257b0:	b5f0      	push	{r4, r5, r6, r7, lr}
43b257b2:	4605      	mov	r5, r0
43b257b4:	b085      	sub	sp, #20
43b257b6:	460e      	mov	r6, r1
43b257b8:	f8d0 02b4 	ldr.w	r0, [r0, #692]	@ 0x2b4
43b257bc:	4614      	mov	r4, r2
43b257be:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
43b257c2:	f892 70e0 	ldrb.w	r7, [r2, #224]	@ 0xe0
43b257c6:	f7e1 ffdb 	bl	0x43b07780
43b257ca:	2802      	cmp	r0, #2
43b257cc:	d115      	bne.n	0x43b257fa
43b257ce:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
43b257d2:	2b17      	cmp	r3, #23
43b257d4:	d111      	bne.n	0x43b257fa
43b257d6:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
43b257d8:	b97b      	cbnz	r3, 0x43b257fa
43b257da:	f8b5 06ae 	ldrh.w	r0, [r5, #1710]	@ 0x6ae
43b257de:	f8b4 3288 	ldrh.w	r3, [r4, #648]	@ 0x288
43b257e2:	f8b4 1072 	ldrh.w	r1, [r4, #114]	@ 0x72
43b257e6:	18c0      	adds	r0, r0, r3
43b257e8:	f8b4 2074 	ldrh.w	r2, [r4, #116]	@ 0x74
43b257ec:	b280      	uxth	r0, r0
43b257ee:	f8a4 0288 	strh.w	r0, [r4, #648]	@ 0x288
43b257f2:	f7ff fded 	bl	0x43b253d0
43b257f6:	f8a4 0288 	strh.w	r0, [r4, #648]	@ 0x288
43b257fa:	ab01      	add	r3, sp, #4
43b257fc:	f8b4 0288 	ldrh.w	r0, [r4, #648]	@ 0x288
43b25800:	4639      	mov	r1, r7
43b25802:	4632      	mov	r2, r6
43b25804:	f7ff fdec 	bl	0x43b253e0
43b25808:	f8bd 3004 	ldrh.w	r3, [sp, #4]
43b2580c:	f8a4 317e 	strh.w	r3, [r4, #382]	@ 0x17e
43b25810:	f8bd 3006 	ldrh.w	r3, [sp, #6]
43b25814:	f8a4 3182 	strh.w	r3, [r4, #386]	@ 0x182
43b25818:	f8bd 3008 	ldrh.w	r3, [sp, #8]
43b2581c:	f8a4 3184 	strh.w	r3, [r4, #388]	@ 0x184
43b25820:	f8bd 300a 	ldrh.w	r3, [sp, #10]
43b25824:	f8a4 3180 	strh.w	r3, [r4, #384]	@ 0x180
43b25828:	f89d 300c 	ldrb.w	r3, [sp, #12]
43b2582c:	f884 30e0 	strb.w	r3, [r4, #224]	@ 0xe0
43b25830:	b005      	add	sp, #20
43b25832:	bdf0      	pop	{r4, r5, r6, r7, pc}
43b25834:	b508      	push	{r3, lr}
43b25836:	f7c2 f5af 	bl	0x436e8398
43b2583a:	3804      	subs	r0, #4
43b2583c:	bf18      	it	ne
43b2583e:	2001      	movne	r0, #1
43b25840:	bd08      	pop	{r3, pc}
43b25842:	2200      	movs	r2, #0
43b25844:	8002      	strh	r2, [r0, #0]
43b25846:	6042      	str	r2, [r0, #4]
43b25848:	4770      	bx	lr
43b2584a:	2300      	movs	r3, #0
43b2584c:	8003      	strh	r3, [r0, #0]
43b2584e:	6043      	str	r3, [r0, #4]
43b25850:	4770      	bx	lr
43b25852:	b510      	push	{r4, lr}
43b25854:	460c      	mov	r4, r1
43b25856:	f5ce fdeb 	bl	0x438f4430
43b2585a:	b138      	cbz	r0, 0x43b2586c
43b2585c:	2011      	movs	r0, #17
43b2585e:	f9b4 1002 	ldrsh.w	r1, [r4, #2]
43b25862:	2200      	movs	r2, #0
43b25864:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
43b25868:	f7ea b800 	b.w	0x43b0f86c
43b2586c:	bd10      	pop	{r4, pc}
43b2586e:	b510      	push	{r4, lr}
43b25870:	f5ce fdde 	bl	0x438f4430
43b25874:	2100      	movs	r1, #0
43b25876:	2013      	movs	r0, #19
43b25878:	460a      	mov	r2, r1
43b2587a:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
43b2587e:	f7e9 bff5 	b.w	0x43b0f86c
43b25882:	b570      	push	{r4, r5, r6, lr}
43b25884:	460c      	mov	r4, r1
43b25886:	2100      	movs	r1, #0
43b25888:	4605      	mov	r5, r0
43b2588a:	460a      	mov	r2, r1
43b2588c:	2012      	movs	r0, #18
43b2588e:	f7e9 ffed 	bl	0x43b0f86c
43b25892:	4628      	mov	r0, r5
43b25894:	4621      	mov	r1, r4
43b25896:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
43b2589a:	f5ce bdfb 	b.w	0x438f4494
43b2589e:	b570      	push	{r4, r5, r6, lr}
43b258a0:	460c      	mov	r4, r1
43b258a2:	2100      	movs	r1, #0
43b258a4:	4605      	mov	r5, r0
43b258a6:	460a      	mov	r2, r1
43b258a8:	2014      	movs	r0, #20
43b258aa:	f7e9 ffdf 	bl	0x43b0f86c
43b258ae:	4628      	mov	r0, r5
43b258b0:	4621      	mov	r1, r4
43b258b2:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
43b258b6:	f5ce be09 	b.w	0x438f44cc
43b258ba:	b573      	push	{r0, r1, r4, r5, r6, lr}
43b258bc:	4606      	mov	r6, r0
43b258be:	460d      	mov	r5, r1
43b258c0:	4614      	mov	r4, r2
43b258c2:	2010      	movs	r0, #16
43b258c4:	f9b2 1000 	ldrsh.w	r1, [r2]
43b258c8:	78d2      	ldrb	r2, [r2, #3]
43b258ca:	f7e9 ffcf 	bl	0x43b0f86c
43b258ce:	2300      	movs	r3, #0
43b258d0:	4630      	mov	r0, r6
43b258d2:	9300      	str	r3, [sp, #0]
43b258d4:	4629      	mov	r1, r5
43b258d6:	4622      	mov	r2, r4
43b258d8:	3303      	adds	r3, #3
43b258da:	f5ce fe13 	bl	0x438f4504
43b258de:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}
43b258e0:	b573      	push	{r0, r1, r4, r5, r6, lr}
43b258e2:	4606      	mov	r6, r0
43b258e4:	460d      	mov	r5, r1
43b258e6:	4614      	mov	r4, r2
43b258e8:	2010      	movs	r0, #16
43b258ea:	f9b2 1000 	ldrsh.w	r1, [r2]
43b258ee:	78d2      	ldrb	r2, [r2, #3]
43b258f0:	f7e9 ffbc 	bl	0x43b0f86c
43b258f4:	2301      	movs	r3, #1
43b258f6:	4630      	mov	r0, r6
43b258f8:	9300      	str	r3, [sp, #0]
43b258fa:	4629      	mov	r1, r5
43b258fc:	4622      	mov	r2, r4
43b258fe:	18db      	adds	r3, r3, r3
43b25900:	f5ce fe00 	bl	0x438f4504
43b25904:	bd7c      	pop	{r2, r3, r4, r5, r6, pc}
43b25906:	2300      	movs	r3, #0
43b25908:	2200      	movs	r2, #0
43b2590a:	18c1      	adds	r1, r0, r3
43b2590c:	50c2      	str	r2, [r0, r3]
43b2590e:	330c      	adds	r3, #12
43b25910:	2b48      	cmp	r3, #72	@ 0x48
43b25912:	604a      	str	r2, [r1, #4]
43b25914:	608a      	str	r2, [r1, #8]
43b25916:	d1f7      	bne.n	0x43b25908
43b25918:	4770      	bx	lr
43b2591a:	b530      	push	{r4, r5, lr}
43b2591c:	240c      	movs	r4, #12
43b2591e:	4361      	muls	r1, r4
43b25920:	1845      	adds	r5, r0, r1
43b25922:	5042      	str	r2, [r0, r1]
43b25924:	606b      	str	r3, [r5, #4]
43b25926:	60aa      	str	r2, [r5, #8]
43b25928:	bd30      	pop	{r4, r5, pc}
43b2592a:	4603      	mov	r3, r0
43b2592c:	200c      	movs	r0, #12
43b2592e:	b510      	push	{r4, lr}
43b25930:	4341      	muls	r1, r0
43b25932:	185c      	adds	r4, r3, r1
43b25934:	585b      	ldr	r3, [r3, r1]
43b25936:	68a0      	ldr	r0, [r4, #8]
43b25938:	6861      	ldr	r1, [r4, #4]
43b2593a:	1ac3      	subs	r3, r0, r3
43b2593c:	1acb      	subs	r3, r1, r3
43b2593e:	4293      	cmp	r3, r2
43b25940:	d305      	bcc.n	0x43b2594e
43b25942:	3203      	adds	r2, #3
43b25944:	f022 0203 	bic.w	r2, r2, #3
43b25948:	1812      	adds	r2, r2, r0
43b2594a:	60a2      	str	r2, [r4, #8]
43b2594c:	bd10      	pop	{r4, pc}
43b2594e:	2000      	movs	r0, #0
43b25950:	bd10      	pop	{r4, pc}
43b25952:	230c      	movs	r3, #12
43b25954:	434b      	muls	r3, r1
43b25956:	18c2      	adds	r2, r0, r3
43b25958:	58c3      	ldr	r3, [r0, r3]
43b2595a:	6093      	str	r3, [r2, #8]
43b2595c:	4770      	bx	lr
43b2595e:	b510      	push	{r4, lr}
43b25960:	4604      	mov	r4, r0
43b25962:	f5ce fe65 	bl	0x438f4630
43b25966:	4620      	mov	r0, r4
43b25968:	f68e fc62 	bl	0x439b4230
43b2596c:	4620      	mov	r0, r4
43b2596e:	bd10      	pop	{r4, pc}
43b25970:	ee07 0a90 	vmov	s15, r0
43b25974:	eef0 7ae7 	vabs.f32	s15, s15
43b25978:	ee17 0a90 	vmov	r0, s15
43b2597c:	4770      	bx	lr
43b2597e:	7903      	ldrb	r3, [r0, #4]
43b25980:	b11b      	cbz	r3, 0x43b2598a
43b25982:	2300      	movs	r3, #0
43b25984:	7103      	strb	r3, [r0, #4]
43b25986:	2001      	movs	r0, #1
43b25988:	4770      	bx	lr
43b2598a:	4618      	mov	r0, r3
43b2598c:	4770      	bx	lr
43b2598e:	f8d0 2090 	ldr.w	r2, [r0, #144]	@ 0x90
43b25992:	4603      	mov	r3, r0
43b25994:	3330      	adds	r3, #48	@ 0x30
43b25996:	f100 0064 	add.w	r0, r0, #100	@ 0x64
43b2599a:	8911      	ldrh	r1, [r2, #8]
43b2599c:	8952      	ldrh	r2, [r2, #10]
43b2599e:	f001 bf76 	b.w	0x43b2788e
43b259a2:	b507      	push	{r0, r1, r2, lr}
43b259a4:	f100 0130 	add.w	r1, r0, #48	@ 0x30
43b259a8:	f8d0 2090 	ldr.w	r2, [r0, #144]	@ 0x90
43b259ac:	3064      	adds	r0, #100	@ 0x64
43b259ae:	8a93      	ldrh	r3, [r2, #20]
43b259b0:	9100      	str	r1, [sp, #0]
43b259b2:	68d1      	ldr	r1, [r2, #12]
43b259b4:	6912      	ldr	r2, [r2, #16]
43b259b6:	f001 fe26 	bl	0x43b27606
43b259ba:	2001      	movs	r0, #1
43b259bc:	bd0e      	pop	{r1, r2, r3, pc}
43b259be:	6880      	ldr	r0, [r0, #8]
43b259c0:	3800      	subs	r0, #0
43b259c2:	bf18      	it	ne
43b259c4:	2001      	movne	r0, #1
43b259c6:	4770      	bx	lr
43b259c8:	2200      	movs	r2, #0
43b259ca:	6002      	str	r2, [r0, #0]
43b259cc:	6042      	str	r2, [r0, #4]
43b259ce:	6082      	str	r2, [r0, #8]
43b259d0:	4770      	bx	lr
43b259d2:	2200      	movs	r2, #0
43b259d4:	6002      	str	r2, [r0, #0]
43b259d6:	6042      	str	r2, [r0, #4]
43b259d8:	6082      	str	r2, [r0, #8]
43b259da:	4770      	bx	lr
43b259dc:	2200      	movs	r2, #0
43b259de:	6002      	str	r2, [r0, #0]
43b259e0:	6042      	str	r2, [r0, #4]
43b259e2:	6082      	str	r2, [r0, #8]
43b259e4:	4770      	bx	lr
43b259e6:	2300      	movs	r3, #0
43b259e8:	6081      	str	r1, [r0, #8]
43b259ea:	6042      	str	r2, [r0, #4]
43b259ec:	6003      	str	r3, [r0, #0]
43b259ee:	4770      	bx	lr
43b259f0:	2300      	movs	r3, #0
43b259f2:	6081      	str	r1, [r0, #8]
43b259f4:	6042      	str	r2, [r0, #4]
43b259f6:	6003      	str	r3, [r0, #0]
43b259f8:	4770      	bx	lr
43b259fa:	2300      	movs	r3, #0
43b259fc:	6081      	str	r1, [r0, #8]
43b259fe:	6042      	str	r2, [r0, #4]
