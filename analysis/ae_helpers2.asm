
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

43b21720 <.data+0x5e0720>:
43b21720:	b510      	push	{r4, lr}
43b21722:	4604      	mov	r4, r0
43b21724:	f7ff ff77 	bl	0x43b21616
43b21728:	4284      	cmp	r4, r0
43b2172a:	d301      	bcc.n	0x43b21730
43b2172c:	1e44      	subs	r4, r0, #1
43b2172e:	b2e4      	uxtb	r4, r4
43b21730:	4620      	mov	r0, r4
43b21732:	2100      	movs	r1, #0
43b21734:	e8bd 4010 	ldmia.w	sp!, {r4, lr}
43b21738:	f7ce b4bc 	b.w	0x436f00b4
43b2173c:	4281      	cmp	r1, r0
43b2173e:	bfa8      	it	ge
43b21740:	4608      	movge	r0, r1
43b21742:	4770      	bx	lr
43b21744:	2b01      	cmp	r3, #1
43b21746:	e92d 4ff8 	stmdb	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
43b2174a:	4605      	mov	r5, r0
43b2174c:	460c      	mov	r4, r1
43b2174e:	4616      	mov	r6, r2
43b21750:	d10d      	bne.n	0x43b2176e
43b21752:	3b01      	subs	r3, #1
43b21754:	e007      	b.n	0x43b21766
43b21756:	f836 2b02 	ldrh.w	r2, [r6], #2
43b2175a:	42a2      	cmp	r2, r4
43b2175c:	bf88      	it	hi
43b2175e:	f826 4c02 	strhhi.w	r4, [r6, #-2]
43b21762:	3301      	adds	r3, #1
43b21764:	b29b      	uxth	r3, r3
43b21766:	42ab      	cmp	r3, r5
43b21768:	d3f5      	bcc.n	0x43b21756
43b2176a:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b2176e:	2b02      	cmp	r3, #2
43b21770:	d10d      	bne.n	0x43b2178e
43b21772:	3b02      	subs	r3, #2
43b21774:	e007      	b.n	0x43b21786
43b21776:	f836 2b02 	ldrh.w	r2, [r6], #2
43b2177a:	42a2      	cmp	r2, r4
43b2177c:	bf38      	it	cc
43b2177e:	f826 4c02 	strhcc.w	r4, [r6, #-2]
43b21782:	3301      	adds	r3, #1
43b21784:	b29b      	uxth	r3, r3
43b21786:	42ab      	cmp	r3, r5
43b21788:	d3f5      	bcc.n	0x43b21776
43b2178a:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b2178e:	2b03      	cmp	r3, #3
43b21790:	d10b      	bne.n	0x43b217aa
43b21792:	3b03      	subs	r3, #3
43b21794:	e005      	b.n	0x43b217a2
43b21796:	3301      	adds	r3, #1
43b21798:	8832      	ldrh	r2, [r6, #0]
43b2179a:	b29b      	uxth	r3, r3
43b2179c:	18a2      	adds	r2, r4, r2
43b2179e:	f826 2b02 	strh.w	r2, [r6], #2
43b217a2:	42ab      	cmp	r3, r5
43b217a4:	d3f7      	bcc.n	0x43b21796
43b217a6:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b217aa:	2b04      	cmp	r3, #4
43b217ac:	d110      	bne.n	0x43b217d0
43b217ae:	1e43      	subs	r3, r0, #1
43b217b0:	f832 2013 	ldrh.w	r2, [r2, r3, lsl #1]
43b217b4:	2300      	movs	r3, #0
43b217b6:	e007      	b.n	0x43b217c8
43b217b8:	f836 1b02 	ldrh.w	r1, [r6], #2
43b217bc:	4291      	cmp	r1, r2
43b217be:	bf08      	it	eq
43b217c0:	f826 4c02 	strheq.w	r4, [r6, #-2]
43b217c4:	3301      	adds	r3, #1
43b217c6:	b29b      	uxth	r3, r3
43b217c8:	42ab      	cmp	r3, r5
43b217ca:	d3f5      	bcc.n	0x43b217b8
43b217cc:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b217d0:	2b05      	cmp	r3, #5
43b217d2:	d10e      	bne.n	0x43b217f2
43b217d4:	8812      	ldrh	r2, [r2, #0]
43b217d6:	3b05      	subs	r3, #5
43b217d8:	e007      	b.n	0x43b217ea
43b217da:	f836 1b02 	ldrh.w	r1, [r6], #2
43b217de:	4291      	cmp	r1, r2
43b217e0:	bf08      	it	eq
43b217e2:	f826 4c02 	strheq.w	r4, [r6, #-2]
43b217e6:	3301      	adds	r3, #1
43b217e8:	b29b      	uxth	r3, r3
43b217ea:	42ab      	cmp	r3, r5
43b217ec:	d3f5      	bcc.n	0x43b217da
43b217ee:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b217f2:	2b06      	cmp	r3, #6
43b217f4:	d10c      	bne.n	0x43b21810
43b217f6:	3b06      	subs	r3, #6
43b217f8:	e005      	b.n	0x43b21806
43b217fa:	3301      	adds	r3, #1
43b217fc:	8832      	ldrh	r2, [r6, #0]
43b217fe:	b29b      	uxth	r3, r3
43b21800:	1b12      	subs	r2, r2, r4
43b21802:	f826 2b02 	strh.w	r2, [r6], #2
43b21806:	1e6a      	subs	r2, r5, #1
43b21808:	4293      	cmp	r3, r2
43b2180a:	dbf6      	blt.n	0x43b217fa
43b2180c:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b21810:	2b07      	cmp	r3, #7
43b21812:	d111      	bne.n	0x43b21838
43b21814:	8813      	ldrh	r3, [r2, #0]
43b21816:	2700      	movs	r7, #0
43b21818:	1acc      	subs	r4, r1, r3
43b2181a:	b2a4      	uxth	r4, r4
43b2181c:	e008      	b.n	0x43b21830
43b2181e:	8830      	ldrh	r0, [r6, #0]
43b21820:	3701      	adds	r7, #1
43b21822:	fa00 f084 	sxtah	r0, r0, r4
43b21826:	b2bf      	uxth	r7, r7
43b21828:	f7ff ff66 	bl	0x43b216f8
43b2182c:	f826 0b02 	strh.w	r0, [r6], #2
43b21830:	42af      	cmp	r7, r5
43b21832:	d3f4      	bcc.n	0x43b2181e
43b21834:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b21838:	2b08      	cmp	r3, #8
43b2183a:	d11d      	bne.n	0x43b21878
43b2183c:	8811      	ldrh	r1, [r2, #0]
43b2183e:	3b08      	subs	r3, #8
43b21840:	461f      	mov	r7, r3
43b21842:	1a64      	subs	r4, r4, r1
43b21844:	b2a4      	uxth	r4, r4
43b21846:	e006      	b.n	0x43b21856
43b21848:	f832 0b02 	ldrh.w	r0, [r2], #2
43b2184c:	4288      	cmp	r0, r1
43b2184e:	bf08      	it	eq
43b21850:	b2df      	uxtbeq	r7, r3
43b21852:	3301      	adds	r3, #1
43b21854:	b29b      	uxth	r3, r3
43b21856:	42ab      	cmp	r3, r5
43b21858:	d3f6      	bcc.n	0x43b21848
43b2185a:	2500      	movs	r5, #0
43b2185c:	e008      	b.n	0x43b21870
43b2185e:	8830      	ldrh	r0, [r6, #0]
43b21860:	3501      	adds	r5, #1
43b21862:	fa00 f084 	sxtah	r0, r0, r4
43b21866:	b2ad      	uxth	r5, r5
43b21868:	f7ff ff46 	bl	0x43b216f8
43b2186c:	f826 0b02 	strh.w	r0, [r6], #2
43b21870:	42bd      	cmp	r5, r7
43b21872:	d9f4      	bls.n	0x43b2185e
43b21874:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b21878:	2b09      	cmp	r3, #9
43b2187a:	d123      	bne.n	0x43b218c4
43b2187c:	8031      	strh	r1, [r6, #0]
43b2187e:	8851      	ldrh	r1, [r2, #2]
43b21880:	1a64      	subs	r4, r4, r1
43b21882:	b2a4      	uxth	r4, r4
43b21884:	b223      	sxth	r3, r4
43b21886:	2b00      	cmp	r3, #0
43b21888:	f340 8086 	ble.w	0x43b21998
43b2188c:	2301      	movs	r3, #1
43b2188e:	2700      	movs	r7, #0
43b21890:	e006      	b.n	0x43b218a0
43b21892:	f832 0f02 	ldrh.w	r0, [r2, #2]!
43b21896:	4288      	cmp	r0, r1
43b21898:	bf08      	it	eq
43b2189a:	b2df      	uxtbeq	r7, r3
43b2189c:	3301      	adds	r3, #1
43b2189e:	b29b      	uxth	r3, r3
43b218a0:	42ab      	cmp	r3, r5
43b218a2:	d3f6      	bcc.n	0x43b21892
43b218a4:	2501      	movs	r5, #1
43b218a6:	e009      	b.n	0x43b218bc
43b218a8:	f836 0015 	ldrh.w	r0, [r6, r5, lsl #1]
43b218ac:	fa00 f084 	sxtah	r0, r0, r4
43b218b0:	f7ff ff22 	bl	0x43b216f8
43b218b4:	f826 0015 	strh.w	r0, [r6, r5, lsl #1]
43b218b8:	3501      	adds	r5, #1
43b218ba:	b2ad      	uxth	r5, r5
43b218bc:	42bd      	cmp	r5, r7
43b218be:	d9f3      	bls.n	0x43b218a8
43b218c0:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b218c4:	2b0a      	cmp	r3, #10
43b218c6:	d117      	bne.n	0x43b218f8
43b218c8:	1e43      	subs	r3, r0, #1
43b218ca:	f832 3013 	ldrh.w	r3, [r2, r3, lsl #1]
43b218ce:	1a5c      	subs	r4, r3, r1
43b218d0:	2300      	movs	r3, #0
43b218d2:	b2a4      	uxth	r4, r4
43b218d4:	b2a1      	uxth	r1, r4
43b218d6:	e00b      	b.n	0x43b218f0
43b218d8:	f836 2b02 	ldrh.w	r2, [r6], #2
43b218dc:	b208      	sxth	r0, r1
43b218de:	4282      	cmp	r2, r0
43b218e0:	bfcc      	ite	gt
43b218e2:	ebc4 0202 	rsbgt	r2, r4, r2
43b218e6:	2200      	movle	r2, #0
43b218e8:	3301      	adds	r3, #1
43b218ea:	f826 2c02 	strh.w	r2, [r6, #-2]
43b218ee:	b29b      	uxth	r3, r3
43b218f0:	42ab      	cmp	r3, r5
43b218f2:	d3f1      	bcc.n	0x43b218d8
43b218f4:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b218f8:	2b0b      	cmp	r3, #11
43b218fa:	d001      	beq.n	0x43b21900
43b218fc:	2300      	movs	r3, #0
43b218fe:	e049      	b.n	0x43b21994
43b21900:	8811      	ldrh	r1, [r2, #0]
43b21902:	2300      	movs	r3, #0
43b21904:	4691      	mov	r9, r2
43b21906:	4698      	mov	r8, r3
43b21908:	ebc1 0a04 	rsb	sl, r1, r4
43b2190c:	fa1f fa8a 	uxth.w	sl, sl
43b21910:	e007      	b.n	0x43b21922
43b21912:	f832 0b02 	ldrh.w	r0, [r2], #2
43b21916:	4288      	cmp	r0, r1
43b21918:	bf08      	it	eq
43b2191a:	fa5f f883 	uxtbeq.w	r8, r3
43b2191e:	3301      	adds	r3, #1
43b21920:	b29b      	uxth	r3, r3
43b21922:	42ab      	cmp	r3, r5
43b21924:	d3f5      	bcc.n	0x43b21912
43b21926:	2700      	movs	r7, #0
43b21928:	e009      	b.n	0x43b2193e
43b2192a:	f836 0017 	ldrh.w	r0, [r6, r7, lsl #1]
43b2192e:	fa00 f08a 	sxtah	r0, r0, sl
43b21932:	f7ff fee1 	bl	0x43b216f8
43b21936:	f826 0017 	strh.w	r0, [r6, r7, lsl #1]
43b2193a:	3701      	adds	r7, #1
43b2193c:	b2bf      	uxth	r7, r7
43b2193e:	4547      	cmp	r7, r8
43b21940:	d9f3      	bls.n	0x43b2192a
43b21942:	2700      	movs	r7, #0
43b21944:	46ba      	mov	sl, r7
43b21946:	46bb      	mov	fp, r7
43b21948:	e00c      	b.n	0x43b21964
43b2194a:	f839 0b02 	ldrh.w	r0, [r9], #2
43b2194e:	42a0      	cmp	r0, r4
43b21950:	d206      	bcs.n	0x43b21960
43b21952:	4651      	mov	r1, sl
43b21954:	1a20      	subs	r0, r4, r0
43b21956:	f7ff fef1 	bl	0x43b2173c
43b2195a:	46bb      	mov	fp, r7
43b2195c:	fa1f fa80 	uxth.w	sl, r0
43b21960:	3701      	adds	r7, #1
43b21962:	b2bf      	uxth	r7, r7
43b21964:	42af      	cmp	r7, r5
43b21966:	d3f0      	bcc.n	0x43b2194a
43b21968:	f108 0801 	add.w	r8, r8, #1
43b2196c:	e00a      	b.n	0x43b21984
43b2196e:	f836 0018 	ldrh.w	r0, [r6, r8, lsl #1]
43b21972:	4450      	add	r0, sl
43b21974:	f7ff fec0 	bl	0x43b216f8
43b21978:	f826 0018 	strh.w	r0, [r6, r8, lsl #1]
43b2197c:	f108 0801 	add.w	r8, r8, #1
43b21980:	fa1f f888 	uxth.w	r8, r8
43b21984:	45d8      	cmp	r8, fp
43b21986:	d9f2      	bls.n	0x43b2196e
43b21988:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b2198c:	3301      	adds	r3, #1
43b2198e:	f826 4b02 	strh.w	r4, [r6], #2
43b21992:	b29b      	uxth	r3, r3
43b21994:	42ab      	cmp	r3, r5
43b21996:	d3f9      	bcc.n	0x43b2198c
43b21998:	e8bd 8ff8 	ldmia.w	sp!, {r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
43b2199c:	4249      	negs	r1, r1
43b2199e:	f241 72f8 	movw	r2, #6136	@ 0x17f8
43b219a2:	f44f 5398 	mov.w	r3, #4864	@ 0x1300
43b219a6:	b249      	sxtb	r1, r1
43b219a8:	f5b7 bd94 	b.w	0x438d94d4
43b219ac:	2100      	movs	r1, #0
43b219ae:	f241 72f8 	movw	r2, #6136	@ 0x17f8
43b219b2:	f241 43e8 	movw	r3, #5352	@ 0x14e8
43b219b6:	f5b7 bd8d 	b.w	0x438d94d4
43b219ba:	f8d0 3424 	ldr.w	r3, [r0, #1060]	@ 0x424
43b219be:	b933      	cbnz	r3, 0x43b219ce
43b219c0:	f8d0 0328 	ldr.w	r0, [r0, #808]	@ 0x328
43b219c4:	f1d0 0001 	rsbs	r0, r0, #1
43b219c8:	bf38      	it	cc
43b219ca:	2000      	movcc	r0, #0
43b219cc:	4770      	bx	lr
43b219ce:	2000      	movs	r0, #0
43b219d0:	4770      	bx	lr
43b219d2:	4603      	mov	r3, r0
43b219d4:	b510      	push	{r4, lr}
43b219d6:	f8b0 4176 	ldrh.w	r4, [r0, #374]	@ 0x176
43b219da:	42a1      	cmp	r1, r4
43b219dc:	bf34      	ite	cc
43b219de:	4608      	movcc	r0, r1
43b219e0:	4620      	movcs	r0, r4
43b219e2:	f9b3 10e6 	ldrsh.w	r1, [r3, #230]	@ 0xe6
43b219e6:	b179      	cbz	r1, 0x43b21a08
43b219e8:	f8b3 1146 	ldrh.w	r1, [r3, #326]	@ 0x146
43b219ec:	f8b3 3136 	ldrh.w	r3, [r3, #310]	@ 0x136
43b219f0:	190c      	adds	r4, r1, r4
43b219f2:	1ae4      	subs	r4, r4, r3
43b219f4:	b2a4      	uxth	r4, r4
43b219f6:	428c      	cmp	r4, r1
43b219f8:	bf38      	it	cc
43b219fa:	4621      	movcc	r1, r4
43b219fc:	4281      	cmp	r1, r0
43b219fe:	bf38      	it	cc
43b21a00:	4608      	movcc	r0, r1
43b21a02:	4290      	cmp	r0, r2
43b21a04:	bf38      	it	cc
43b21a06:	4610      	movcc	r0, r2
43b21a08:	bd10      	pop	{r4, pc}
43b21a0a:	b570      	push	{r4, r5, r6, lr}
43b21a0c:	9d04      	ldr	r5, [sp, #16]
43b21a0e:	8806      	ldrh	r6, [r0, #0]
43b21a10:	9c05      	ldr	r4, [sp, #20]
43b21a12:	80a9      	strh	r1, [r5, #4]
43b21a14:	802e      	strh	r6, [r5, #0]
43b21a16:	8806      	ldrh	r6, [r0, #0]
43b21a18:	8899      	ldrh	r1, [r3, #4]
43b21a1a:	80ea      	strh	r2, [r5, #6]
43b21a1c:	8026      	strh	r6, [r4, #0]
43b21a1e:	8846      	ldrh	r6, [r0, #2]
