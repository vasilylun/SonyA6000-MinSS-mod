
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

438dd740 <.data+0x39c740>:
438dd740:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438dd744:	b0c1      	sub	sp, #260	@ 0x104
438dd746:	f8df 6b64 	ldr.w	r6, [pc, #2916]	@ 0x438de2ac
438dd74a:	460f      	mov	r7, r1
438dd74c:	930b      	str	r3, [sp, #44]	@ 0x2c
438dd74e:	4605      	mov	r5, r0
438dd750:	f8df 3b5c 	ldr.w	r3, [pc, #2908]	@ 0x438de2b0
438dd754:	447e      	add	r6, pc
438dd756:	9209      	str	r2, [sp, #36]	@ 0x24
438dd758:	f8d0 22bc 	ldr.w	r2, [r0, #700]	@ 0x2bc
438dd75c:	58f1      	ldr	r1, [r6, r3]
438dd75e:	9c4b      	ldr	r4, [sp, #300]	@ 0x12c
438dd760:	4689      	mov	r9, r1
438dd762:	890b      	ldrh	r3, [r1, #8]
438dd764:	b10a      	cbz	r2, 0x438dd76a
438dd766:	2a04      	cmp	r2, #4
438dd768:	d106      	bne.n	0x438dd778
438dd76a:	f8df 2b48 	ldr.w	r2, [pc, #2888]	@ 0x438de2b4
438dd76e:	58b2      	ldr	r2, [r6, r2]
438dd770:	6812      	ldr	r2, [r2, #0]
438dd772:	f8b2 2064 	ldrh.w	r2, [r2, #100]	@ 0x64
438dd776:	189b      	adds	r3, r3, r2
438dd778:	f8b5 050c 	ldrh.w	r0, [r5, #1292]	@ 0x50c
438dd77c:	b29b      	uxth	r3, r3
438dd77e:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438dd782:	9306      	str	r3, [sp, #24]
438dd784:	f8ad 10ea 	strh.w	r1, [sp, #234]	@ 0xea
438dd788:	f8ad 00e8 	strh.w	r0, [sp, #232]	@ 0xe8
438dd78c:	4628      	mov	r0, r5
438dd78e:	f22b fe47 	bl	0x43b09420
438dd792:	f8df 3b24 	ldr.w	r3, [pc, #2852]	@ 0x438de2b8
438dd796:	f856 a003 	ldr.w	sl, [r6, r3]
438dd79a:	f8df 3b20 	ldr.w	r3, [pc, #2848]	@ 0x438de2bc
438dd79e:	f856 b003 	ldr.w	fp, [r6, r3]
438dd7a2:	2800      	cmp	r0, #0
438dd7a4:	d065      	beq.n	0x438dd872
438dd7a6:	f895 3088 	ldrb.w	r3, [r5, #136]	@ 0x88
438dd7aa:	2b01      	cmp	r3, #1
438dd7ac:	d064      	beq.n	0x438dd878
438dd7ae:	f895 322a 	ldrb.w	r3, [r5, #554]	@ 0x22a
438dd7b2:	b1a3      	cbz	r3, 0x438dd7de
438dd7b4:	f89a 3068 	ldrb.w	r3, [sl, #104]	@ 0x68
438dd7b8:	b953      	cbnz	r3, 0x438dd7d0
438dd7ba:	4628      	mov	r0, r5
438dd7bc:	f241 58a5 	movw	r8, #5541	@ 0x15a5
438dd7c0:	f244 f8fb 	bl	0x43b219ba
438dd7c4:	f241 43a5 	movw	r3, #5285	@ 0x14a5
438dd7c8:	2800      	cmp	r0, #0
438dd7ca:	bf18      	it	ne
438dd7cc:	4698      	movne	r8, r3
438dd7ce:	e001      	b.n	0x438dd7d4
438dd7d0:	f241 48a5 	movw	r8, #5285	@ 0x14a5
438dd7d4:	f8d5 2248 	ldr.w	r2, [r5, #584]	@ 0x248
438dd7d8:	f241 73a5 	movw	r3, #6053	@ 0x17a5
438dd7dc:	e013      	b.n	0x438dd806
438dd7de:	f89a 3068 	ldrb.w	r3, [sl, #104]	@ 0x68
438dd7e2:	b953      	cbnz	r3, 0x438dd7fa
438dd7e4:	4628      	mov	r0, r5
438dd7e6:	f241 58e8 	movw	r8, #5608	@ 0x15e8
438dd7ea:	f244 f8e6 	bl	0x43b219ba
438dd7ee:	f241 43e8 	movw	r3, #5352	@ 0x14e8
438dd7f2:	2800      	cmp	r0, #0
438dd7f4:	bf18      	it	ne
438dd7f6:	4698      	movne	r8, r3
438dd7f8:	e001      	b.n	0x438dd7fe
438dd7fa:	f241 48e8 	movw	r8, #5352	@ 0x14e8
438dd7fe:	f8d5 2248 	ldr.w	r2, [r5, #584]	@ 0x248
438dd802:	f241 73e8 	movw	r3, #6120	@ 0x17e8
438dd806:	2a01      	cmp	r2, #1
438dd808:	bf08      	it	eq
438dd80a:	4698      	moveq	r8, r3
438dd80c:	f895 3241 	ldrb.w	r3, [r5, #577]	@ 0x241
438dd810:	b14b      	cbz	r3, 0x438dd826
438dd812:	4628      	mov	r0, r5
438dd814:	f241 4896 	movw	r8, #5270	@ 0x1496
438dd818:	f244 f8cf 	bl	0x43b219ba
438dd81c:	f241 5396 	movw	r3, #5526	@ 0x1596
438dd820:	2800      	cmp	r0, #0
438dd822:	bf08      	it	eq
438dd824:	4698      	moveq	r8, r3
438dd826:	f895 3244 	ldrb.w	r3, [r5, #580]	@ 0x244
438dd82a:	b14b      	cbz	r3, 0x438dd840
438dd82c:	4628      	mov	r0, r5
438dd82e:	f241 38e8 	movw	r8, #5096	@ 0x13e8
438dd832:	f244 f8c2 	bl	0x43b219ba
438dd836:	f241 43e8 	movw	r3, #5352	@ 0x14e8
438dd83a:	2800      	cmp	r0, #0
438dd83c:	bf08      	it	eq
438dd83e:	4698      	moveq	r8, r3
438dd840:	f895 3245 	ldrb.w	r3, [r5, #581]	@ 0x245
438dd844:	b1d3      	cbz	r3, 0x438dd87c
438dd846:	f89b 3024 	ldrb.w	r3, [fp, #36]	@ 0x24
438dd84a:	b13b      	cbz	r3, 0x438dd85c
438dd84c:	4628      	mov	r0, r5
438dd84e:	f241 48a5 	movw	r8, #5285	@ 0x14a5
438dd852:	f244 f8b2 	bl	0x43b219ba
438dd856:	f241 53a5 	movw	r3, #5541	@ 0x15a5
438dd85a:	e006      	b.n	0x438dd86a
438dd85c:	4628      	mov	r0, r5
438dd85e:	f241 38a5 	movw	r8, #5029	@ 0x13a5
438dd862:	f244 f8aa 	bl	0x43b219ba
438dd866:	f241 43a5 	movw	r3, #5285	@ 0x14a5
438dd86a:	2800      	cmp	r0, #0
438dd86c:	bf08      	it	eq
438dd86e:	4698      	moveq	r8, r3
438dd870:	e004      	b.n	0x438dd87c
438dd872:	f241 3881 	movw	r8, #4993	@ 0x1381
438dd876:	e001      	b.n	0x438dd87c
438dd878:	f44f 5890 	mov.w	r8, #4608	@ 0x1200
438dd87c:	6bab      	ldr	r3, [r5, #56]	@ 0x38
438dd87e:	2b01      	cmp	r3, #1
438dd880:	d005      	beq.n	0x438dd88e
438dd882:	f241 42e8 	movw	r2, #5352	@ 0x14e8
438dd886:	2b05      	cmp	r3, #5
438dd888:	bf08      	it	eq
438dd88a:	4690      	moveq	r8, r2
438dd88c:	e001      	b.n	0x438dd892
438dd88e:	f241 48e8 	movw	r8, #5352	@ 0x14e8
438dd892:	882a      	ldrh	r2, [r5, #0]
438dd894:	f240 3326 	movw	r3, #806	@ 0x326
438dd898:	429a      	cmp	r2, r3
438dd89a:	d10a      	bne.n	0x438dd8b2
438dd89c:	f8d5 022c 	ldr.w	r0, [r5, #556]	@ 0x22c
438dd8a0:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438dd8a4:	f895 2241 	ldrb.w	r2, [r5, #577]	@ 0x241
438dd8a8:	f752 fa86 	bl	0x4382fdb8
438dd8ac:	4580      	cmp	r8, r0
438dd8ae:	bf38      	it	cc
438dd8b0:	4680      	movcc	r8, r0
438dd8b2:	f8b5 2198 	ldrh.w	r2, [r5, #408]	@ 0x198
438dd8b6:	f8ad 80ec 	strh.w	r8, [sp, #236]	@ 0xec
438dd8ba:	f8ad 20ee 	strh.w	r2, [sp, #238]	@ 0xee
438dd8be:	f612 fa65 	bl	0x436efd8c
438dd8c2:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438dd8c6:	9906      	ldr	r1, [sp, #24]
438dd8c8:	18c3      	adds	r3, r0, r3
438dd8ca:	f44f 50f4 	mov.w	r0, #7808	@ 0x1e80
438dd8ce:	f8ad 00cc 	strh.w	r0, [sp, #204]	@ 0xcc
438dd8d2:	4628      	mov	r0, r5
438dd8d4:	f8ad 30c8 	strh.w	r3, [sp, #200]	@ 0xc8
438dd8d8:	f44f 5380 	mov.w	r3, #4096	@ 0x1000
438dd8dc:	f8ad 30ca 	strh.w	r3, [sp, #202]	@ 0xca
438dd8e0:	f5c1 5380 	rsb	r3, r1, #4096	@ 0x1000
438dd8e4:	f8ad 30ce 	strh.w	r3, [sp, #206]	@ 0xce
438dd8e8:	f22b fd9a 	bl	0x43b09420
438dd8ec:	2800      	cmp	r0, #0
438dd8ee:	d077      	beq.n	0x438dd9e0
438dd8f0:	f8d5 358c 	ldr.w	r3, [r5, #1420]	@ 0x58c
438dd8f4:	2b01      	cmp	r3, #1
438dd8f6:	d002      	beq.n	0x438dd8fe
438dd8f8:	2b02      	cmp	r3, #2
438dd8fa:	d10d      	bne.n	0x438dd918
438dd8fc:	e006      	b.n	0x438dd90c
438dd8fe:	f8b5 350c 	ldrh.w	r3, [r5, #1292]	@ 0x50c
438dd902:	f8ad 30e8 	strh.w	r3, [sp, #232]	@ 0xe8
438dd906:	f8ad 30c8 	strh.w	r3, [sp, #200]	@ 0xc8
438dd90a:	e005      	b.n	0x438dd918
438dd90c:	f241 32aa 	movw	r2, #5034	@ 0x13aa
438dd910:	f8ad 20e8 	strh.w	r2, [sp, #232]	@ 0xe8
438dd914:	f8ad 20c8 	strh.w	r2, [sp, #200]	@ 0xc8
438dd918:	f8b9 3016 	ldrh.w	r3, [r9, #22]
438dd91c:	b90b      	cbnz	r3, 0x438dd922
438dd91e:	f44f 53e0 	mov.w	r3, #7168	@ 0x1c00
438dd922:	f8ad 30cc 	strh.w	r3, [sp, #204]	@ 0xcc
438dd926:	f8df 398c 	ldr.w	r3, [pc, #2444]	@ 0x438de2b4
438dd92a:	58f3      	ldr	r3, [r6, r3]
438dd92c:	681b      	ldr	r3, [r3, #0]
438dd92e:	f8b3 32e2 	ldrh.w	r3, [r3, #738]	@ 0x2e2
438dd932:	b10b      	cbz	r3, 0x438dd938
438dd934:	f8ad 30cc 	strh.w	r3, [sp, #204]	@ 0xcc
438dd938:	f899 300e 	ldrb.w	r3, [r9, #14]
438dd93c:	2b00      	cmp	r3, #0
438dd93e:	d042      	beq.n	0x438dd9c6
438dd940:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438dd944:	2b00      	cmp	r3, #0
438dd946:	d13e      	bne.n	0x438dd9c6
438dd948:	f8bd 00ce 	ldrh.w	r0, [sp, #206]	@ 0xce
438dd94c:	f8bd 80ee 	ldrh.w	r8, [sp, #238]	@ 0xee
438dd950:	9006      	str	r0, [sp, #24]
438dd952:	f8d5 032c 	ldr.w	r0, [r5, #812]	@ 0x32c
438dd956:	b170      	cbz	r0, 0x438dd976
438dd958:	f752 faf6 	bl	0x4382ff48
438dd95c:	f8ad 00ce 	strh.w	r0, [sp, #206]	@ 0xce
438dd960:	4628      	mov	r0, r5
438dd962:	f22b fd5d 	bl	0x43b09420
438dd966:	b130      	cbz	r0, 0x438dd976
438dd968:	f8bd 20ce 	ldrh.w	r2, [sp, #206]	@ 0xce
438dd96c:	f8b9 3008 	ldrh.w	r3, [r9, #8]
438dd970:	1ad3      	subs	r3, r2, r3
438dd972:	f8ad 30ce 	strh.w	r3, [sp, #206]	@ 0xce
438dd976:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438dd97a:	b183      	cbz	r3, 0x438dd99e
438dd97c:	4640      	mov	r0, r8
438dd97e:	4629      	mov	r1, r5
438dd980:	f752 fec0 	bl	0x43830704
438dd984:	f8ad 00ee 	strh.w	r0, [sp, #238]	@ 0xee
438dd988:	4628      	mov	r0, r5
438dd98a:	f22b fd49 	bl	0x43b09420
438dd98e:	b130      	cbz	r0, 0x438dd99e
438dd990:	f8bd 20ee 	ldrh.w	r2, [sp, #238]	@ 0xee
438dd994:	f8b9 3008 	ldrh.w	r3, [r9, #8]
438dd998:	1ad3      	subs	r3, r2, r3
438dd99a:	f8ad 30ee 	strh.w	r3, [sp, #238]	@ 0xee
438dd99e:	9806      	ldr	r0, [sp, #24]
438dd9a0:	4641      	mov	r1, r8
438dd9a2:	f10d 02ce 	add.w	r2, sp, #206	@ 0xce
438dd9a6:	f20e fa44 	bl	0x43aebe32
438dd9aa:	f10d 02ee 	add.w	r2, sp, #238	@ 0xee
438dd9ae:	9806      	ldr	r0, [sp, #24]
438dd9b0:	4641      	mov	r1, r8
438dd9b2:	f20e fa3e 	bl	0x43aebe32
438dd9b6:	f8bd 30ee 	ldrh.w	r3, [sp, #238]	@ 0xee
438dd9ba:	f8bd 20ce 	ldrh.w	r2, [sp, #206]	@ 0xce
438dd9be:	429a      	cmp	r2, r3
438dd9c0:	bf38      	it	cc
438dd9c2:	f8ad 30ce 	strhcc.w	r3, [sp, #206]	@ 0xce
438dd9c6:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438dd9ca:	2b2d      	cmp	r3, #45	@ 0x2d
438dd9cc:	d11e      	bne.n	0x438dda0c
438dd9ce:	f895 3342 	ldrb.w	r3, [r5, #834]	@ 0x342
438dd9d2:	2b01      	cmp	r3, #1
438dd9d4:	d11a      	bne.n	0x438dda0c
438dd9d6:	f8b5 1344 	ldrh.w	r1, [r5, #836]	@ 0x344
438dd9da:	f8ad 10ee 	strh.w	r1, [sp, #238]	@ 0xee
438dd9de:	e015      	b.n	0x438dda0c
438dd9e0:	f894 3127 	ldrb.w	r3, [r4, #295]	@ 0x127
438dd9e4:	b993      	cbnz	r3, 0x438dda0c
438dd9e6:	f8d5 3618 	ldr.w	r3, [r5, #1560]	@ 0x618
438dd9ea:	b97b      	cbnz	r3, 0x438dda0c
438dd9ec:	f8bd 10c8 	ldrh.w	r1, [sp, #200]	@ 0xc8
438dd9f0:	4620      	mov	r0, r4
438dd9f2:	f8b5 250c 	ldrh.w	r2, [r5, #1292]	@ 0x50c
438dd9f6:	f243 ffec 	bl	0x43b219d2
438dd9fa:	f8bd 30e8 	ldrh.w	r3, [sp, #232]	@ 0xe8
438dd9fe:	f8ad 00c8 	strh.w	r0, [sp, #200]	@ 0xc8
438dda02:	4298      	cmp	r0, r3
438dda04:	bf28      	it	cs
438dda06:	4618      	movcs	r0, r3
438dda08:	f8ad 00e8 	strh.w	r0, [sp, #232]	@ 0xe8
438dda0c:	f897 303a 	ldrb.w	r3, [r7, #58]	@ 0x3a
438dda10:	f8bd 00e8 	ldrh.w	r0, [sp, #232]	@ 0xe8
438dda14:	2b01      	cmp	r3, #1
438dda16:	f8bd 30c8 	ldrh.w	r3, [sp, #200]	@ 0xc8
438dda1a:	f8bd 10ca 	ldrh.w	r1, [sp, #202]	@ 0xca
438dda1e:	bf08      	it	eq
438dda20:	8f3a      	ldrheq	r2, [r7, #56]	@ 0x38
438dda22:	83e3      	strh	r3, [r4, #30]
438dda24:	f8bd 30cc 	ldrh.w	r3, [sp, #204]	@ 0xcc
438dda28:	bf08      	it	eq
438dda2a:	f8ad 20ec 	strheq.w	r2, [sp, #236]	@ 0xec
438dda2e:	f8bd 20ea 	ldrh.w	r2, [sp, #234]	@ 0xea
438dda32:	84e3      	strh	r3, [r4, #38]	@ 0x26
438dda34:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
438dda36:	83a0      	strh	r0, [r4, #28]
438dda38:	8461      	strh	r1, [r4, #34]	@ 0x22
438dda3a:	f8bd 00ec 	ldrh.w	r0, [sp, #236]	@ 0xec
438dda3e:	f8bd 10ce 	ldrh.w	r1, [sp, #206]	@ 0xce
438dda42:	8422      	strh	r2, [r4, #32]
438dda44:	f8bd 20ee 	ldrh.w	r2, [sp, #238]	@ 0xee
438dda48:	f893 32cc 	ldrb.w	r3, [r3, #716]	@ 0x2cc
438dda4c:	84a0      	strh	r0, [r4, #36]	@ 0x24
438dda4e:	4628      	mov	r0, r5
438dda50:	8561      	strh	r1, [r4, #42]	@ 0x2a
438dda52:	8522      	strh	r2, [r4, #40]	@ 0x28
438dda54:	9306      	str	r3, [sp, #24]
438dda56:	f243 ffea 	bl	0x43b21a2e
438dda5a:	f8b5 150c 	ldrh.w	r1, [r5, #1292]	@ 0x50c
438dda5e:	f44f 5280 	mov.w	r2, #4096	@ 0x1000
438dda62:	f8ad 20e2 	strh.w	r2, [sp, #226]	@ 0xe2
438dda66:	f8ad 10e0 	strh.w	r1, [sp, #224]	@ 0xe0
438dda6a:	4680      	mov	r8, r0
438dda6c:	2000      	movs	r0, #0
438dda6e:	f8ad 00f8 	strh.w	r0, [sp, #248]	@ 0xf8
438dda72:	f612 f98b 	bl	0x436efd8c
438dda76:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438dda7a:	18c3      	adds	r3, r0, r3
438dda7c:	f8ad 30c0 	strh.w	r3, [sp, #192]	@ 0xc0
438dda80:	f44f 5380 	mov.w	r3, #4096	@ 0x1000
438dda84:	f8ad 30c2 	strh.w	r3, [sp, #194]	@ 0xc2
438dda88:	f8ba 30cc 	ldrh.w	r3, [sl, #204]	@ 0xcc
438dda8c:	b113      	cbz	r3, 0x438dda94
438dda8e:	f8ad 30e4 	strh.w	r3, [sp, #228]	@ 0xe4
438dda92:	e003      	b.n	0x438dda9c
438dda94:	f44f 6030 	mov.w	r0, #2816	@ 0xb00
438dda98:	f8ad 00e4 	strh.w	r0, [sp, #228]	@ 0xe4
438dda9c:	f8ba 30b8 	ldrh.w	r3, [sl, #184]	@ 0xb8
438ddaa0:	b113      	cbz	r3, 0x438ddaa8
438ddaa2:	f8ad 30c4 	strh.w	r3, [sp, #196]	@ 0xc4
438ddaa6:	e003      	b.n	0x438ddab0
438ddaa8:	f44f 51e0 	mov.w	r1, #7168	@ 0x1c00
438ddaac:	f8ad 10c4 	strh.w	r1, [sp, #196]	@ 0xc4
438ddab0:	f8bd 30e4 	ldrh.w	r3, [sp, #228]	@ 0xe4
438ddab4:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438ddab8:	f8bd 20c4 	ldrh.w	r2, [sp, #196]	@ 0xc4
438ddabc:	f8b5 0196 	ldrh.w	r0, [r5, #406]	@ 0x196
438ddac0:	f8a4 307c 	strh.w	r3, [r4, #124]	@ 0x7c
438ddac4:	f899 300e 	ldrb.w	r3, [r9, #14]
438ddac8:	f8a4 207a 	strh.w	r2, [r4, #122]	@ 0x7a
438ddacc:	f8ad 00e6 	strh.w	r0, [sp, #230]	@ 0xe6
438ddad0:	f8ad 10c6 	strh.w	r1, [sp, #198]	@ 0xc6
438ddad4:	b19b      	cbz	r3, 0x438ddafe
438ddad6:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438ddada:	b983      	cbnz	r3, 0x438ddafe
438ddadc:	f8d5 032c 	ldr.w	r0, [r5, #812]	@ 0x32c
438ddae0:	b118      	cbz	r0, 0x438ddaea
438ddae2:	f752 fa31 	bl	0x4382ff48
438ddae6:	f8ad 00c6 	strh.w	r0, [sp, #198]	@ 0xc6
438ddaea:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438ddaee:	b133      	cbz	r3, 0x438ddafe
438ddaf0:	f8bd 00e6 	ldrh.w	r0, [sp, #230]	@ 0xe6
438ddaf4:	4629      	mov	r1, r5
438ddaf6:	f752 fe05 	bl	0x43830704
438ddafa:	f8ad 00e6 	strh.w	r0, [sp, #230]	@ 0xe6
438ddafe:	f8bd 30e6 	ldrh.w	r3, [sp, #230]	@ 0xe6
438ddb02:	f8bd 20c6 	ldrh.w	r2, [sp, #198]	@ 0xc6
438ddb06:	429a      	cmp	r2, r3
438ddb08:	bf38      	it	cc
438ddb0a:	f8ad 30c6 	strhcc.w	r3, [sp, #198]	@ 0xc6
438ddb0e:	f8bd 20c6 	ldrh.w	r2, [sp, #198]	@ 0xc6
438ddb12:	f5b2 5f80 	cmp.w	r2, #4096	@ 0x1000
438ddb16:	d908      	bls.n	0x438ddb2a
438ddb18:	f44f 5280 	mov.w	r2, #4096	@ 0x1000
438ddb1c:	f5b3 5f80 	cmp.w	r3, #4096	@ 0x1000
438ddb20:	f8ad 20c6 	strh.w	r2, [sp, #198]	@ 0xc6
438ddb24:	bf88      	it	hi
438ddb26:	f8ad 20e6 	strhhi.w	r2, [sp, #230]	@ 0xe6
438ddb2a:	f89a 30b0 	ldrb.w	r3, [sl, #176]	@ 0xb0
438ddb2e:	2b01      	cmp	r3, #1
438ddb30:	d10b      	bne.n	0x438ddb4a
438ddb32:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438ddb36:	2b2d      	cmp	r3, #45	@ 0x2d
438ddb38:	d107      	bne.n	0x438ddb4a
438ddb3a:	f895 3342 	ldrb.w	r3, [r5, #834]	@ 0x342
438ddb3e:	2b01      	cmp	r3, #1
438ddb40:	bf04      	itt	eq
438ddb42:	f8b5 3344 	ldrheq.w	r3, [r5, #836]	@ 0x344
438ddb46:	f8ad 30e6 	strheq.w	r3, [sp, #230]	@ 0xe6
438ddb4a:	984a      	ldr	r0, [sp, #296]	@ 0x128
438ddb4c:	2300      	movs	r3, #0
438ddb4e:	f884 32a8 	strb.w	r3, [r4, #680]	@ 0x2a8
438ddb52:	7883      	ldrb	r3, [r0, #2]
438ddb54:	2b01      	cmp	r3, #1
438ddb56:	d15f      	bne.n	0x438ddc18
438ddb58:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438ddb5c:	2b2b      	cmp	r3, #43	@ 0x2b
438ddb5e:	d105      	bne.n	0x438ddb6c
438ddb60:	f8d5 0618 	ldr.w	r0, [r5, #1560]	@ 0x618
438ddb64:	a938      	add	r1, sp, #224	@ 0xe0
438ddb66:	aa30      	add	r2, sp, #192	@ 0xc0
438ddb68:	f243 ffab 	bl	0x43b21ac2
438ddb6c:	f8d5 e348 	ldr.w	lr, [r5, #840]	@ 0x348
438ddb70:	f1ae 0304 	sub.w	r3, lr, #4
438ddb74:	2b01      	cmp	r3, #1
438ddb76:	f8df 3748 	ldr.w	r3, [pc, #1864]	@ 0x438de2c0
438ddb7a:	58f3      	ldr	r3, [r6, r3]
438ddb7c:	d912      	bls.n	0x438ddba4
438ddb7e:	9a4a      	ldr	r2, [sp, #296]	@ 0x128
438ddb80:	f892 10ee 	ldrb.w	r1, [r2, #238]	@ 0xee
438ddb84:	2901      	cmp	r1, #1
438ddb86:	d10a      	bne.n	0x438ddb9e
438ddb88:	f892 00f3 	ldrb.w	r0, [r2, #243]	@ 0xf3
438ddb8c:	2801      	cmp	r0, #1
438ddb8e:	d00f      	beq.n	0x438ddbb0
438ddb90:	b928      	cbnz	r0, 0x438ddb9e
438ddb92:	881b      	ldrh	r3, [r3, #0]
438ddb94:	f884 12a8 	strb.w	r1, [r4, #680]	@ 0x2a8
438ddb98:	f8ad 30c4 	strh.w	r3, [sp, #196]	@ 0xc4
438ddb9c:	e008      	b.n	0x438ddbb0
438ddb9e:	f1be 0f06 	cmp.w	lr, #6
438ddba2:	d005      	beq.n	0x438ddbb0
438ddba4:	881b      	ldrh	r3, [r3, #0]
438ddba6:	f8ad 30c4 	strh.w	r3, [sp, #196]	@ 0xc4
438ddbaa:	2301      	movs	r3, #1
438ddbac:	f884 32a8 	strb.w	r3, [r4, #680]	@ 0x2a8
438ddbb0:	f8d5 02b4 	ldr.w	r0, [r5, #692]	@ 0x2b4
438ddbb4:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438ddbb8:	f229 fde2 	bl	0x43b07780
438ddbbc:	b9f0      	cbnz	r0, 0x438ddbfc
438ddbbe:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438ddbc2:	2b02      	cmp	r3, #2
438ddbc4:	d01a      	beq.n	0x438ddbfc
438ddbc6:	f8d5 3348 	ldr.w	r3, [r5, #840]	@ 0x348
438ddbca:	3b03      	subs	r3, #3
438ddbcc:	2b01      	cmp	r3, #1
438ddbce:	d915      	bls.n	0x438ddbfc
438ddbd0:	a80f      	add	r0, sp, #60	@ 0x3c
438ddbd2:	f74f fffb 	bl	0x4382dbcc
438ddbd6:	f8df 26ec 	ldr.w	r2, [pc, #1772]	@ 0x438de2c4
438ddbda:	9b16      	ldr	r3, [sp, #88]	@ 0x58
438ddbdc:	58b2      	ldr	r2, [r6, r2]
438ddbde:	7d12      	ldrb	r2, [r2, #20]
438ddbe0:	2a01      	cmp	r2, #1
438ddbe2:	d107      	bne.n	0x438ddbf4
438ddbe4:	2b01      	cmp	r3, #1
438ddbe6:	d105      	bne.n	0x438ddbf4
438ddbe8:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438ddbec:	2b01      	cmp	r3, #1
438ddbee:	d905      	bls.n	0x438ddbfc
438ddbf0:	2b2b      	cmp	r3, #43	@ 0x2b
438ddbf2:	d003      	beq.n	0x438ddbfc
438ddbf4:	f44f 53b0 	mov.w	r3, #5632	@ 0x1600
438ddbf8:	f8ad 30e4 	strh.w	r3, [sp, #228]	@ 0xe4
438ddbfc:	f8b9 2006 	ldrh.w	r2, [r9, #6]
438ddc00:	f8bd 10e6 	ldrh.w	r1, [sp, #230]	@ 0xe6
438ddc04:	f8bd 00c6 	ldrh.w	r0, [sp, #198]	@ 0xc6
438ddc08:	b90a      	cbnz	r2, 0x438ddc0e
438ddc0a:	f44f 6250 	mov.w	r2, #3328	@ 0xd00
438ddc0e:	f1fd fa60 	bl	0x43adb0d2
438ddc12:	f8ad 00e6 	strh.w	r0, [sp, #230]	@ 0xe6
438ddc16:	e058      	b.n	0x438ddcca
438ddc18:	f1b8 0f21 	cmp.w	r8, #33	@ 0x21
438ddc1c:	f44f 50c8 	mov.w	r0, #6400	@ 0x1900
438ddc20:	f8ad 00f4 	strh.w	r0, [sp, #244]	@ 0xf4
438ddc24:	d00d      	beq.n	0x438ddc42
438ddc26:	dc05      	bgt.n	0x438ddc34
438ddc28:	f1a8 0811 	sub.w	r8, r8, #17
438ddc2c:	f1b8 0f01 	cmp.w	r8, #1
438ddc30:	d84b      	bhi.n	0x438ddcca
438ddc32:	e003      	b.n	0x438ddc3c
438ddc34:	f1b8 0f2b 	cmp.w	r8, #43	@ 0x2b
438ddc38:	d147      	bne.n	0x438ddcca
438ddc3a:	e040      	b.n	0x438ddcbe
438ddc3c:	f44f 5190 	mov.w	r1, #4608	@ 0x1200
438ddc40:	e03a      	b.n	0x438ddcb8
438ddc42:	f8bd 00c4 	ldrh.w	r0, [sp, #196]	@ 0xc4
438ddc46:	aa3d      	add	r2, sp, #244	@ 0xf4
438ddc48:	f8bd 10e4 	ldrh.w	r1, [sp, #228]	@ 0xe4
438ddc4c:	f20e f8f1 	bl	0x43aebe32
438ddc50:	f8bd 20f4 	ldrh.w	r2, [sp, #244]	@ 0xf4
438ddc54:	f8ad 20c4 	strh.w	r2, [sp, #196]	@ 0xc4
438ddc58:	f60a fb66 	bl	0x436e8328
438ddc5c:	2802      	cmp	r0, #2
438ddc5e:	d102      	bne.n	0x438ddc66
438ddc60:	f44f 53b0 	mov.w	r3, #5632	@ 0x1600
438ddc64:	e00d      	b.n	0x438ddc82
438ddc66:	f895 354e 	ldrb.w	r3, [r5, #1358]	@ 0x54e
438ddc6a:	2b01      	cmp	r3, #1
438ddc6c:	d116      	bne.n	0x438ddc9c
438ddc6e:	f209 fc4a 	bl	0x43ae7506
438ddc72:	f8b5 3556 	ldrh.w	r3, [r5, #1366]	@ 0x556
438ddc76:	b138      	cbz	r0, 0x438ddc88
438ddc78:	f5b3 5fc8 	cmp.w	r3, #6400	@ 0x1900
438ddc7c:	bf38      	it	cc
438ddc7e:	f44f 53c8 	movcc.w	r3, #6400	@ 0x1900
438ddc82:	f8ad 30f6 	strh.w	r3, [sp, #246]	@ 0xf6
438ddc86:	e00d      	b.n	0x438ddca4
438ddc88:	f895 2558 	ldrb.w	r2, [r5, #1368]	@ 0x558
438ddc8c:	2a00      	cmp	r2, #0
438ddc8e:	d0f3      	beq.n	0x438ddc78
438ddc90:	f5b3 5fb0 	cmp.w	r3, #5632	@ 0x1600
438ddc94:	bf38      	it	cc
438ddc96:	f44f 53b0 	movcc.w	r3, #5632	@ 0x1600
438ddc9a:	e7f2      	b.n	0x438ddc82
438ddc9c:	f44f 50c8 	mov.w	r0, #6400	@ 0x1900
438ddca0:	f8ad 00f6 	strh.w	r0, [sp, #246]	@ 0xf6
438ddca4:	f8bd 10e4 	ldrh.w	r1, [sp, #228]	@ 0xe4
438ddca8:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438ddcac:	f8bd 00c4 	ldrh.w	r0, [sp, #196]	@ 0xc4
438ddcb0:	f20e f8bf 	bl	0x43aebe32
438ddcb4:	f8bd 10f6 	ldrh.w	r1, [sp, #246]	@ 0xf6
438ddcb8:	f8ad 10e4 	strh.w	r1, [sp, #228]	@ 0xe4
438ddcbc:	e005      	b.n	0x438ddcca
438ddcbe:	f8d5 0618 	ldr.w	r0, [r5, #1560]	@ 0x618
438ddcc2:	a938      	add	r1, sp, #224	@ 0xe0
438ddcc4:	aa30      	add	r2, sp, #192	@ 0xc0
438ddcc6:	f243 fefc 	bl	0x43b21ac2
438ddcca:	f8b5 3440 	ldrh.w	r3, [r5, #1088]	@ 0x440
438ddcce:	b18b      	cbz	r3, 0x438ddcf4
438ddcd0:	aa3e      	add	r2, sp, #248	@ 0xf8
438ddcd2:	f8bd 00c4 	ldrh.w	r0, [sp, #196]	@ 0xc4
438ddcd6:	f8bd 10e4 	ldrh.w	r1, [sp, #228]	@ 0xe4
438ddcda:	f8ad 30f8 	strh.w	r3, [sp, #248]	@ 0xf8
438ddcde:	f20e f8a8 	bl	0x43aebe32
438ddce2:	f8bd 30e4 	ldrh.w	r3, [sp, #228]	@ 0xe4
438ddce6:	f8bd 20f8 	ldrh.w	r2, [sp, #248]	@ 0xf8
438ddcea:	429a      	cmp	r2, r3
438ddcec:	bf28      	it	cs
438ddcee:	4613      	movcs	r3, r2
438ddcf0:	f8ad 30e4 	strh.w	r3, [sp, #228]	@ 0xe4
438ddcf4:	f897 303a 	ldrb.w	r3, [r7, #58]	@ 0x3a
438ddcf8:	f8bd 00e2 	ldrh.w	r0, [sp, #226]	@ 0xe2
438ddcfc:	2b01      	cmp	r3, #1
438ddcfe:	f8bd 30e0 	ldrh.w	r3, [sp, #224]	@ 0xe0
438ddd02:	bf08      	it	eq
438ddd04:	8f3a      	ldrheq	r2, [r7, #56]	@ 0x38
438ddd06:	f8a4 304c 	strh.w	r3, [r4, #76]	@ 0x4c
438ddd0a:	f8a4 0050 	strh.w	r0, [r4, #80]	@ 0x50
438ddd0e:	bf08      	it	eq
438ddd10:	f8ad 20e4 	strheq.w	r2, [sp, #228]	@ 0xe4
438ddd14:	f8bd 20e6 	ldrh.w	r2, [sp, #230]	@ 0xe6
438ddd18:	f8bd 10e4 	ldrh.w	r1, [sp, #228]	@ 0xe4
438ddd1c:	f8bd 30c0 	ldrh.w	r3, [sp, #192]	@ 0xc0
438ddd20:	f8a4 2058 	strh.w	r2, [r4, #88]	@ 0x58
438ddd24:	f8a4 1054 	strh.w	r1, [r4, #84]	@ 0x54
438ddd28:	f8bd 00c2 	ldrh.w	r0, [sp, #194]	@ 0xc2
438ddd2c:	f8bd 10c4 	ldrh.w	r1, [sp, #196]	@ 0xc4
438ddd30:	f8bd 20c6 	ldrh.w	r2, [sp, #198]	@ 0xc6
438ddd34:	f8a4 304e 	strh.w	r3, [r4, #78]	@ 0x4e
438ddd38:	f8a4 0052 	strh.w	r0, [r4, #82]	@ 0x52
438ddd3c:	f8a4 1056 	strh.w	r1, [r4, #86]	@ 0x56
438ddd40:	f8a4 205a 	strh.w	r2, [r4, #90]	@ 0x5a
438ddd44:	f895 33dc 	ldrb.w	r3, [r5, #988]	@ 0x3dc
438ddd48:	2b01      	cmp	r3, #1
438ddd4a:	f8b5 3598 	ldrh.w	r3, [r5, #1432]	@ 0x598
438ddd4e:	d003      	beq.n	0x438ddd58
438ddd50:	9806      	ldr	r0, [sp, #24]
438ddd52:	b108      	cbz	r0, 0x438ddd58
438ddd54:	f8a4 32bc 	strh.w	r3, [r4, #700]	@ 0x2bc
438ddd58:	f8b4 22bc 	ldrh.w	r2, [r4, #700]	@ 0x2bc
438ddd5c:	1ad3      	subs	r3, r2, r3
438ddd5e:	f8a4 32b6 	strh.w	r3, [r4, #694]	@ 0x2b6
438ddd62:	f895 361f 	ldrb.w	r3, [r5, #1567]	@ 0x61f
438ddd66:	2b01      	cmp	r3, #1
438ddd68:	d114      	bne.n	0x438ddd94
438ddd6a:	f8b4 12aa 	ldrh.w	r1, [r4, #682]	@ 0x2aa
438ddd6e:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438ddd72:	f8bd 00c0 	ldrh.w	r0, [sp, #192]	@ 0xc0
438ddd76:	f8ad 10f6 	strh.w	r1, [sp, #246]	@ 0xf6
438ddd7a:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438ddd7e:	f20e f858 	bl	0x43aebe32
438ddd82:	f8bd 30e0 	ldrh.w	r3, [sp, #224]	@ 0xe0
438ddd86:	f8bd 20f6 	ldrh.w	r2, [sp, #246]	@ 0xf6
438ddd8a:	429a      	cmp	r2, r3
438ddd8c:	bf28      	it	cs
438ddd8e:	4613      	movcs	r3, r2
438ddd90:	f8ad 30e0 	strh.w	r3, [sp, #224]	@ 0xe0
438ddd94:	f89a 307c 	ldrb.w	r3, [sl, #124]	@ 0x7c
438ddd98:	2b01      	cmp	r3, #1
438ddd9a:	d125      	bne.n	0x438ddde8
438ddd9c:	f895 33dc 	ldrb.w	r3, [r5, #988]	@ 0x3dc
438ddda0:	2b01      	cmp	r3, #1
438ddda2:	d121      	bne.n	0x438ddde8
438ddda4:	f9b4 32b6 	ldrsh.w	r3, [r4, #694]	@ 0x2b6
438ddda8:	b1f3      	cbz	r3, 0x438ddde8
438dddaa:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438dddae:	2b02      	cmp	r3, #2
438dddb0:	d001      	beq.n	0x438dddb6
438dddb2:	2b17      	cmp	r3, #23
438dddb4:	d101      	bne.n	0x438dddba
438dddb6:	7ca3      	ldrb	r3, [r4, #18]
438dddb8:	b1b3      	cbz	r3, 0x438ddde8
438dddba:	f8b4 22b4 	ldrh.w	r2, [r4, #692]	@ 0x2b4
438dddbe:	f8bd 00c0 	ldrh.w	r0, [sp, #192]	@ 0xc0
438dddc2:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438dddc6:	f8ad 20f6 	strh.w	r2, [sp, #246]	@ 0xf6
438dddca:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438dddce:	f20e f830 	bl	0x43aebe32
438dddd2:	f8bd 30e0 	ldrh.w	r3, [sp, #224]	@ 0xe0
438dddd6:	f8bd 20f6 	ldrh.w	r2, [sp, #246]	@ 0xf6
438dddda:	429a      	cmp	r2, r3
438ddddc:	bf28      	it	cs
438dddde:	4613      	movcs	r3, r2
438ddde0:	f8ad 30e0 	strh.w	r3, [sp, #224]	@ 0xe0
438ddde4:	f8ad 30c0 	strh.w	r3, [sp, #192]	@ 0xc0
438ddde8:	f895 3620 	ldrb.w	r3, [r5, #1568]	@ 0x620
438dddec:	2b01      	cmp	r3, #1
438dddee:	d130      	bne.n	0x438dde52
438dddf0:	f8b4 32b0 	ldrh.w	r3, [r4, #688]	@ 0x2b0
438dddf4:	f8ad 30f6 	strh.w	r3, [sp, #246]	@ 0xf6
438dddf8:	f64a fb5c 	bl	0x437284b4
438dddfc:	2800      	cmp	r0, #0
438dddfe:	f001 8170 	beq.w	0x438df0e2
438dde02:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438dde06:	2b02      	cmp	r3, #2
438dde08:	f041 816b 	bne.w	0x438df0e2
438dde0c:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438dde10:	2b01      	cmp	r3, #1
438dde12:	f001 8166 	beq.w	0x438df0e2
438dde16:	7ca3      	ldrb	r3, [r4, #18]
438dde18:	b9db      	cbnz	r3, 0x438dde52
438dde1a:	7d23      	ldrb	r3, [r4, #20]
438dde1c:	2b01      	cmp	r3, #1
438dde1e:	d118      	bne.n	0x438dde52
438dde20:	7da3      	ldrb	r3, [r4, #22]
438dde22:	f8bd 00c0 	ldrh.w	r0, [sp, #192]	@ 0xc0
438dde26:	2b01      	cmp	r3, #1
438dde28:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438dde2c:	d109      	bne.n	0x438dde42
438dde2e:	f8b5 26ae 	ldrh.w	r2, [r5, #1710]	@ 0x6ae
438dde32:	f8bd 30f6 	ldrh.w	r3, [sp, #246]	@ 0xf6
438dde36:	18d3      	adds	r3, r2, r3
438dde38:	aa40      	add	r2, sp, #256	@ 0x100
438dde3a:	f822 3d0a 	strh.w	r3, [r2, #-10]!
438dde3e:	f001 b956 	b.w	0x438df0ee
438dde42:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438dde46:	f20d fff4 	bl	0x43aebe32
438dde4a:	f8bd 00f6 	ldrh.w	r0, [sp, #246]	@ 0xf6
438dde4e:	f8ad 00e0 	strh.w	r0, [sp, #224]	@ 0xe0
438dde52:	f8bd 20c0 	ldrh.w	r2, [sp, #192]	@ 0xc0
438dde56:	f44f 5080 	mov.w	r0, #4096	@ 0x1000
438dde5a:	8ba3      	ldrh	r3, [r4, #28]
438dde5c:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438dde60:	f8a4 22ba 	strh.w	r2, [r4, #698]	@ 0x2ba
438dde64:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438dde68:	8ca2      	ldrh	r2, [r4, #36]	@ 0x24
438dde6a:	8ce3      	ldrh	r3, [r4, #38]	@ 0x26
438dde6c:	f8a4 12b8 	strh.w	r1, [r4, #696]	@ 0x2b8
438dde70:	8be1      	ldrh	r1, [r4, #30]
438dde72:	f8ad 20ac 	strh.w	r2, [sp, #172]	@ 0xac
438dde76:	f8ad 30a4 	strh.w	r3, [sp, #164]	@ 0xa4
438dde7a:	2300      	movs	r3, #0
438dde7c:	f884 3133 	strb.w	r3, [r4, #307]	@ 0x133
438dde80:	f8d5 2584 	ldr.w	r2, [r5, #1412]	@ 0x584
438dde84:	f8ad 00aa 	strh.w	r0, [sp, #170]	@ 0xaa
438dde88:	f8ad 10a0 	strh.w	r1, [sp, #160]	@ 0xa0
438dde8c:	2a01      	cmp	r2, #1
438dde8e:	f8ad 00a2 	strh.w	r0, [sp, #162]	@ 0xa2
438dde92:	8d61      	ldrh	r1, [r4, #42]	@ 0x2a
438dde94:	8d20      	ldrh	r0, [r4, #40]	@ 0x28
438dde96:	f8ad 10a6 	strh.w	r1, [sp, #166]	@ 0xa6
438dde9a:	f8ad 00ae 	strh.w	r0, [sp, #174]	@ 0xae
438dde9e:	d112      	bne.n	0x438ddec6
438ddea0:	f8d5 358c 	ldr.w	r3, [r5, #1420]	@ 0x58c
438ddea4:	b93b      	cbnz	r3, 0x438ddeb6
438ddea6:	f8df 3420 	ldr.w	r3, [pc, #1056]	@ 0x438de2c8
438ddeaa:	447b      	add	r3, pc
438ddeac:	681b      	ldr	r3, [r3, #0]
438ddeae:	3b00      	subs	r3, #0
438ddeb0:	bf18      	it	ne
438ddeb2:	2301      	movne	r3, #1
438ddeb4:	e007      	b.n	0x438ddec6
438ddeb6:	f8df 3414 	ldr.w	r3, [pc, #1044]	@ 0x438de2cc
438ddeba:	447b      	add	r3, pc
438ddebc:	681b      	ldr	r3, [r3, #0]
438ddebe:	f1d3 0301 	rsbs	r3, r3, #1
438ddec2:	bf38      	it	cc
438ddec4:	2300      	movcc	r3, #0
438ddec6:	f8d5 158c 	ldr.w	r1, [r5, #1420]	@ 0x58c
438ddeca:	f8df 2404 	ldr.w	r2, [pc, #1028]	@ 0x438de2d0
438ddece:	f884 3134 	strb.w	r3, [r4, #308]	@ 0x134
438dded2:	f895 354f 	ldrb.w	r3, [r5, #1359]	@ 0x54f
438dded6:	447a      	add	r2, pc
438dded8:	2b01      	cmp	r3, #1
438ddeda:	6011      	str	r1, [r2, #0]
438ddedc:	d008      	beq.n	0x438ddef0
438ddede:	f60a fa23 	bl	0x436e8328
438ddee2:	2801      	cmp	r0, #1
438ddee4:	f041 810d 	bne.w	0x438df102
438ddee8:	7a2b      	ldrb	r3, [r5, #8]
438ddeea:	2b0c      	cmp	r3, #12
438ddeec:	f041 8109 	bne.w	0x438df102
438ddef0:	2300      	movs	r3, #0
438ddef2:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438ddef6:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438ddefa:	f884 3128 	strb.w	r3, [r4, #296]	@ 0x128
438ddefe:	f8b5 350c 	ldrh.w	r3, [r5, #1292]	@ 0x50c
438ddf02:	f8b5 2508 	ldrh.w	r2, [r5, #1288]	@ 0x508
438ddf06:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438ddf0a:	f8a4 312a 	strh.w	r3, [r4, #298]	@ 0x12a
438ddf0e:	f8a4 212e 	strh.w	r2, [r4, #302]	@ 0x12e
438ddf12:	e1a5      	b.n	0x438de260
438ddf14:	f895 354e 	ldrb.w	r3, [r5, #1358]	@ 0x54e
438ddf18:	b11b      	cbz	r3, 0x438ddf22
438ddf1a:	2304      	movs	r3, #4
438ddf1c:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438ddf20:	e19e      	b.n	0x438de260
438ddf22:	f89b 307b 	ldrb.w	r3, [fp, #123]	@ 0x7b
438ddf26:	b18b      	cbz	r3, 0x438ddf4c
438ddf28:	4628      	mov	r0, r5
438ddf2a:	f22b fa79 	bl	0x43b09420
438ddf2e:	b978      	cbnz	r0, 0x438ddf50
438ddf30:	f895 8008 	ldrb.w	r8, [r5, #8]
438ddf34:	f1a8 0305 	sub.w	r3, r8, #5
438ddf38:	b2db      	uxtb	r3, r3
438ddf3a:	2b01      	cmp	r3, #1
438ddf3c:	d90b      	bls.n	0x438ddf56
438ddf3e:	f1a8 020c 	sub.w	r2, r8, #12
438ddf42:	f1d2 0800 	rsbs	r8, r2, #0
438ddf46:	eb48 0802 	adc.w	r8, r8, r2
438ddf4a:	e006      	b.n	0x438ddf5a
438ddf4c:	4698      	mov	r8, r3
438ddf4e:	e004      	b.n	0x438ddf5a
438ddf50:	f04f 0800 	mov.w	r8, #0
438ddf54:	e001      	b.n	0x438ddf5a
438ddf56:	f04f 0801 	mov.w	r8, #1
438ddf5a:	f895 354f 	ldrb.w	r3, [r5, #1359]	@ 0x54f
438ddf5e:	b9a3      	cbnz	r3, 0x438ddf8a
438ddf60:	f895 354e 	ldrb.w	r3, [r5, #1358]	@ 0x54e
438ddf64:	b16b      	cbz	r3, 0x438ddf82
438ddf66:	4628      	mov	r0, r5
438ddf68:	f22b fa5a 	bl	0x43b09420
438ddf6c:	b148      	cbz	r0, 0x438ddf82
438ddf6e:	f895 3581 	ldrb.w	r3, [r5, #1409]	@ 0x581
438ddf72:	2b01      	cmp	r3, #1
438ddf74:	d102      	bne.n	0x438ddf7c
438ddf76:	f895 3537 	ldrb.w	r3, [r5, #1335]	@ 0x537
438ddf7a:	b113      	cbz	r3, 0x438ddf82
438ddf7c:	7f3b      	ldrb	r3, [r7, #28]
438ddf7e:	2b01      	cmp	r3, #1
438ddf80:	d103      	bne.n	0x438ddf8a
438ddf82:	f1b8 0f00 	cmp.w	r8, #0
438ddf86:	f001 80c4 	beq.w	0x438df112
438ddf8a:	8828      	ldrh	r0, [r5, #0]
438ddf8c:	f766 ff16 	bl	0x43844dbc
438ddf90:	2800      	cmp	r0, #0
438ddf92:	d031      	beq.n	0x438ddff8
438ddf94:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438ddf98:	b943      	cbnz	r3, 0x438ddfac
438ddf9a:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438ddf9e:	b10b      	cbz	r3, 0x438ddfa4
438ddfa0:	2304      	movs	r3, #4
438ddfa2:	e000      	b.n	0x438ddfa6
438ddfa4:	2302      	movs	r3, #2
438ddfa6:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438ddfaa:	e12c      	b.n	0x438de206
438ddfac:	2b01      	cmp	r3, #1
438ddfae:	d110      	bne.n	0x438ddfd2
438ddfb0:	4bc8      	ldr	r3, [pc, #800]	@ (0x438de2d4)  ; =0x6c4189 (signed 7094665)
438ddfb2:	447b      	add	r3, pc  ; -> VA 0x43fa213f [0x00000000, 0x00000000]
438ddfb4:	781b      	ldrb	r3, [r3, #0]
438ddfb6:	b90b      	cbnz	r3, 0x438ddfbc
438ddfb8:	3302      	adds	r3, #2
438ddfba:	e11b      	b.n	0x438de1f4
438ddfbc:	f894 3134 	ldrb.w	r3, [r4, #308]	@ 0x134
438ddfc0:	2b01      	cmp	r3, #1
438ddfc2:	f040 8119 	bne.w	0x438de1f8
438ddfc6:	f89b 3019 	ldrb.w	r3, [fp, #25]
438ddfca:	2b01      	cmp	r3, #1
438ddfcc:	f040 8114 	bne.w	0x438de1f8
438ddfd0:	e03c      	b.n	0x438de04c
438ddfd2:	2b03      	cmp	r3, #3
438ddfd4:	f040 8117 	bne.w	0x438de206
438ddfd8:	f895 330f 	ldrb.w	r3, [r5, #783]	@ 0x30f
438ddfdc:	2b00      	cmp	r3, #0
438ddfde:	f040 8108 	bne.w	0x438de1f2
438ddfe2:	f894 3134 	ldrb.w	r3, [r4, #308]	@ 0x134
438ddfe6:	2b01      	cmp	r3, #1
438ddfe8:	f040 8106 	bne.w	0x438de1f8
438ddfec:	f89b 3019 	ldrb.w	r3, [fp, #25]
438ddff0:	2b01      	cmp	r3, #1
438ddff2:	f040 8101 	bne.w	0x438de1f8
438ddff6:	e0de      	b.n	0x438de1b6
438ddff8:	8828      	ldrh	r0, [r5, #0]
438ddffa:	f765 fee5 	bl	0x43843dc8
438ddffe:	2800      	cmp	r0, #0
438de000:	f000 8101 	beq.w	0x438de206
438de004:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438de008:	b9a3      	cbnz	r3, 0x438de034
438de00a:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438de00e:	b11b      	cbz	r3, 0x438de018
438de010:	2304      	movs	r3, #4
438de012:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438de016:	e007      	b.n	0x438de028
438de018:	7aeb      	ldrb	r3, [r5, #11]
438de01a:	2b01      	cmp	r3, #1
438de01c:	d104      	bne.n	0x438de028
438de01e:	2202      	movs	r2, #2
438de020:	f884 3133 	strb.w	r3, [r4, #307]	@ 0x133
438de024:	f884 2124 	strb.w	r2, [r4, #292]	@ 0x124
438de028:	6bab      	ldr	r3, [r5, #56]	@ 0x38
438de02a:	2b01      	cmp	r3, #1
438de02c:	f040 80eb 	bne.w	0x438de206
438de030:	3b01      	subs	r3, #1
438de032:	e7b8      	b.n	0x438ddfa6
438de034:	2b01      	cmp	r3, #1
438de036:	f040 80b8 	bne.w	0x438de1aa
438de03a:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438de03e:	2b00      	cmp	r3, #0
438de040:	f040 80d7 	bne.w	0x438de1f2
438de044:	f894 3134 	ldrb.w	r3, [r4, #308]	@ 0x134
438de048:	2b01      	cmp	r3, #1
438de04a:	d101      	bne.n	0x438de050
438de04c:	3301      	adds	r3, #1
438de04e:	e0d1      	b.n	0x438de1f4
438de050:	4ba1      	ldr	r3, [pc, #644]	@ (0x438de2d8)  ; =0x6c40e9 (signed 7094505)
438de052:	447b      	add	r3, pc  ; -> VA 0x43fa213f [0x00000000, 0x00000000]
438de054:	781b      	ldrb	r3, [r3, #0]
438de056:	b10b      	cbz	r3, 0x438de05c
438de058:	2302      	movs	r3, #2
438de05a:	e0cb      	b.n	0x438de1f4
438de05c:	f895 3591 	ldrb.w	r3, [r5, #1425]	@ 0x591
438de060:	2b01      	cmp	r3, #1
438de062:	d0f3      	beq.n	0x438de04c
438de064:	7aeb      	ldrb	r3, [r5, #11]
438de066:	2b01      	cmp	r3, #1
438de068:	f040 80c6 	bne.w	0x438de1f8
438de06c:	f895 3592 	ldrb.w	r3, [r5, #1426]	@ 0x592
438de070:	2b00      	cmp	r3, #0
438de072:	f040 80c1 	bne.w	0x438de1f8
438de076:	f895 0537 	ldrb.w	r0, [r5, #1335]	@ 0x537
438de07a:	2801      	cmp	r0, #1
438de07c:	f040 80bc 	bne.w	0x438de1f8
438de080:	f895 3089 	ldrb.w	r3, [r5, #137]	@ 0x89
438de084:	f895 e088 	ldrb.w	lr, [r5, #136]	@ 0x88
438de088:	b93b      	cbnz	r3, 0x438de09a
438de08a:	f8bd 00a6 	ldrh.w	r0, [sp, #166]	@ 0xa6
438de08e:	f8bd 30ae 	ldrh.w	r3, [sp, #174]	@ 0xae
438de092:	1ac3      	subs	r3, r0, r3
438de094:	4258      	negs	r0, r3
438de096:	eb40 0003 	adc.w	r0, r0, r3
438de09a:	f1be 0f00 	cmp.w	lr, #0
438de09e:	d005      	beq.n	0x438de0ac
438de0a0:	b120      	cbz	r0, 0x438de0ac
438de0a2:	f895 3084 	ldrb.w	r3, [r5, #132]	@ 0x84
438de0a6:	2b01      	cmp	r3, #1
438de0a8:	f040 80a6 	bne.w	0x438de1f8
438de0ac:	f8bd 20a0 	ldrh.w	r2, [sp, #160]	@ 0xa0
438de0b0:	f8bd 30a8 	ldrh.w	r3, [sp, #168]	@ 0xa8
438de0b4:	429a      	cmp	r2, r3
438de0b6:	f000 809f 	beq.w	0x438de1f8
438de0ba:	f895 3084 	ldrb.w	r3, [r5, #132]	@ 0x84
438de0be:	f8bd 10a4 	ldrh.w	r1, [sp, #164]	@ 0xa4
438de0c2:	2b01      	cmp	r3, #1
438de0c4:	bf0c      	ite	eq
438de0c6:	2355      	moveq	r3, #85	@ 0x55
438de0c8:	2300      	movne	r3, #0
438de0ca:	f1be 0f01 	cmp.w	lr, #1
438de0ce:	f8bd 80ac 	ldrh.w	r8, [sp, #172]	@ 0xac
438de0d2:	bf08      	it	eq
438de0d4:	f8b5 1098 	ldrheq.w	r1, [r5, #152]	@ 0x98
438de0d8:	f8bd 90a2 	ldrh.w	r9, [sp, #162]	@ 0xa2
438de0dc:	bf08      	it	eq
438de0de:	4688      	moveq	r8, r1
438de0e0:	f8bd e0aa 	ldrh.w	lr, [sp, #170]	@ 0xaa
438de0e4:	2801      	cmp	r0, #1
438de0e6:	f8b4 012c 	ldrh.w	r0, [r4, #300]	@ 0x12c
438de0ea:	f8bd 20a6 	ldrh.w	r2, [sp, #166]	@ 0xa6
438de0ee:	4486      	add	lr, r0
438de0f0:	4448      	add	r0, r9
438de0f2:	ebc3 0e0e 	rsb	lr, r3, lr
438de0f6:	4418      	add	r0, r3
438de0f8:	9b0b      	ldr	r3, [sp, #44]	@ 0x2c
438de0fa:	44c6      	add	lr, r8
438de0fc:	bf08      	it	eq
438de0fe:	f8b5  	ldrheq.w	r2, [r5, #154]	@ 0x9a
