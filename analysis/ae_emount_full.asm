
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
438de0fe:	f8b5 209a 	ldrheq.w	r2, [r5, #154]	@ 0x9a
438de102:	ebc8 0801 	rsb	r8, r8, r1
438de106:	f8bd c0ae 	ldrh.w	ip, [sp, #174]	@ 0xae
438de10a:	4408      	add	r0, r1
438de10c:	bf08      	it	eq
438de10e:	4694      	moveq	ip, r2
438de110:	4490      	add	r8, r2
438de112:	f8b3 9048 	ldrh.w	r9, [r3, #72]	@ 0x48
438de116:	ebcc 0808 	rsb	r8, ip, r8
438de11a:	f8b3 a036 	ldrh.w	sl, [r3, #54]	@ 0x36
438de11e:	1810      	adds	r0, r2, r0
438de120:	44e6      	add	lr, ip
438de122:	6baa      	ldr	r2, [r5, #56]	@ 0x38
438de124:	eb09 030a 	add.w	r3, r9, sl
438de128:	fa1f f888 	uxth.w	r8, r8
438de12c:	fa1f fe8e 	uxth.w	lr, lr
438de130:	b280      	uxth	r0, r0
438de132:	b29b      	uxth	r3, r3
438de134:	f5b8 7f00 	cmp.w	r8, #512	@ 0x200
438de138:	bf2c      	ite	cs
438de13a:	f44f 7880 	movcs.w	r8, #256	@ 0x100
438de13e:	f04f 0855 	movcc.w	r8, #85	@ 0x55
438de142:	b15a      	cbz	r2, 0x438de15c
438de144:	4573      	cmp	r3, lr
438de146:	bf3c      	itt	cc
438de148:	ebc3 080e 	rsbcc	r8, r3, lr
438de14c:	fa1f f888 	uxthcc.w	r8, r8
438de150:	4283      	cmp	r3, r0
438de152:	bf84      	itt	hi
438de154:	ebc0 0803 	rsbhi	r8, r0, r3
438de158:	fa1f f888 	uxthhi.w	r8, r8
438de15c:	4573      	cmp	r3, lr
438de15e:	d212      	bcs.n	0x438de186
438de160:	f8b4 112e 	ldrh.w	r1, [r4, #302]	@ 0x12e
438de164:	f8b5 2508 	ldrh.w	r2, [r5, #1288]	@ 0x508
438de168:	428a      	cmp	r2, r1
438de16a:	d20c      	bcs.n	0x438de186
438de16c:	2206      	movs	r2, #6
438de16e:	f884 2124 	strb.w	r2, [r4, #292]	@ 0x124
438de172:	f8b5 2508 	ldrh.w	r2, [r5, #1288]	@ 0x508
438de176:	ebc8 0101 	rsb	r1, r8, r1
438de17a:	428a      	cmp	r2, r1
438de17c:	bfb4      	ite	lt
438de17e:	f8a4 112e 	strhlt.w	r1, [r4, #302]	@ 0x12e
438de182:	f8a4 212e 	strhge.w	r2, [r4, #302]	@ 0x12e
438de186:	4283      	cmp	r3, r0
438de188:	d936      	bls.n	0x438de1f8
438de18a:	f611 fdff 	bl	0x436efd8c
438de18e:	f8b4 312e 	ldrh.w	r3, [r4, #302]	@ 0x12e
438de192:	4283      	cmp	r3, r0
438de194:	f0c0 87d0 	bcc.w	0x438df138
438de198:	e02e      	b.n	0x438de1f8
438de19a:	f8a4 812e 	strh.w	r8, [r4, #302]	@ 0x12e
438de19e:	e02b      	b.n	0x438de1f8
438de1a0:	f611 fdf4 	bl	0x436efd8c
438de1a4:	f8a4 012e 	strh.w	r0, [r4, #302]	@ 0x12e
438de1a8:	e026      	b.n	0x438de1f8
438de1aa:	2b03      	cmp	r3, #3
438de1ac:	d12b      	bne.n	0x438de206
438de1ae:	f894 3134 	ldrb.w	r3, [r4, #308]	@ 0x134
438de1b2:	2b01      	cmp	r3, #1
438de1b4:	d101      	bne.n	0x438de1ba
438de1b6:	3303      	adds	r3, #3
438de1b8:	e01c      	b.n	0x438de1f4
438de1ba:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438de1be:	b943      	cbnz	r3, 0x438de1d2
438de1c0:	7aeb      	ldrb	r3, [r5, #11]
438de1c2:	2b01      	cmp	r3, #1
438de1c4:	d118      	bne.n	0x438de1f8
438de1c6:	2202      	movs	r2, #2
438de1c8:	f884 3133 	strb.w	r3, [r4, #307]	@ 0x133
438de1cc:	f884 2124 	strb.w	r2, [r4, #292]	@ 0x124
438de1d0:	e012      	b.n	0x438de1f8
438de1d2:	f895 330f 	ldrb.w	r3, [r5, #783]	@ 0x30f
438de1d6:	b963      	cbnz	r3, 0x438de1f2
438de1d8:	f895 33c7 	ldrb.w	r3, [r5, #967]	@ 0x3c7
438de1dc:	b94b      	cbnz	r3, 0x438de1f2
438de1de:	4b3f      	ldr	r3, [pc, #252]	@ (0x438de2dc)  ; =0x6c3f56 (signed 7094102)
438de1e0:	f895 20a3 	ldrb.w	r2, [r5, #163]	@ 0xa3
438de1e4:	447b      	add	r3, pc  ; -> VA 0x43fa213e [0x00000000, 0x00000000]
438de1e6:	781b      	ldrb	r3, [r3, #0]
438de1e8:	4293      	cmp	r3, r2
438de1ea:	d005      	beq.n	0x438de1f8
438de1ec:	4b3c      	ldr	r3, [pc, #240]	@ (0x438de2e0)  ; =0x6c3f4c (signed 7094092)
438de1ee:	447b      	add	r3, pc  ; -> VA 0x43fa213e [0x00000000, 0x00000000]
438de1f0:	701a      	strb	r2, [r3, #0]
438de1f2:	2304      	movs	r3, #4
438de1f4:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438de1f8:	f8b5 256c 	ldrh.w	r2, [r5, #1388]	@ 0x56c
438de1fc:	f8b4 312e 	ldrh.w	r3, [r4, #302]	@ 0x12e
438de200:	18d3      	adds	r3, r2, r3
438de202:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438de206:	4628      	mov	r0, r5
438de208:	f22b f90a 	bl	0x43b09420
438de20c:	b310      	cbz	r0, 0x438de254
438de20e:	f895 3550 	ldrb.w	r3, [r5, #1360]	@ 0x550
438de212:	2b01      	cmp	r3, #1
438de214:	d11e      	bne.n	0x438de254
438de216:	f894 2124 	ldrb.w	r2, [r4, #292]	@ 0x124
438de21a:	2a02      	cmp	r2, #2
438de21c:	bf08      	it	eq
438de21e:	f884 3124 	strbeq.w	r3, [r4, #292]	@ 0x124
438de222:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438de226:	2b04      	cmp	r3, #4
438de228:	d102      	bne.n	0x438de230
438de22a:	3b01      	subs	r3, #1
438de22c:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438de230:	2300      	movs	r3, #0
438de232:	2201      	movs	r2, #1
438de234:	f884 3133 	strb.w	r3, [r4, #307]	@ 0x133
438de238:	f884 2127 	strb.w	r2, [r4, #295]	@ 0x127
438de23c:	f884 3128 	strb.w	r3, [r4, #296]	@ 0x128
438de240:	f8b5 350c 	ldrh.w	r3, [r5, #1292]	@ 0x50c
438de244:	f8b5 0508 	ldrh.w	r0, [r5, #1288]	@ 0x508
438de248:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438de24c:	f8a4 312a 	strh.w	r3, [r4, #298]	@ 0x12a
438de250:	f8a4 012e 	strh.w	r0, [r4, #302]	@ 0x12e
438de254:	f895 3588 	ldrb.w	r3, [r5, #1416]	@ 0x588
438de258:	b113      	cbz	r3, 0x438de260
438de25a:	2300      	movs	r3, #0
438de25c:	f884 3133 	strb.w	r3, [r4, #307]	@ 0x133
438de260:	2100      	movs	r1, #0
438de262:	f8ad 1098 	strh.w	r1, [sp, #152]	@ 0x98
438de266:	f8ad 109a 	strh.w	r1, [sp, #154]	@ 0x9a
438de26a:	f8ad 109c 	strh.w	r1, [sp, #156]	@ 0x9c
438de26e:	f8ad 109e 	strh.w	r1, [sp, #158]	@ 0x9e
438de272:	f8ad 1090 	strh.w	r1, [sp, #144]	@ 0x90
438de276:	f8ad 1092 	strh.w	r1, [sp, #146]	@ 0x92
438de27a:	f8ad 1094 	strh.w	r1, [sp, #148]	@ 0x94
438de27e:	f8ad 1096 	strh.w	r1, [sp, #150]	@ 0x96
438de282:	f611 fd83 	bl	0x436efd8c
438de286:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438de28a:	18c3      	adds	r3, r0, r3
438de28c:	a821      	add	r0, sp, #132	@ 0x84
438de28e:	b29b      	uxth	r3, r3
438de290:	930d      	str	r3, [sp, #52]	@ 0x34
438de292:	f612 f9db 	bl	0x436f064c
438de296:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438de29a:	2b01      	cmp	r3, #1
438de29c:	d13f      	bne.n	0x438de31e
438de29e:	4628      	mov	r0, r5
438de2a0:	f22b f8be 	bl	0x43b09420
438de2a4:	b1f0      	cbz	r0, 0x438de2e4
438de2a6:	f8b5 309c 	ldrh.w	r3, [r5, #156]	@ 0x9c
438de2aa:	e01d      	b.n	0x438de2e8
438de2ac:	178c      	asrs	r4, r1, #30
438de2ae:	0074      	lsls	r4, r6, #1
438de2b0:	2f14      	cmp	r7, #20
438de2b2:	0000      	movs	r0, r0
438de2b4:	619c      	str	r4, [r3, #24]
438de2b6:	0000      	movs	r0, r0
438de2b8:	5f74      	ldrsh	r4, [r6, r5]
438de2ba:	0000      	movs	r0, r0
438de2bc:	0414      	lsls	r4, r2, #16
438de2be:	0000      	movs	r0, r0
438de2c0:	6e7c      	ldr	r4, [r7, #100]	@ 0x64
438de2c2:	0000      	movs	r0, r0
438de2c4:	16b8      	asrs	r0, r7, #26
438de2c6:	0000      	movs	r0, r0
438de2c8:	1592      	asrs	r2, r2, #22
438de2ca:	0062      	lsls	r2, r4, #1
438de2cc:	1582      	asrs	r2, r0, #22
438de2ce:	0062      	lsls	r2, r4, #1
438de2d0:	1566      	asrs	r6, r4, #21
438de2d2:	0062      	lsls	r2, r4, #1
438de2d4:	4189      	sbcs	r1, r1
438de2d6:	006c      	lsls	r4, r5, #1
438de2d8:	40e9      	lsrs	r1, r5
438de2da:	006c      	lsls	r4, r5, #1
438de2dc:	3f56      	subs	r7, #86	@ 0x56
438de2de:	006c      	lsls	r4, r5, #1
438de2e0:	3f4c      	subs	r7, #76	@ 0x4c
438de2e2:	006c      	lsls	r4, r5, #1
438de2e4:	f8b5 3096 	ldrh.w	r3, [r5, #150]	@ 0x96
438de2e8:	f8ad 3098 	strh.w	r3, [sp, #152]	@ 0x98
438de2ec:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de2f0:	f8b5 3094 	ldrh.w	r3, [r5, #148]	@ 0x94
438de2f4:	f8ad 309a 	strh.w	r3, [sp, #154]	@ 0x9a
438de2f8:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de2fc:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
438de2fe:	2b03      	cmp	r3, #3
438de300:	d11f      	bne.n	0x438de342
438de302:	8eaa      	ldrh	r2, [r5, #52]	@ 0x34
438de304:	f8bd 3098 	ldrh.w	r3, [sp, #152]	@ 0x98
438de308:	f8bd 00c0 	ldrh.w	r0, [sp, #192]	@ 0xc0
438de30c:	18d3      	adds	r3, r2, r3
438de30e:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438de312:	aa26      	add	r2, sp, #152	@ 0x98
438de314:	f8ad 3098 	strh.w	r3, [sp, #152]	@ 0x98
438de318:	f20d fd8b 	bl	0x43aebe32
438de31c:	e011      	b.n	0x438de342
438de31e:	f895 a085 	ldrb.w	sl, [r5, #133]	@ 0x85
438de322:	f1ba 0f01 	cmp.w	sl, #1
438de326:	d10f      	bne.n	0x438de348
438de328:	f8b5 3092 	ldrh.w	r3, [r5, #146]	@ 0x92
438de32c:	f8ad 3098 	strh.w	r3, [sp, #152]	@ 0x98
438de330:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de334:	f8b5 308e 	ldrh.w	r3, [r5, #142]	@ 0x8e
438de338:	f8ad 309a 	strh.w	r3, [sp, #154]	@ 0x9a
438de33c:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de340:	e004      	b.n	0x438de34c
438de342:	f04f 0a01 	mov.w	sl, #1
438de346:	e001      	b.n	0x438de34c
438de348:	f04f 0a00 	mov.w	sl, #0
438de34c:	f8d5 32fc 	ldr.w	r3, [r5, #764]	@ 0x2fc
438de350:	2b01      	cmp	r3, #1
438de352:	d003      	beq.n	0x438de35c
438de354:	f8d5 3300 	ldr.w	r3, [r5, #768]	@ 0x300
438de358:	2b01      	cmp	r3, #1
438de35a:	d117      	bne.n	0x438de38c
438de35c:	f8b4 3138 	ldrh.w	r3, [r4, #312]	@ 0x138
438de360:	f8b4 2136 	ldrh.w	r2, [r4, #310]	@ 0x136
438de364:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de368:	2300      	movs	r3, #0
438de36a:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438de36e:	f8df 3adc 	ldr.w	r3, [pc, #2780]	@ 0x438dee4c
438de372:	f8ad 2090 	strh.w	r2, [sp, #144]	@ 0x90
438de376:	447b      	add	r3, pc
438de378:	f9b3 3000 	ldrsh.w	r3, [r3]
438de37c:	b183      	cbz	r3, 0x438de3a0
438de37e:	f8df 3ad0 	ldr.w	r3, [pc, #2768]	@ 0x438dee50
438de382:	447b      	add	r3, pc
438de384:	881b      	ldrh	r3, [r3, #0]
438de386:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de38a:	e009      	b.n	0x438de3a0
438de38c:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438de390:	2b01      	cmp	r3, #1
438de392:	d108      	bne.n	0x438de3a6
438de394:	2000      	movs	r0, #0
438de396:	f04f 0800 	mov.w	r8, #0
438de39a:	f8ad 0090 	strh.w	r0, [sp, #144]	@ 0x90
438de39e:	e003      	b.n	0x438de3a8
438de3a0:	f04f 0801 	mov.w	r8, #1
438de3a4:	e000      	b.n	0x438de3a8
438de3a6:	46d0      	mov	r8, sl
438de3a8:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438de3ac:	b983      	cbnz	r3, 0x438de3d0
438de3ae:	f894 3127 	ldrb.w	r3, [r4, #295]	@ 0x127
438de3b2:	b16b      	cbz	r3, 0x438de3d0
438de3b4:	f8b5 350c 	ldrh.w	r3, [r5, #1292]	@ 0x50c
438de3b8:	f04f 0801 	mov.w	r8, #1
438de3bc:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438de3c0:	f8ad 1092 	strh.w	r1, [sp, #146]	@ 0x92
438de3c4:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de3c8:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de3cc:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de3d0:	8828      	ldrh	r0, [r5, #0]
438de3d2:	f766 fcf3 	bl	0x43844dbc
438de3d6:	b3a0      	cbz	r0, 0x438de442
438de3d8:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438de3dc:	2b01      	cmp	r3, #1
438de3de:	d106      	bne.n	0x438de3ee
438de3e0:	f8b4 312c 	ldrh.w	r3, [r4, #300]	@ 0x12c
438de3e4:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de3e8:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de3ec:	e077      	b.n	0x438de4de
438de3ee:	2b03      	cmp	r3, #3
438de3f0:	d10c      	bne.n	0x438de40c
438de3f2:	f8b4 312c 	ldrh.w	r3, [r4, #300]	@ 0x12c
438de3f6:	f44f 5280 	mov.w	r2, #4096	@ 0x1000
438de3fa:	f8ad 2092 	strh.w	r2, [sp, #146]	@ 0x92
438de3fe:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de402:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de406:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de40a:	e068      	b.n	0x438de4de
438de40c:	2b04      	cmp	r3, #4
438de40e:	d166      	bne.n	0x438de4de
438de410:	f8b5 3096 	ldrh.w	r3, [r5, #150]	@ 0x96
438de414:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438de418:	f8bd 00a0 	ldrh.w	r0, [sp, #160]	@ 0xa0
438de41c:	f8bd 10a8 	ldrh.w	r1, [sp, #168]	@ 0xa8
438de420:	f8ad 30f6 	strh.w	r3, [sp, #246]	@ 0xf6
438de424:	f20d fd05 	bl	0x43aebe32
438de428:	f8bd 30f6 	ldrh.w	r3, [sp, #246]	@ 0xf6
438de42c:	f8b5 0094 	ldrh.w	r0, [r5, #148]	@ 0x94
438de430:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de434:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de438:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de43c:	f8ad 0092 	strh.w	r0, [sp, #146]	@ 0x92
438de440:	e04b      	b.n	0x438de4da
438de442:	8828      	ldrh	r0, [r5, #0]
438de444:	f765 fcc0 	bl	0x43843dc8
438de448:	2800      	cmp	r0, #0
438de44a:	d048      	beq.n	0x438de4de
438de44c:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438de450:	2b01      	cmp	r3, #1
438de452:	d109      	bne.n	0x438de468
438de454:	f8b4 112c 	ldrh.w	r1, [r4, #300]	@ 0x12c
438de458:	f44f 5280 	mov.w	r2, #4096	@ 0x1000
438de45c:	4698      	mov	r8, r3
438de45e:	f8ad 2092 	strh.w	r2, [sp, #146]	@ 0x92
438de462:	f8ad 1090 	strh.w	r1, [sp, #144]	@ 0x90
438de466:	e03a      	b.n	0x438de4de
438de468:	2b03      	cmp	r3, #3
438de46a:	d108      	bne.n	0x438de47e
438de46c:	f8b4 312c 	ldrh.w	r3, [r4, #300]	@ 0x12c
438de470:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de474:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de478:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de47c:	e01e      	b.n	0x438de4bc
438de47e:	2b04      	cmp	r3, #4
438de480:	d116      	bne.n	0x438de4b0
438de482:	f8b5 0096 	ldrh.w	r0, [r5, #150]	@ 0x96
438de486:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438de48a:	f8bd 10e8 	ldrh.w	r1, [sp, #232]	@ 0xe8
438de48e:	f8ad 00f6 	strh.w	r0, [sp, #246]	@ 0xf6
438de492:	f8bd 00c8 	ldrh.w	r0, [sp, #200]	@ 0xc8
438de496:	f20d fccc 	bl	0x43aebe32
438de49a:	f8bd 30f6 	ldrh.w	r3, [sp, #246]	@ 0xf6
438de49e:	f8b5 1094 	ldrh.w	r1, [r5, #148]	@ 0x94
438de4a2:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de4a6:	f8ad 30a0 	strh.w	r3, [sp, #160]	@ 0xa0
438de4aa:	f8ad 30a8 	strh.w	r3, [sp, #168]	@ 0xa8
438de4ae:	e012      	b.n	0x438de4d6
438de4b0:	2b05      	cmp	r3, #5
438de4b2:	d108      	bne.n	0x438de4c6
438de4b4:	f8b4 212c 	ldrh.w	r2, [r4, #300]	@ 0x12c
438de4b8:	f8ad 2090 	strh.w	r2, [sp, #144]	@ 0x90
438de4bc:	f44f 5380 	mov.w	r3, #4096	@ 0x1000
438de4c0:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de4c4:	e009      	b.n	0x438de4da
438de4c6:	2b06      	cmp	r3, #6
438de4c8:	d109      	bne.n	0x438de4de
438de4ca:	f8b4 012c 	ldrh.w	r0, [r4, #300]	@ 0x12c
438de4ce:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438de4d2:	f8ad 0090 	strh.w	r0, [sp, #144]	@ 0x90
438de4d6:	f8ad 1092 	strh.w	r1, [sp, #146]	@ 0x92
438de4da:	f04f 0801 	mov.w	r8, #1
438de4de:	4628      	mov	r0, r5
438de4e0:	f22a ff9e 	bl	0x43b09420
438de4e4:	b160      	cbz	r0, 0x438de500
438de4e6:	f895 3550 	ldrb.w	r3, [r5, #1360]	@ 0x550
438de4ea:	2b01      	cmp	r3, #1
438de4ec:	d108      	bne.n	0x438de500
438de4ee:	f8b5 250c 	ldrh.w	r2, [r5, #1292]	@ 0x50c
438de4f2:	4698      	mov	r8, r3
438de4f4:	f44f 5080 	mov.w	r0, #4096	@ 0x1000
438de4f8:	f8ad 0092 	strh.w	r0, [sp, #146]	@ 0x92
438de4fc:	f8ad 2090 	strh.w	r2, [sp, #144]	@ 0x90
438de500:	f8d5 3448 	ldr.w	r3, [r5, #1096]	@ 0x448
438de504:	2b01      	cmp	r3, #1
438de506:	d10b      	bne.n	0x438de520
438de508:	f8bd 30e4 	ldrh.w	r3, [sp, #228]	@ 0xe4
438de50c:	f5b3 5f80 	cmp.w	r3, #4096	@ 0x1000
438de510:	d215      	bcs.n	0x438de53e
438de512:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438de516:	2200      	movs	r2, #0
438de518:	f8ad 10e4 	strh.w	r1, [sp, #228]	@ 0xe4
438de51c:	9206      	str	r2, [sp, #24]
438de51e:	e014      	b.n	0x438de54a
438de520:	f895 3088 	ldrb.w	r3, [r5, #136]	@ 0x88
438de524:	2b01      	cmp	r3, #1
438de526:	d10c      	bne.n	0x438de542
438de528:	f8b5 1098 	ldrh.w	r1, [r5, #152]	@ 0x98
438de52c:	f8b4 2056 	ldrh.w	r2, [r4, #86]	@ 0x56
438de530:	4291      	cmp	r1, r2
438de532:	f8ad 109c 	strh.w	r1, [sp, #156]	@ 0x9c
438de536:	d907      	bls.n	0x438de548
438de538:	f8ad 209c 	strh.w	r2, [sp, #156]	@ 0x9c
438de53c:	e004      	b.n	0x438de548
438de53e:	2300      	movs	r3, #0
438de540:	e002      	b.n	0x438de548
438de542:	2000      	movs	r0, #0
438de544:	9006      	str	r0, [sp, #24]
438de546:	e000      	b.n	0x438de54a
438de548:	9306      	str	r3, [sp, #24]
438de54a:	f8d5 02b4 	ldr.w	r0, [r5, #692]	@ 0x2b4
438de54e:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438de552:	f229 f915 	bl	0x43b07780
438de556:	2802      	cmp	r0, #2
438de558:	d11d      	bne.n	0x438de596
438de55a:	6b2b      	ldr	r3, [r5, #48]	@ 0x30
438de55c:	b9db      	cbnz	r3, 0x438de596
438de55e:	f8bd 009c 	ldrh.w	r0, [sp, #156]	@ 0x9c
438de562:	f751 fc51 	bl	0x4382fe08
438de566:	2801      	cmp	r0, #1
438de568:	f040 85f3 	bne.w	0x438df152
438de56c:	e013      	b.n	0x438de596
438de56e:	2b17      	cmp	r3, #23
438de570:	d111      	bne.n	0x438de596
438de572:	f8b5 26ae 	ldrh.w	r2, [r5, #1710]	@ 0x6ae
438de576:	f8bd 309c 	ldrh.w	r3, [sp, #156]	@ 0x9c
438de57a:	18d3      	adds	r3, r2, r3
438de57c:	f8b4 2056 	ldrh.w	r2, [r4, #86]	@ 0x56
438de580:	b29b      	uxth	r3, r3
438de582:	f8ad 309c 	strh.w	r3, [sp, #156]	@ 0x9c
438de586:	4293      	cmp	r3, r2
438de588:	d803      	bhi.n	0x438de592
438de58a:	f8b4 2054 	ldrh.w	r2, [r4, #84]	@ 0x54
438de58e:	4293      	cmp	r3, r2
438de590:	d201      	bcs.n	0x438de596
438de592:	f8ad 209c 	strh.w	r2, [sp, #156]	@ 0x9c
438de596:	f8d5 3300 	ldr.w	r3, [r5, #768]	@ 0x300
438de59a:	2b01      	cmp	r3, #1
438de59c:	d12c      	bne.n	0x438de5f8
438de59e:	f8df 38b4 	ldr.w	r3, [pc, #2228]	@ 0x438dee54
438de5a2:	f8b4 113a 	ldrh.w	r1, [r4, #314]	@ 0x13a
438de5a6:	447b      	add	r3, pc
438de5a8:	f9b3 3000 	ldrsh.w	r3, [r3]
438de5ac:	f8ad 1094 	strh.w	r1, [sp, #148]	@ 0x94
438de5b0:	b12b      	cbz	r3, 0x438de5be
438de5b2:	f8df 38a4 	ldr.w	r3, [pc, #2212]	@ 0x438dee58
438de5b6:	447b      	add	r3, pc
438de5b8:	881b      	ldrh	r3, [r3, #0]
438de5ba:	f8ad 3094 	strh.w	r3, [sp, #148]	@ 0x94
438de5be:	f8df 389c 	ldr.w	r3, [pc, #2204]	@ 0x438dee5c
438de5c2:	58f3      	ldr	r3, [r6, r3]
438de5c4:	681b      	ldr	r3, [r3, #0]
438de5c6:	f893 31c8 	ldrb.w	r3, [r3, #456]	@ 0x1c8
438de5ca:	b15b      	cbz	r3, 0x438de5e4
438de5cc:	f8b4 213c 	ldrh.w	r2, [r4, #316]	@ 0x13c
438de5d0:	f8bd 30ce 	ldrh.w	r3, [sp, #206]	@ 0xce
438de5d4:	429a      	cmp	r2, r3
438de5d6:	d905      	bls.n	0x438de5e4
438de5d8:	f8bd 1094 	ldrh.w	r1, [sp, #148]	@ 0x94
438de5dc:	1852      	adds	r2, r2, r1
438de5de:	1ad3      	subs	r3, r2, r3
438de5e0:	f8ad 3094 	strh.w	r3, [sp, #148]	@ 0x94
438de5e4:	f8bd 00cc 	ldrh.w	r0, [sp, #204]	@ 0xcc
438de5e8:	aa25      	add	r2, sp, #148	@ 0x94
438de5ea:	f8bd 10ec 	ldrh.w	r1, [sp, #236]	@ 0xec
438de5ee:	f04f 0b01 	mov.w	fp, #1
438de5f2:	f20d fc1e 	bl	0x43aebe32
438de5f6:	e019      	b.n	0x438de62c
438de5f8:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438de5fc:	2b01      	cmp	r3, #1
438de5fe:	d008      	beq.n	0x438de612
438de600:	4628      	mov	r0, r5
438de602:	994a      	ldr	r1, [sp, #296]	@ 0x128
438de604:	4622      	mov	r2, r4
438de606:	f229 fb42 	bl	0x43b07c8e
438de60a:	4681      	mov	r9, r0
438de60c:	2800      	cmp	r0, #0
438de60e:	f000 85a7 	beq.w	0x438df160
438de612:	f04f 0b00 	mov.w	fp, #0
438de616:	e009      	b.n	0x438de62c
438de618:	f895 b088 	ldrb.w	fp, [r5, #136]	@ 0x88
438de61c:	f1bb 0f01 	cmp.w	fp, #1
438de620:	bf12      	itee	ne
438de622:	46cb      	movne	fp, r9
438de624:	f8b5 2098 	ldrheq.w	r2, [r5, #152]	@ 0x98
438de628:	f8ad 2094 	strheq.w	r2, [sp, #148]	@ 0x94
438de62c:	f895 3089 	ldrb.w	r3, [r5, #137]	@ 0x89
438de630:	2b01      	cmp	r3, #1
438de632:	d105      	bne.n	0x438de640
438de634:	f8b5 009a 	ldrh.w	r0, [r5, #154]	@ 0x9a
438de638:	930a      	str	r3, [sp, #40]	@ 0x28
438de63a:	f8ad 009e 	strh.w	r0, [sp, #158]	@ 0x9e
438de63e:	e001      	b.n	0x438de644
438de640:	2100      	movs	r1, #0
438de642:	910a      	str	r1, [sp, #40]	@ 0x28
438de644:	f8d5 9300 	ldr.w	r9, [r5, #768]	@ 0x300
438de648:	f1b9 0f01 	cmp.w	r9, #1
438de64c:	d10c      	bne.n	0x438de668
438de64e:	f8b4 213c 	ldrh.w	r2, [r4, #316]	@ 0x13c
438de652:	f8bd 00ce 	ldrh.w	r0, [sp, #206]	@ 0xce
438de656:	f8bd 10ee 	ldrh.w	r1, [sp, #238]	@ 0xee
438de65a:	f8ad 2096 	strh.w	r2, [sp, #150]	@ 0x96
438de65e:	f10d 0296 	add.w	r2, sp, #150	@ 0x96
438de662:	f20d fbe6 	bl	0x43aebe32
438de666:	e018      	b.n	0x438de69a
438de668:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438de66c:	2b01      	cmp	r3, #1
438de66e:	d008      	beq.n	0x438de682
438de670:	4628      	mov	r0, r5
438de672:	994a      	ldr	r1, [sp, #296]	@ 0x128
438de674:	4622      	mov	r2, r4
438de676:	f229 fb0a 	bl	0x43b07c8e
438de67a:	4681      	mov	r9, r0
438de67c:	2800      	cmp	r0, #0
438de67e:	f000 8578 	beq.w	0x438df172
438de682:	f04f 0900 	mov.w	r9, #0
438de686:	e008      	b.n	0x438de69a
438de688:	f895 3089 	ldrb.w	r3, [r5, #137]	@ 0x89
438de68c:	2b01      	cmp	r3, #1
438de68e:	d104      	bne.n	0x438de69a
438de690:	f8b5 009a 	ldrh.w	r0, [r5, #154]	@ 0x9a
438de694:	4699      	mov	r9, r3
438de696:	f8ad 0096 	strh.w	r0, [sp, #150]	@ 0x96
438de69a:	f897 3020 	ldrb.w	r3, [r7, #32]
438de69e:	2b01      	cmp	r3, #1
438de6a0:	d119      	bne.n	0x438de6d6
438de6a2:	8a3a      	ldrh	r2, [r7, #16]
438de6a4:	8abb      	ldrh	r3, [r7, #20]
438de6a6:	f8ad 2098 	strh.w	r2, [sp, #152]	@ 0x98
438de6aa:	b113      	cbz	r3, 0x438de6b2
438de6ac:	f8ad 309a 	strh.w	r3, [sp, #154]	@ 0x9a
438de6b0:	e003      	b.n	0x438de6ba
438de6b2:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438de6b6:	f8ad 109a 	strh.w	r1, [sp, #154]	@ 0x9a
438de6ba:	f8df 17a4 	ldr.w	r1, [pc, #1956]	@ 0x438dee60
438de6be:	5871      	ldr	r1, [r6, r1]
438de6c0:	7809      	ldrb	r1, [r1, #0]
438de6c2:	b159      	cbz	r1, 0x438de6dc
438de6c4:	f04f 0801 	mov.w	r8, #1
438de6c8:	f8ad 2090 	strh.w	r2, [sp, #144]	@ 0x90
438de6cc:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de6d0:	f8cd 801c 	str.w	r8, [sp, #28]
438de6d4:	e004      	b.n	0x438de6e0
438de6d6:	f8cd a01c 	str.w	sl, [sp, #28]
438de6da:	e001      	b.n	0x438de6e0
438de6dc:	2201      	movs	r2, #1
438de6de:	9207      	str	r2, [sp, #28]
438de6e0:	7f3b      	ldrb	r3, [r7, #28]
438de6e2:	2b01      	cmp	r3, #1
438de6e4:	d110      	bne.n	0x438de708
438de6e6:	88bb      	ldrh	r3, [r7, #4]
438de6e8:	f8ad 3090 	strh.w	r3, [sp, #144]	@ 0x90
438de6ec:	893b      	ldrh	r3, [r7, #8]
438de6ee:	b113      	cbz	r3, 0x438de6f6
438de6f0:	f8ad 3092 	strh.w	r3, [sp, #146]	@ 0x92
438de6f4:	e003      	b.n	0x438de6fe
438de6f6:	f44f 5080 	mov.w	r0, #4096	@ 0x1000
438de6fa:	f8ad 0092 	strh.w	r0, [sp, #146]	@ 0x92
438de6fe:	f04f 0801 	mov.w	r8, #1
438de702:	2300      	movs	r3, #0
438de704:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438de708:	7ffb      	ldrb	r3, [r7, #31]
438de70a:	2b01      	cmp	r3, #1
438de70c:	d103      	bne.n	0x438de716
438de70e:	89f9      	ldrh	r1, [r7, #14]
438de710:	9306      	str	r3, [sp, #24]
438de712:	f8ad 109c 	strh.w	r1, [sp, #156]	@ 0x9c
438de716:	7efb      	ldrb	r3, [r7, #27]
438de718:	2b01      	cmp	r3, #1
438de71a:	d103      	bne.n	0x438de724
438de71c:	887a      	ldrh	r2, [r7, #2]
438de71e:	469b      	mov	fp, r3
438de720:	f8ad 2094 	strh.w	r2, [sp, #148]	@ 0x94
438de724:	f897 306b 	ldrb.w	r3, [r7, #107]	@ 0x6b
438de728:	2b01      	cmp	r3, #1
438de72a:	d104      	bne.n	0x438de736
438de72c:	f8b4 0182 	ldrh.w	r0, [r4, #386]	@ 0x182
438de730:	469b      	mov	fp, r3
438de732:	f8ad 0094 	strh.w	r0, [sp, #148]	@ 0x94
438de736:	f897 3021 	ldrb.w	r3, [r7, #33]	@ 0x21
438de73a:	2b01      	cmp	r3, #1
438de73c:	d103      	bne.n	0x438de746
438de73e:	8a79      	ldrh	r1, [r7, #18]
438de740:	930a      	str	r3, [sp, #40]	@ 0x28
438de742:	f8ad 109e 	strh.w	r1, [sp, #158]	@ 0x9e
438de746:	7f7b      	ldrb	r3, [r7, #29]
438de748:	2b01      	cmp	r3, #1
438de74a:	d103      	bne.n	0x438de754
438de74c:	88fa      	ldrh	r2, [r7, #6]
438de74e:	4699      	mov	r9, r3
438de750:	f8ad 2096 	strh.w	r2, [sp, #150]	@ 0x96
438de754:	f897 306c 	ldrb.w	r3, [r7, #108]	@ 0x6c
438de758:	2b01      	cmp	r3, #1
438de75a:	d104      	bne.n	0x438de766
438de75c:	f8b4 0184 	ldrh.w	r0, [r4, #388]	@ 0x184
438de760:	4699      	mov	r9, r3
438de762:	f8ad 0096 	strh.w	r0, [sp, #150]	@ 0x96
438de766:	2030      	movs	r0, #48	@ 0x30
438de768:	a926      	add	r1, sp, #152	@ 0x98
438de76a:	f75c fe21 	bl	0x4383b3b0
438de76e:	f8bd 3098 	ldrh.w	r3, [sp, #152]	@ 0x98
438de772:	b95b      	cbnz	r3, 0x438de78c
438de774:	9907      	ldr	r1, [sp, #28]
438de776:	9a06      	ldr	r2, [sp, #24]
438de778:	ea41 030a 	orr.w	r3, r1, sl
438de77c:	980a      	ldr	r0, [sp, #40]	@ 0x28
438de77e:	ea42 0303 	orr.w	r3, r2, r3
438de782:	ea40 0303 	orr.w	r3, r0, r3
438de786:	b2db      	uxtb	r3, r3
438de788:	9308      	str	r3, [sp, #32]
438de78a:	e002      	b.n	0x438de792
438de78c:	2101      	movs	r1, #1
438de78e:	9107      	str	r1, [sp, #28]
438de790:	9108      	str	r1, [sp, #32]
438de792:	f8bd 309a 	ldrh.w	r3, [sp, #154]	@ 0x9a
438de796:	b913      	cbnz	r3, 0x438de79e
438de798:	f8cd a030 	str.w	sl, [sp, #48]	@ 0x30
438de79c:	e002      	b.n	0x438de7a4
438de79e:	2201      	movs	r2, #1
438de7a0:	9208      	str	r2, [sp, #32]
438de7a2:	920c      	str	r2, [sp, #48]	@ 0x30
438de7a4:	f8bd 309c 	ldrh.w	r3, [sp, #156]	@ 0x9c
438de7a8:	b113      	cbz	r3, 0x438de7b0
438de7aa:	2301      	movs	r3, #1
438de7ac:	9308      	str	r3, [sp, #32]
438de7ae:	9306      	str	r3, [sp, #24]
438de7b0:	f8bd 309e 	ldrh.w	r3, [sp, #158]	@ 0x9e
438de7b4:	b113      	cbz	r3, 0x438de7bc
438de7b6:	2001      	movs	r0, #1
438de7b8:	9008      	str	r0, [sp, #32]
438de7ba:	900a      	str	r0, [sp, #40]	@ 0x28
438de7bc:	f895 354f 	ldrb.w	r3, [r5, #1359]	@ 0x54f
438de7c0:	2b01      	cmp	r3, #1
438de7c2:	d103      	bne.n	0x438de7cc
438de7c4:	2032      	movs	r0, #50	@ 0x32
438de7c6:	a924      	add	r1, sp, #144	@ 0x90
438de7c8:	f75c fdf2 	bl	0x4383b3b0
438de7cc:	2031      	movs	r0, #49	@ 0x31
438de7ce:	a924      	add	r1, sp, #144	@ 0x90
438de7d0:	f75c fdee 	bl	0x4383b3b0
438de7d4:	f8bd 3090 	ldrh.w	r3, [sp, #144]	@ 0x90
438de7d8:	b93b      	cbnz	r3, 0x438de7ea
438de7da:	ea48 030a 	orr.w	r3, r8, sl
438de7de:	ea4b 0303 	orr.w	r3, fp, r3
438de7e2:	ea49 0303 	orr.w	r3, r9, r3
438de7e6:	b2db      	uxtb	r3, r3
438de7e8:	e002      	b.n	0x438de7f0
438de7ea:	f04f 0801 	mov.w	r8, #1
438de7ee:	4643      	mov	r3, r8
438de7f0:	f8bd 2092 	ldrh.w	r2, [sp, #146]	@ 0x92
438de7f4:	b10a      	cbz	r2, 0x438de7fa
438de7f6:	2301      	movs	r3, #1
438de7f8:	469a      	mov	sl, r3
438de7fa:	f8bd 2094 	ldrh.w	r2, [sp, #148]	@ 0x94
438de7fe:	b10a      	cbz	r2, 0x438de804
438de800:	2301      	movs	r3, #1
438de802:	469b      	mov	fp, r3
438de804:	f8bd 2096 	ldrh.w	r2, [sp, #150]	@ 0x96
438de808:	b10a      	cbz	r2, 0x438de80e
438de80a:	2301      	movs	r3, #1
438de80c:	4699      	mov	r9, r3
438de80e:	9907      	ldr	r1, [sp, #28]
438de810:	2901      	cmp	r1, #1
438de812:	d10b      	bne.n	0x438de82c
438de814:	f897 2020 	ldrb.w	r2, [r7, #32]
438de818:	2a01      	cmp	r2, #1
438de81a:	d007      	beq.n	0x438de82c
438de81c:	f8b5 150c 	ldrh.w	r1, [r5, #1292]	@ 0x50c
438de820:	aa26      	add	r2, sp, #152	@ 0x98
438de822:	980d      	ldr	r0, [sp, #52]	@ 0x34
438de824:	9305      	str	r3, [sp, #20]
438de826:	f20d fb04 	bl	0x43aebe32
438de82a:	9b05      	ldr	r3, [sp, #20]
438de82c:	f1b8 0f01 	cmp.w	r8, #1
438de830:	d10a      	bne.n	0x438de848
438de832:	7f3a      	ldrb	r2, [r7, #28]
438de834:	2a01      	cmp	r2, #1
438de836:	d007      	beq.n	0x438de848
438de838:	f8b5 150c 	ldrh.w	r1, [r5, #1292]	@ 0x50c
438de83c:	aa24      	add	r2, sp, #144	@ 0x90
438de83e:	980d      	ldr	r0, [sp, #52]	@ 0x34
438de840:	9305      	str	r3, [sp, #20]
438de842:	f20d faf6 	bl	0x43aebe32
438de846:	9b05      	ldr	r3, [sp, #20]
438de848:	2208      	movs	r2, #8
438de84a:	a926      	add	r1, sp, #152	@ 0x98
438de84c:	4620      	mov	r0, r4
438de84e:	9305      	str	r3, [sp, #20]
438de850:	f0e6 ed66 	blx	0x439c5320
438de854:	2208      	movs	r2, #8
438de856:	a924      	add	r1, sp, #144	@ 0x90
438de858:	f104 0008 	add.w	r0, r4, #8
438de85c:	f0e6 ed60 	blx	0x439c5320
438de860:	9a0c      	ldr	r2, [sp, #48]	@ 0x30
438de862:	f884 a011 	strb.w	sl, [r4, #17]
438de866:	f1b8 0f01 	cmp.w	r8, #1
438de86a:	f884 8013 	strb.w	r8, [r4, #19]
438de86e:	7422      	strb	r2, [r4, #16]
438de870:	9807      	ldr	r0, [sp, #28]
438de872:	f884 b015 	strb.w	fp, [r4, #21]
438de876:	f884 9017 	strb.w	r9, [r4, #23]
438de87a:	74a0      	strb	r0, [r4, #18]
438de87c:	9906      	ldr	r1, [sp, #24]
438de87e:	7521      	strb	r1, [r4, #20]
438de880:	9a0a      	ldr	r2, [sp, #40]	@ 0x28
438de882:	75a2      	strb	r2, [r4, #22]
438de884:	9808      	ldr	r0, [sp, #32]
438de886:	7620      	strb	r0, [r4, #24]
438de888:	9b05      	ldr	r3, [sp, #20]
438de88a:	7663      	strb	r3, [r4, #25]
438de88c:	d10c      	bne.n	0x438de8a8
438de88e:	8923      	ldrh	r3, [r4, #8]
438de890:	f895 254f 	ldrb.w	r2, [r5, #1359]	@ 0x54f
438de894:	f8ad 30c8 	strh.w	r3, [sp, #200]	@ 0xc8
438de898:	2a01      	cmp	r2, #1
438de89a:	f8ad 30e8 	strh.w	r3, [sp, #232]	@ 0xe8
438de89e:	bf04      	itt	eq
438de8a0:	f8ad 30a0 	strheq.w	r3, [sp, #160]	@ 0xa0
438de8a4:	f8ad 30a8 	strheq.w	r3, [sp, #168]	@ 0xa8
438de8a8:	f1ba 0f01 	cmp.w	sl, #1
438de8ac:	d108      	bne.n	0x438de8c0
438de8ae:	8963      	ldrh	r3, [r4, #10]
438de8b0:	f8ad 30a2 	strh.w	r3, [sp, #162]	@ 0xa2
438de8b4:	f8ad 30aa 	strh.w	r3, [sp, #170]	@ 0xaa
438de8b8:	f8ad 30ca 	strh.w	r3, [sp, #202]	@ 0xca
438de8bc:	f8ad 30ea 	strh.w	r3, [sp, #234]	@ 0xea
438de8c0:	f1bb 0f01 	cmp.w	fp, #1
438de8c4:	d108      	bne.n	0x438de8d8
438de8c6:	89a3      	ldrh	r3, [r4, #12]
438de8c8:	f8ad 30a4 	strh.w	r3, [sp, #164]	@ 0xa4
438de8cc:	f8ad 30ac 	strh.w	r3, [sp, #172]	@ 0xac
438de8d0:	f8ad 30cc 	strh.w	r3, [sp, #204]	@ 0xcc
438de8d4:	f8ad 30ec 	strh.w	r3, [sp, #236]	@ 0xec
438de8d8:	f1b9 0f01 	cmp.w	r9, #1
438de8dc:	d108      	bne.n	0x438de8f0
438de8de:	89e3      	ldrh	r3, [r4, #14]
438de8e0:	f8ad 30a6 	strh.w	r3, [sp, #166]	@ 0xa6
438de8e4:	f8ad 30ae 	strh.w	r3, [sp, #174]	@ 0xae
438de8e8:	f8ad 30ce 	strh.w	r3, [sp, #206]	@ 0xce
438de8ec:	f8ad 30ee 	strh.w	r3, [sp, #238]	@ 0xee
438de8f0:	9907      	ldr	r1, [sp, #28]
438de8f2:	2901      	cmp	r1, #1
438de8f4:	d104      	bne.n	0x438de900
438de8f6:	8823      	ldrh	r3, [r4, #0]
438de8f8:	f8ad 30c0 	strh.w	r3, [sp, #192]	@ 0xc0
438de8fc:	f8ad 30e0 	strh.w	r3, [sp, #224]	@ 0xe0
438de900:	9a0c      	ldr	r2, [sp, #48]	@ 0x30
438de902:	2a01      	cmp	r2, #1
438de904:	d104      	bne.n	0x438de910
438de906:	8863      	ldrh	r3, [r4, #2]
438de908:	f8ad 30c2 	strh.w	r3, [sp, #194]	@ 0xc2
438de90c:	f8ad 30e2 	strh.w	r3, [sp, #226]	@ 0xe2
438de910:	9b06      	ldr	r3, [sp, #24]
438de912:	2b01      	cmp	r3, #1
438de914:	d104      	bne.n	0x438de920
438de916:	88a3      	ldrh	r3, [r4, #4]
438de918:	f8ad 30c4 	strh.w	r3, [sp, #196]	@ 0xc4
438de91c:	f8ad 30e4 	strh.w	r3, [sp, #228]	@ 0xe4
438de920:	980a      	ldr	r0, [sp, #40]	@ 0x28
438de922:	2801      	cmp	r0, #1
438de924:	d104      	bne.n	0x438de930
438de926:	88e3      	ldrh	r3, [r4, #6]
438de928:	f8ad 30c6 	strh.w	r3, [sp, #198]	@ 0xc6
438de92c:	f8ad 30e6 	strh.w	r3, [sp, #230]	@ 0xe6
438de930:	f8bd 20e2 	ldrh.w	r2, [sp, #226]	@ 0xe2
438de934:	f8bd 30e0 	ldrh.w	r3, [sp, #224]	@ 0xe0
438de938:	18d3      	adds	r3, r2, r3
438de93a:	f8bd 20e4 	ldrh.w	r2, [sp, #228]	@ 0xe4
438de93e:	189b      	adds	r3, r3, r2
438de940:	f8bd 20e6 	ldrh.w	r2, [sp, #230]	@ 0xe6
438de944:	189b      	adds	r3, r3, r2
438de946:	f8bd 20c2 	ldrh.w	r2, [sp, #194]	@ 0xc2
438de94a:	f8a4 306c 	strh.w	r3, [r4, #108]	@ 0x6c
438de94e:	f8bd 30c0 	ldrh.w	r3, [sp, #192]	@ 0xc0
438de952:	18d3      	adds	r3, r2, r3
438de954:	f8bd 20c4 	ldrh.w	r2, [sp, #196]	@ 0xc4
438de958:	189b      	adds	r3, r3, r2
438de95a:	f8bd 20c6 	ldrh.w	r2, [sp, #198]	@ 0xc6
438de95e:	189b      	adds	r3, r3, r2
438de960:	f8bd 20ea 	ldrh.w	r2, [sp, #234]	@ 0xea
438de964:	f8a4 306e 	strh.w	r3, [r4, #110]	@ 0x6e
438de968:	f8bd 30e8 	ldrh.w	r3, [sp, #232]	@ 0xe8
438de96c:	18d3      	adds	r3, r2, r3
438de96e:	f8bd 20ec 	ldrh.w	r2, [sp, #236]	@ 0xec
438de972:	189b      	adds	r3, r3, r2
438de974:	f8bd 20ee 	ldrh.w	r2, [sp, #238]	@ 0xee
438de978:	189b      	adds	r3, r3, r2
438de97a:	f8bd 20ca 	ldrh.w	r2, [sp, #202]	@ 0xca
438de97e:	f8a4 305c 	strh.w	r3, [r4, #92]	@ 0x5c
438de982:	f8bd 30c8 	ldrh.w	r3, [sp, #200]	@ 0xc8
438de986:	18d3      	adds	r3, r2, r3
438de988:	f8bd 20cc 	ldrh.w	r2, [sp, #204]	@ 0xcc
438de98c:	189b      	adds	r3, r3, r2
438de98e:	f8bd 20ce 	ldrh.w	r2, [sp, #206]	@ 0xce
438de992:	189b      	adds	r3, r3, r2
438de994:	f8bd 20aa 	ldrh.w	r2, [sp, #170]	@ 0xaa
438de998:	f8a4 305e 	strh.w	r3, [r4, #94]	@ 0x5e
438de99c:	f8bd 30a8 	ldrh.w	r3, [sp, #168]	@ 0xa8
438de9a0:	18d3      	adds	r3, r2, r3
438de9a2:	f8bd 20ac 	ldrh.w	r2, [sp, #172]	@ 0xac
438de9a6:	189b      	adds	r3, r3, r2
438de9a8:	f8bd 20ae 	ldrh.w	r2, [sp, #174]	@ 0xae
438de9ac:	189b      	adds	r3, r3, r2
438de9ae:	f8bd 20a2 	ldrh.w	r2, [sp, #162]	@ 0xa2
438de9b2:	f8a4 3060 	strh.w	r3, [r4, #96]	@ 0x60
438de9b6:	f8bd 30a0 	ldrh.w	r3, [sp, #160]	@ 0xa0
438de9ba:	18d3      	adds	r3, r2, r3
438de9bc:	f8bd 20a4 	ldrh.w	r2, [sp, #164]	@ 0xa4
438de9c0:	189b      	adds	r3, r3, r2
438de9c2:	f8bd 20a6 	ldrh.w	r2, [sp, #166]	@ 0xa6
438de9c6:	189b      	adds	r3, r3, r2
438de9c8:	f8a4 3062 	strh.w	r3, [r4, #98]	@ 0x62
438de9cc:	2300      	movs	r3, #0
438de9ce:	f884 329e 	strb.w	r3, [r4, #670]	@ 0x29e
438de9d2:	f8a4 32a0 	strh.w	r3, [r4, #672]	@ 0x2a0
438de9d6:	f8df 348c 	ldr.w	r3, [pc, #1164]	@ 0x438dee64
438de9da:	58f3      	ldr	r3, [r6, r3]
438de9dc:	f893 3050 	ldrb.w	r3, [r3, #80]	@ 0x50
438de9e0:	b1fb      	cbz	r3, 0x438dea22
438de9e2:	a80f      	add	r0, sp, #60	@ 0x3c
438de9e4:	f74f f8f2 	bl	0x4382dbcc
438de9e8:	994a      	ldr	r1, [sp, #296]	@ 0x128
438de9ea:	9f16      	ldr	r7, [sp, #88]	@ 0x58
438de9ec:	788b      	ldrb	r3, [r1, #2]
438de9ee:	2b01      	cmp	r3, #1
438de9f0:	d117      	bne.n	0x438dea22
438de9f2:	f8d5 02b4 	ldr.w	r0, [r5, #692]	@ 0x2b4
438de9f6:	2802      	cmp	r0, #2
438de9f8:	d904      	bls.n	0x438dea04
438de9fa:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438de9fe:	f228 febf 	bl	0x43b07780
438dea02:	b170      	cbz	r0, 0x438dea22
438dea04:	f8d5 3348 	ldr.w	r3, [r5, #840]	@ 0x348
438dea08:	3b03      	subs	r3, #3
438dea0a:	2b01      	cmp	r3, #1
438dea0c:	f240 83ba 	bls.w	0x438df184
438dea10:	f8df 3454 	ldr.w	r3, [pc, #1108]	@ 0x438dee68
438dea14:	58f3      	ldr	r3, [r6, r3]
438dea16:	7d1b      	ldrb	r3, [r3, #20]
438dea18:	2b01      	cmp	r3, #1
438dea1a:	d102      	bne.n	0x438dea22
438dea1c:	2f01      	cmp	r7, #1
438dea1e:	f000 83b1 	beq.w	0x438df184
438dea22:	4628      	mov	r0, r5
438dea24:	f22a fcfc 	bl	0x43b09420
438dea28:	ab32      	add	r3, sp, #200	@ 0xc8
438dea2a:	b130      	cbz	r0, 0x438dea3a
438dea2c:	9300      	str	r3, [sp, #0]
438dea2e:	2004      	movs	r0, #4
438dea30:	f8df 3438 	ldr.w	r3, [pc, #1080]	@ 0x438dee6c
438dea34:	447b      	add	r3, pc
438dea36:	9301      	str	r3, [sp, #4]
438dea38:	e004      	b.n	0x438dea44
438dea3a:	9300      	str	r3, [sp, #0]
438dea3c:	f8df 3430 	ldr.w	r3, [pc, #1072]	@ 0x438dee70
438dea40:	447b      	add	r3, pc
438dea42:	9301      	str	r3, [sp, #4]
438dea44:	f8df 742c 	ldr.w	r7, [pc, #1068]	@ 0x438dee74
438dea48:	4629      	mov	r1, r5
438dea4a:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438dea4c:	ab3a      	add	r3, sp, #232	@ 0xe8
438dea4e:	f000 fdef 	bl	0x438df630
438dea52:	447f      	add	r7, pc
438dea54:	ab30      	add	r3, sp, #192	@ 0xc0
438dea56:	9701      	str	r7, [sp, #4]
438dea58:	9300      	str	r3, [sp, #0]
438dea5a:	2003      	movs	r0, #3
438dea5c:	f894 329e 	ldrb.w	r3, [r4, #670]	@ 0x29e
438dea60:	4629      	mov	r1, r5
438dea62:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438dea64:	f04f 0900 	mov.w	r9, #0
438dea68:	f8df 840c 	ldr.w	r8, [pc, #1036]	@ 0x438dee78
438dea6c:	f504 7a9b 	add.w	sl, r4, #310	@ 0x136
438dea70:	9302      	str	r3, [sp, #8]
438dea72:	ab38      	add	r3, sp, #224	@ 0xe0
438dea74:	f001 fa44 	bl	0x438dff00
438dea78:	2004      	movs	r0, #4
438dea7a:	ab28      	add	r3, sp, #160	@ 0xa0
438dea7c:	4629      	mov	r1, r5
438dea7e:	9300      	str	r3, [sp, #0]
438dea80:	ab2a      	add	r3, sp, #168	@ 0xa8
438dea82:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438dea84:	44f8      	add	r8, pc
438dea86:	f8cd 8004 	str.w	r8, [sp, #4]
438dea8a:	f000 fdd1 	bl	0x438df630
438dea8e:	f10d 03fe 	add.w	r3, sp, #254	@ 0xfe
438dea92:	4629      	mov	r1, r5
438dea94:	9300      	str	r3, [sp, #0]
438dea96:	f10d 03fa 	add.w	r3, sp, #250	@ 0xfa
438dea9a:	9a4a      	ldr	r2, [sp, #296]	@ 0x128
438dea9c:	9301      	str	r3, [sp, #4]
438dea9e:	ab3f      	add	r3, sp, #252	@ 0xfc
438deaa0:	980b      	ldr	r0, [sp, #44]	@ 0x2c
438deaa2:	9302      	str	r3, [sp, #8]
438deaa4:	4623      	mov	r3, r4
438deaa6:	f8ad 90fe 	strh.w	r9, [sp, #254]	@ 0xfe
438deaaa:	f8ad 90fc 	strh.w	r9, [sp, #252]	@ 0xfc
438deaae:	f8ad 90fa 	strh.w	r9, [sp, #250]	@ 0xfa
438deab2:	f751 fd17 	bl	0x438304e4
438deab6:	f8bd 20fa 	ldrh.w	r2, [sp, #250]	@ 0xfa
438deaba:	4629      	mov	r1, r5
438deabc:	f8bd 30fc 	ldrh.w	r3, [sp, #252]	@ 0xfc
438deac0:	f8a4 228c 	strh.w	r2, [r4, #652]	@ 0x28c
438deac4:	4aed      	ldr	r2, [pc, #948]	@ (0x438dee7c)  ; =0x69eea8 (signed 6942376)
438deac6:	f8a4 328a 	strh.w	r3, [r4, #650]	@ 0x28a
438deaca:	f8a4 328e 	strh.w	r3, [r4, #654]	@ 0x28e
438deace:	447a      	add	r2, pc  ; -> VA 0x43f7d97a [0x00000000, 0x00000000]
438dead0:	f504 73bf 	add.w	r3, r4, #382	@ 0x17e
438dead4:	f8a4 029a 	strh.w	r0, [r4, #666]	@ 0x29a
438dead8:	f8bd 00fe 	ldrh.w	r0, [sp, #254]	@ 0xfe
438deadc:	f8a4 0288 	strh.w	r0, [r4, #648]	@ 0x288
438deae0:	f8a4 0290 	strh.w	r0, [r4, #656]	@ 0x290
438deae4:	f7fe fafe 	bl	0x438dd0e4
438deae8:	f8bd 00fc 	ldrh.w	r0, [sp, #252]	@ 0xfc
438deaec:	4629      	mov	r1, r5
438deaee:	463a      	mov	r2, r7
438deaf0:	4653      	mov	r3, sl
438deaf2:	f7fe faf7 	bl	0x438dd0e4
438deaf6:	f504 73cb 	add.w	r3, r4, #406	@ 0x196
438deafa:	f8bd 00fe 	ldrh.w	r0, [sp, #254]	@ 0xfe
438deafe:	4629      	mov	r1, r5
438deb00:	4642      	mov	r2, r8
438deb02:	f7fe faef 	bl	0x438dd0e4
438deb06:	f895 354f 	ldrb.w	r3, [r5, #1359]	@ 0x54f
438deb0a:	2b01      	cmp	r3, #1
438deb0c:	f000 80a9 	beq.w	0x438dec62
438deb10:	f895 354e 	ldrb.w	r3, [r5, #1358]	@ 0x54e
438deb14:	2b00      	cmp	r3, #0
438deb16:	f000 80a4 	beq.w	0x438dec62
438deb1a:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438deb1e:	2b01      	cmp	r3, #1
438deb20:	d001      	beq.n	0x438deb26
438deb22:	2b03      	cmp	r3, #3
438deb24:	d10c      	bne.n	0x438deb40
438deb26:	8828      	ldrh	r0, [r5, #0]
438deb28:	f766 f948 	bl	0x43844dbc
438deb2c:	2800      	cmp	r0, #0
438deb2e:	d04a      	beq.n	0x438debc6
438deb30:	f504 70bf 	add.w	r0, r4, #382	@ 0x17e
438deb34:	f504 71cb 	add.w	r1, r4, #406	@ 0x196
438deb38:	2208      	movs	r2, #8
438deb3a:	f0e6 ebf2 	blx	0x439c5320
438deb3e:	e041      	b.n	0x438debc4
438deb40:	2b02      	cmp	r3, #2
438deb42:	d001      	beq.n	0x438deb48
438deb44:	2b04      	cmp	r3, #4
438deb46:	d12f      	bne.n	0x438deba8
438deb48:	2208      	movs	r2, #8
438deb4a:	f504 70bf 	add.w	r0, r4, #382	@ 0x17e
438deb4e:	f504 71cb 	add.w	r1, r4, #406	@ 0x196
438deb52:	f0e6 ebe6 	blx	0x439c5320
438deb56:	f8b4 7196 	ldrh.w	r7, [r4, #406]	@ 0x196
438deb5a:	f8b4 212a 	ldrh.w	r2, [r4, #298]	@ 0x12a
438deb5e:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438deb62:	42ba      	cmp	r2, r7
438deb64:	d110      	bne.n	0x438deb88
438deb66:	1afb      	subs	r3, r7, r3
438deb68:	f8b4 212e 	ldrh.w	r2, [r4, #302]	@ 0x12e
438deb6c:	b29b      	uxth	r3, r3
438deb6e:	429a      	cmp	r2, r3
438deb70:	d00a      	beq.n	0x438deb88
438deb72:	f611 f90b 	bl	0x436efd8c
438deb76:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438deb7a:	18c3      	adds	r3, r0, r3
438deb7c:	429f      	cmp	r7, r3
438deb7e:	db01      	blt.n	0x438deb84
438deb80:	3701      	adds	r7, #1
438deb82:	e000      	b.n	0x438deb86
438deb84:	3f01      	subs	r7, #1
438deb86:	b2bf      	uxth	r7, r7
438deb88:	2001      	movs	r0, #1
438deb8a:	f884 0128 	strb.w	r0, [r4, #296]	@ 0x128
438deb8e:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438deb92:	f8a4 712a 	strh.w	r7, [r4, #298]	@ 0x12a
438deb96:	f8a4 712c 	strh.w	r7, [r4, #300]	@ 0x12c
438deb9a:	1aff      	subs	r7, r7, r3
438deb9c:	2300      	movs	r3, #0
438deb9e:	f8a4 712e 	strh.w	r7, [r4, #302]	@ 0x12e
438deba2:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438deba6:	e00e      	b.n	0x438debc6
438deba8:	3b05      	subs	r3, #5
438debaa:	b2db      	uxtb	r3, r3
438debac:	2b01      	cmp	r3, #1
438debae:	d809      	bhi.n	0x438debc4
438debb0:	f8b4 012c 	ldrh.w	r0, [r4, #300]	@ 0x12c
438debb4:	f884 9127 	strb.w	r9, [r4, #295]	@ 0x127
438debb8:	f8a4 012a 	strh.w	r0, [r4, #298]	@ 0x12a
438debbc:	2001      	movs	r0, #1
438debbe:	f884 0128 	strb.w	r0, [r4, #296]	@ 0x128
438debc2:	e000      	b.n	0x438debc6
438debc4:	2000      	movs	r0, #0
438debc6:	f894 3125 	ldrb.w	r3, [r4, #293]	@ 0x125
438debca:	f884 3126 	strb.w	r3, [r4, #294]	@ 0x126
438debce:	f894 3124 	ldrb.w	r3, [r4, #292]	@ 0x124
438debd2:	f884 3125 	strb.w	r3, [r4, #293]	@ 0x125
438debd6:	b170      	cbz	r0, 0x438debf6
438debd8:	2b06      	cmp	r3, #6
438debda:	d809      	bhi.n	0x438debf0
438debdc:	2201      	movs	r2, #1
438debde:	b25b      	sxtb	r3, r3
438debe0:	fa12 f303 	lsls.w	r3, r2, r3
438debe4:	f013 0f64 	tst.w	r3, #100	@ 0x64
438debe8:	d002      	beq.n	0x438debf0
438debea:	f884 2124 	strb.w	r2, [r4, #292]	@ 0x124
438debee:	e002      	b.n	0x438debf6
438debf0:	2303      	movs	r3, #3
438debf2:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438debf6:	4b9a      	ldr	r3, [pc, #616]	@ (0x438dee60)  ; =0x6b94 (signed 27540)
438debf8:	58f3      	ldr	r3, [r6, r3]
438debfa:	781b      	ldrb	r3, [r3, #0]
438debfc:	b183      	cbz	r3, 0x438dec20
438debfe:	f8b4 317e 	ldrh.w	r3, [r4, #382]	@ 0x17e
438dec02:	2201      	movs	r2, #1
438dec04:	f884 2128 	strb.w	r2, [r4, #296]	@ 0x128
438dec08:	f8b5 256c 	ldrh.w	r2, [r5, #1388]	@ 0x56c
438dec0c:	f8a4 312a 	strh.w	r3, [r4, #298]	@ 0x12a
438dec10:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438dec14:	1a9b      	subs	r3, r3, r2
438dec16:	f8a4 312e 	strh.w	r3, [r4, #302]	@ 0x12e
438dec1a:	2300      	movs	r3, #0
438dec1c:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438dec20:	f504 7795 	add.w	r7, r4, #298	@ 0x12a
438dec24:	2032      	movs	r0, #50	@ 0x32
438dec26:	4639      	mov	r1, r7
438dec28:	f75c fc62 	bl	0x4383b4f0
438dec2c:	b1c8      	cbz	r0, 0x438dec62
438dec2e:	f611 f8ad 	bl	0x436efd8c
438dec32:	f8b5 356c 	ldrh.w	r3, [r5, #1388]	@ 0x56c
438dec36:	463a      	mov	r2, r7
438dec38:	f8b5 150c 	ldrh.w	r1, [r5, #1292]	@ 0x50c
438dec3c:	18c0      	adds	r0, r0, r3
438dec3e:	b280      	uxth	r0, r0
438dec40:	f20d f8f7 	bl	0x43aebe32
438dec44:	f8b4 312a 	ldrh.w	r3, [r4, #298]	@ 0x12a
438dec48:	2201      	movs	r2, #1
438dec4a:	f884 2128 	strb.w	r2, [r4, #296]	@ 0x128
438dec4e:	f8b5 256c 	ldrh.w	r2, [r5, #1388]	@ 0x56c
438dec52:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438dec56:	1a9b      	subs	r3, r3, r2
438dec58:	f8a4 312e 	strh.w	r3, [r4, #302]	@ 0x12e
438dec5c:	2300      	movs	r3, #0
438dec5e:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438dec62:	4621      	mov	r1, r4
438dec64:	4652      	mov	r2, sl
438dec66:	2301      	movs	r3, #1
438dec68:	4628      	mov	r0, r5
438dec6a:	f7fe f907 	bl	0x438dce7c
438dec6e:	4a84      	ldr	r2, [pc, #528]	@ (0x438dee80)  ; =0x6e7c (signed 28284)
438dec70:	2300      	movs	r3, #0
438dec72:	f8ad 30f6 	strh.w	r3, [sp, #246]	@ 0xf6
438dec76:	933c      	str	r3, [sp, #240]	@ 0xf0
438dec78:	f8ad 30f4 	strh.w	r3, [sp, #244]	@ 0xf4
438dec7c:	58b7      	ldr	r7, [r6, r2]
438dec7e:	f8b4 113a 	ldrh.w	r1, [r4, #314]	@ 0x13a
438dec82:	f8d5 32f4 	ldr.w	r3, [r5, #756]	@ 0x2f4
438dec86:	89ba      	ldrh	r2, [r7, #12]
438dec88:	b1f2      	cbz	r2, 0x438decc8
438dec8a:	89fa      	ldrh	r2, [r7, #14]
438dec8c:	b1e2      	cbz	r2, 0x438decc8
438dec8e:	f895 2088 	ldrb.w	r2, [r5, #136]	@ 0x88
438dec92:	2a01      	cmp	r2, #1
438dec94:	d118      	bne.n	0x438decc8
438dec96:	984a      	ldr	r0, [sp, #296]	@ 0x128
438dec98:	7882      	ldrb	r2, [r0, #2]
438dec9a:	2a01      	cmp	r2, #1
438dec9c:	d114      	bne.n	0x438decc8
438dec9e:	aa3d      	add	r2, sp, #244	@ 0xf4
438deca0:	4628      	mov	r0, r5
438deca2:	e88d 001c 	stmia.w	sp, {r2, r3, r4}
438deca6:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438decaa:	ab3c      	add	r3, sp, #240	@ 0xf0
438decac:	f76b f9dc 	bl	0x4384a068
438decb0:	f8bd 20f6 	ldrh.w	r2, [sp, #246]	@ 0xf6
438decb4:	89bb      	ldrh	r3, [r7, #12]
438decb6:	429a      	cmp	r2, r3
438decb8:	d106      	bne.n	0x438decc8
438decba:	89fb      	ldrh	r3, [r7, #14]
438decbc:	9a3c      	ldr	r2, [sp, #240]	@ 0xf0
438decbe:	429a      	cmp	r2, r3
438decc0:	bf04      	itt	eq
438decc2:	883f      	ldrheq	r7, [r7, #0]
438decc4:	f8a4 713a 	strheq.w	r7, [r4, #314]	@ 0x13a
438decc8:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438deccc:	2b02      	cmp	r3, #2
438decce:	d11f      	bne.n	0x438ded10
438decd0:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438decd4:	2b01      	cmp	r3, #1
438decd6:	d01b      	beq.n	0x438ded10
438decd8:	4628      	mov	r0, r5
438decda:	f751 fcfd 	bl	0x438306d8
438decde:	f895 2620 	ldrb.w	r2, [r5, #1568]	@ 0x620
438dece2:	f8bd 30fc 	ldrh.w	r3, [sp, #252]	@ 0xfc
438dece6:	2a01      	cmp	r2, #1
438dece8:	d108      	bne.n	0x438decfc
438decea:	7a2a      	ldrb	r2, [r5, #8]
438decec:	2a04      	cmp	r2, #4
438decee:	d016      	beq.n	0x438ded1e
438decf0:	7ca2      	ldrb	r2, [r4, #18]
438decf2:	b91a      	cbnz	r2, 0x438decfc
438decf4:	7d22      	ldrb	r2, [r4, #20]
438decf6:	b10a      	cbz	r2, 0x438decfc
438decf8:	7da2      	ldrb	r2, [r4, #22]
438decfa:	b982      	cbnz	r2, 0x438ded1e
438decfc:	1a18      	subs	r0, r3, r0
438decfe:	4a61      	ldr	r2, [pc, #388]	@ (0x438dee84)  ; =0x69eed0 (signed 6942416)
438ded00:	4629      	mov	r1, r5
438ded02:	f504 73bb 	add.w	r3, r4, #374	@ 0x176
438ded06:	b280      	uxth	r0, r0
438ded08:	447a      	add	r2, pc  ; -> VA 0x43f7dbdc [0x00000000, 0x00000000]
438ded0a:	f7fe f9eb 	bl	0x438dd0e4
438ded0e:	e006      	b.n	0x438ded1e
438ded10:	f504 70bb 	add.w	r0, r4, #374	@ 0x176
438ded14:	f504 719b 	add.w	r1, r4, #310	@ 0x136
438ded18:	2208      	movs	r2, #8
438ded1a:	f0e6 eb02 	blx	0x439c5320
438ded1e:	2300      	movs	r3, #0
438ded20:	4621      	mov	r1, r4
438ded22:	f504 72bb 	add.w	r2, r4, #374	@ 0x176
438ded26:	4628      	mov	r0, r5
438ded28:	f7fe f8a8 	bl	0x438dce7c
438ded2c:	f895 154f 	ldrb.w	r1, [r5, #1359]	@ 0x54f
438ded30:	f8b4 3176 	ldrh.w	r3, [r4, #374]	@ 0x176
438ded34:	2901      	cmp	r1, #1
438ded36:	f8b4 217e 	ldrh.w	r2, [r4, #382]	@ 0x17e
438ded3a:	d108      	bne.n	0x438ded4e
438ded3c:	f8b5 150c 	ldrh.w	r1, [r5, #1292]	@ 0x50c
438ded40:	429a      	cmp	r2, r3
438ded42:	f8ad 10d0 	strh.w	r1, [sp, #208]	@ 0xd0
438ded46:	d808      	bhi.n	0x438ded5a
438ded48:	f8ad 20b0 	strh.w	r2, [sp, #176]	@ 0xb0
438ded4c:	e007      	b.n	0x438ded5e
438ded4e:	f8bd 20e8 	ldrh.w	r2, [sp, #232]	@ 0xe8
438ded52:	f8bd 30c8 	ldrh.w	r3, [sp, #200]	@ 0xc8
438ded56:	f8ad 20d0 	strh.w	r2, [sp, #208]	@ 0xd0
438ded5a:	f8ad 30b0 	strh.w	r3, [sp, #176]	@ 0xb0
438ded5e:	f8bd 00ea 	ldrh.w	r0, [sp, #234]	@ 0xea
438ded62:	f8bd 10ec 	ldrh.w	r1, [sp, #236]	@ 0xec
438ded66:	f8bd 30ca 	ldrh.w	r3, [sp, #202]	@ 0xca
438ded6a:	f8ad 00d2 	strh.w	r0, [sp, #210]	@ 0xd2
438ded6e:	f8ad 10d4 	strh.w	r1, [sp, #212]	@ 0xd4
438ded72:	f8bd 20ee 	ldrh.w	r2, [sp, #238]	@ 0xee
438ded76:	f8bd 00cc 	ldrh.w	r0, [sp, #204]	@ 0xcc
438ded7a:	f8bd 10ce 	ldrh.w	r1, [sp, #206]	@ 0xce
438ded7e:	f8ad 30b2 	strh.w	r3, [sp, #178]	@ 0xb2
438ded82:	f894 3127 	ldrb.w	r3, [r4, #295]	@ 0x127
438ded86:	f8ad 20d6 	strh.w	r2, [sp, #214]	@ 0xd6
438ded8a:	f8ad 00b4 	strh.w	r0, [sp, #180]	@ 0xb4
438ded8e:	f8ad 10b6 	strh.w	r1, [sp, #182]	@ 0xb6
438ded92:	b97b      	cbnz	r3, 0x438dedb4
438ded94:	f8bd 10b0 	ldrh.w	r1, [sp, #176]	@ 0xb0
438ded98:	4620      	mov	r0, r4
438ded9a:	f8b5 250c 	ldrh.w	r2, [r5, #1292]	@ 0x50c
438ded9e:	f242 fe18 	bl	0x43b219d2
438deda2:	f8bd 30d0 	ldrh.w	r3, [sp, #208]	@ 0xd0
438deda6:	f8ad 00b0 	strh.w	r0, [sp, #176]	@ 0xb0
438dedaa:	4298      	cmp	r0, r3
438dedac:	bf28      	it	cs
438dedae:	4618      	movcs	r0, r3
438dedb0:	f8ad 00d0 	strh.w	r0, [sp, #208]	@ 0xd0
438dedb4:	4b34      	ldr	r3, [pc, #208]	@ (0x438dee88)  ; =0x5f74 (signed 24436)
438dedb6:	58f3      	ldr	r3, [r6, r3]
438dedb8:	f893 307c 	ldrb.w	r3, [r3, #124]	@ 0x7c
438dedbc:	2b01      	cmp	r3, #1
438dedbe:	d112      	bne.n	0x438dede6
438dedc0:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438dedc4:	2b02      	cmp	r3, #2
438dedc6:	d001      	beq.n	0x438dedcc
438dedc8:	2b17      	cmp	r3, #23
438dedca:	d10c      	bne.n	0x438dede6
438dedcc:	7ca3      	ldrb	r3, [r4, #18]
438dedce:	b953      	cbnz	r3, 0x438dede6
438dedd0:	892a      	ldrh	r2, [r5, #8]
438dedd2:	f240 4304 	movw	r3, #1028	@ 0x404
438dedd6:	429a      	cmp	r2, r3
438dedd8:	d105      	bne.n	0x438dede6
438dedda:	f8b4 3186 	ldrh.w	r3, [r4, #390]	@ 0x186
438dedde:	f8ad 30b0 	strh.w	r3, [sp, #176]	@ 0xb0
438dede2:	f8ad 30d0 	strh.w	r3, [sp, #208]	@ 0xd0
438dede6:	f8d5 3248 	ldr.w	r3, [r5, #584]	@ 0x248
438dedea:	f8b5 219a 	ldrh.w	r2, [r5, #410]	@ 0x19a
438dedee:	2b01      	cmp	r3, #1
438dedf0:	f8ad 20d6 	strh.w	r2, [sp, #214]	@ 0xd6
438dedf4:	d106      	bne.n	0x438dee04
438dedf6:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438dedfa:	f241 72a5 	movw	r2, #6053	@ 0x17a5
438dedfe:	f241 73e8 	movw	r3, #6120	@ 0x17e8
438dee02:	e007      	b.n	0x438dee14
438dee04:	2b02      	cmp	r3, #2
438dee06:	d109      	bne.n	0x438dee1c
438dee08:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438dee0c:	f241 62a5 	movw	r2, #5797	@ 0x16a5
438dee10:	f241 63e8 	movw	r3, #5864	@ 0x16e8
438dee14:	2901      	cmp	r1, #1
438dee16:	bf08      	it	eq
438dee18:	4613      	moveq	r3, r2
438dee1a:	e039      	b.n	0x438dee90
438dee1c:	f895 319c 	ldrb.w	r3, [r5, #412]	@ 0x19c
438dee20:	b3a3      	cbz	r3, 0x438dee8c
438dee22:	4628      	mov	r0, r5
438dee24:	f22a fafc 	bl	0x43b09420
438dee28:	b128      	cbz	r0, 0x438dee36
438dee2a:	f895 2241 	ldrb.w	r2, [r5, #577]	@ 0x241
438dee2e:	3a00      	subs	r2, #0
438dee30:	bf18      	it	ne
438dee32:	2201      	movne	r2, #1
438dee34:	e000      	b.n	0x438dee38
438dee36:	4602      	mov	r2, r0
438dee38:	f895 019c 	ldrb.w	r0, [r5, #412]	@ 0x19c
438dee3c:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438dee40:	f242 fe53 	bl	0x43b21aea
438dee44:	f8ad 00d4 	strh.w	r0, [sp, #212]	@ 0xd4
438dee48:	e024      	b.n	0x438dee94
438dee4a:	bf00      	nop
438dee4c:	f860 0069 	str??.w	r0, [r0, r9, lsl #2]
438dee50:	f788 0069 			@ <UNDEFINED> instruction: 0xf7880069
438dee54:	f630 0069 			@ <UNDEFINED> instruction: 0xf6300069
438dee58:	f6ec 0069 			@ <UNDEFINED> instruction: 0xf6ec0069
438dee5c:	619c      	str	r4, [r3, #24]
438dee5e:	0000      	movs	r0, r0
438dee60:	6b94      	ldr	r4, [r2, #56]	@ 0x38
438dee62:	0000      	movs	r0, r0
438dee64:	19b8      	adds	r0, r7, r6
438dee66:	0000      	movs	r0, r0
438dee68:	16b8      	asrs	r0, r7, #26
438dee6a:	0000      	movs	r0, r0
438dee6c:	ef42 0069 	vhadd.s8	q8, q1, <illegal reg q12.5>
438dee70:	ef36 0069 	vhadd.s<illegal width 64>	q0, q3, <illegal reg q12.5>
438dee74:	f186 0069 			@ <UNDEFINED> instruction: 0xf1860069
438dee78:	efbc 0069 	vext.8	q0, q6, <illegal reg q12.5>, #0
438dee7c:	eea8 0069 	cdp	0, 10, cr0, cr8, cr9, {3}
438dee80:	6e7c      	ldr	r4, [r7, #100]	@ 0x64
438dee82:	0000      	movs	r0, r0
438dee84:	eed0 0069 	cdp	0, 13, cr0, cr0, cr9, {3}
438dee88:	5f74      	ldrsh	r4, [r6, r5]
438dee8a:	0000      	movs	r0, r0
438dee8c:	f241 43e8 	movw	r3, #5352	@ 0x14e8
438dee90:	f8ad 30d4 	strh.w	r3, [sp, #212]	@ 0xd4
438dee94:	f8bd 00d0 	ldrh.w	r0, [sp, #208]	@ 0xd0
438dee98:	f8bd 10b0 	ldrh.w	r1, [sp, #176]	@ 0xb0
438dee9c:	f8bd 20d2 	ldrh.w	r2, [sp, #210]	@ 0xd2
438deea0:	f8bd 30b2 	ldrh.w	r3, [sp, #178]	@ 0xb2
438deea4:	85a0      	strh	r0, [r4, #44]	@ 0x2c
438deea6:	85e1      	strh	r1, [r4, #46]	@ 0x2e
438deea8:	f8bd 00d4 	ldrh.w	r0, [sp, #212]	@ 0xd4
438deeac:	f8bd 10b4 	ldrh.w	r1, [sp, #180]	@ 0xb4
438deeb0:	8622      	strh	r2, [r4, #48]	@ 0x30
438deeb2:	8663      	strh	r3, [r4, #50]	@ 0x32
438deeb4:	f8bd 20d6 	ldrh.w	r2, [sp, #214]	@ 0xd6
438deeb8:	f8bd 30b6 	ldrh.w	r3, [sp, #182]	@ 0xb6
438deebc:	86a0      	strh	r0, [r4, #52]	@ 0x34
438deebe:	86e1      	strh	r1, [r4, #54]	@ 0x36
438deec0:	8722      	strh	r2, [r4, #56]	@ 0x38
438deec2:	f8bd 10ee 	ldrh.w	r1, [sp, #238]	@ 0xee
438deec6:	8763      	strh	r3, [r4, #58]	@ 0x3a
438deec8:	f8bd 00e8 	ldrh.w	r0, [sp, #232]	@ 0xe8
438deecc:	f8bd 30ce 	ldrh.w	r3, [sp, #206]	@ 0xce
438deed0:	f8bd 90ea 	ldrh.w	r9, [sp, #234]	@ 0xea
438deed4:	f8bd a0ec 	ldrh.w	sl, [sp, #236]	@ 0xec
438deed8:	f8bd 20c8 	ldrh.w	r2, [sp, #200]	@ 0xc8
438deedc:	f8bd 80ca 	ldrh.w	r8, [sp, #202]	@ 0xca
438deee0:	f8bd b0cc 	ldrh.w	fp, [sp, #204]	@ 0xcc
438deee4:	9307      	str	r3, [sp, #28]
438deee6:	f8ad 00d8 	strh.w	r0, [sp, #216]	@ 0xd8
438deeea:	f8ad 90da 	strh.w	r9, [sp, #218]	@ 0xda
438deeee:	f8ad a0dc 	strh.w	sl, [sp, #220]	@ 0xdc
438deef2:	9106      	str	r1, [sp, #24]
438deef4:	f8ad 10de 	strh.w	r1, [sp, #222]	@ 0xde
438deef8:	f8ad 20b8 	strh.w	r2, [sp, #184]	@ 0xb8
438deefc:	f8ad 80ba 	strh.w	r8, [sp, #186]	@ 0xba
438def00:	f8ad b0bc 	strh.w	fp, [sp, #188]	@ 0xbc
438def04:	f8ad 30be 	strh.w	r3, [sp, #190]	@ 0xbe
438def08:	f894 3127 	ldrb.w	r3, [r4, #295]	@ 0x127
438def0c:	2b00      	cmp	r3, #0
438def0e:	d141      	bne.n	0x438def94
438def10:	f9b4 30e6 	ldrsh.w	r3, [r4, #230]	@ 0xe6
438def14:	f8b4 7286 	ldrh.w	r7, [r4, #646]	@ 0x286
438def18:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438def1c:	b10b      	cbz	r3, 0x438def22
438def1e:	f8b4 1108 	ldrh.w	r1, [r4, #264]	@ 0x108
438def22:	f895 3620 	ldrb.w	r3, [r5, #1568]	@ 0x620
438def26:	2b01      	cmp	r3, #1
438def28:	d113      	bne.n	0x438def52
438def2a:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438def2e:	2b02      	cmp	r3, #2
438def30:	d10f      	bne.n	0x438def52
438def32:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438def36:	2b01      	cmp	r3, #1
438def38:	d00b      	beq.n	0x438def52
438def3a:	7ca3      	ldrb	r3, [r4, #18]
438def3c:	b94b      	cbnz	r3, 0x438def52
438def3e:	7d23      	ldrb	r3, [r4, #20]
438def40:	b13b      	cbz	r3, 0x438def52
438def42:	7da3      	ldrb	r3, [r4, #22]
438def44:	b12b      	cbz	r3, 0x438def52
438def46:	4620      	mov	r0, r4
438def48:	f8b5 250c 	ldrh.w	r2, [r5, #1292]	@ 0x50c
438def4c:	f242 fd41 	bl	0x43b219d2
438def50:	4601      	mov	r1, r0
438def52:	7a2b      	ldrb	r3, [r5, #8]
438def54:	2b05      	cmp	r3, #5
438def56:	d10c      	bne.n	0x438def72
438def58:	7aab      	ldrb	r3, [r5, #10]
438def5a:	2b01      	cmp	r3, #1
438def5c:	d10a      	bne.n	0x438def74
438def5e:	1bca      	subs	r2, r1, r7
438def60:	2040      	movs	r0, #64	@ 0x40
438def62:	f06f 013f 	mvn.w	r1, #63	@ 0x3f
438def66:	b212      	sxth	r2, r2
438def68:	f20c f8b4 	bl	0x43aeb0d4
438def6c:	183f      	adds	r7, r7, r0
438def6e:	b2bf      	uxth	r7, r7
438def70:	e000      	b.n	0x438def74
438def72:	460f      	mov	r7, r1
438def74:	f894 3128 	ldrb.w	r3, [r4, #296]	@ 0x128
438def78:	f8a4 7286 	strh.w	r7, [r4, #646]	@ 0x286
438def7c:	2b01      	cmp	r3, #1
438def7e:	f8ad 70b8 	strh.w	r7, [sp, #184]	@ 0xb8
438def82:	f8ad 70d8 	strh.w	r7, [sp, #216]	@ 0xd8
438def86:	d105      	bne.n	0x438def94
438def88:	f8b4 312c 	ldrh.w	r3, [r4, #300]	@ 0x12c
438def8c:	f8ad 30b8 	strh.w	r3, [sp, #184]	@ 0xb8
438def90:	f8ad 30d8 	strh.w	r3, [sp, #216]	@ 0xd8
438def94:	f8bd 10d8 	ldrh.w	r1, [sp, #216]	@ 0xd8
438def98:	f8bd 20b8 	ldrh.w	r2, [sp, #184]	@ 0xb8
438def9c:	9b06      	ldr	r3, [sp, #24]
438def9e:	9807      	ldr	r0, [sp, #28]
438defa0:	87a1      	strh	r1, [r4, #60]	@ 0x3c
438defa2:	4629      	mov	r1, r5
438defa4:	87e2      	strh	r2, [r4, #62]	@ 0x3e
438defa6:	f8a4 3048 	strh.w	r3, [r4, #72]	@ 0x48
438defaa:	ab2c      	add	r3, sp, #176	@ 0xb0
438defac:	f8a4 004a 	strh.w	r0, [r4, #74]	@ 0x4a
438defb0:	2001      	movs	r0, #1
438defb2:	f8a4 9040 	strh.w	r9, [r4, #64]	@ 0x40
438defb6:	f8a4 8042 	strh.w	r8, [r4, #66]	@ 0x42
438defba:	f8a4 a044 	strh.w	sl, [r4, #68]	@ 0x44
438defbe:	f8a4 b046 	strh.w	fp, [r4, #70]	@ 0x46
438defc2:	9300      	str	r3, [sp, #0]
438defc4:	4b73      	ldr	r3, [pc, #460]	@ (0x438df194)  ; =0x69ecdc (signed 6941916)
438defc6:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438defc8:	447b      	add	r3, pc  ; -> VA 0x43f7dca8 [0x00000000, 0x00000000]
438defca:	9301      	str	r3, [sp, #4]
438defcc:	ab34      	add	r3, sp, #208	@ 0xd0
438defce:	f242 febb 	bl	0x43b21d48
438defd2:	4b71      	ldr	r3, [pc, #452]	@ (0x438df198)  ; =0x414 (signed 1044)
438defd4:	58f3      	ldr	r3, [r6, r3]
438defd6:	f893 307b 	ldrb.w	r3, [r3, #123]	@ 0x7b
438defda:	b95b      	cbnz	r3, 0x438deff4
438defdc:	ab2e      	add	r3, sp, #184	@ 0xb8
438defde:	9300      	str	r3, [sp, #0]
438defe0:	4b6e      	ldr	r3, [pc, #440]	@ (0x438df19c)  ; =0x69eb24 (signed 6941476)
438defe2:	2002      	movs	r0, #2
438defe4:	4629      	mov	r1, r5
438defe6:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438defe8:	447b      	add	r3, pc  ; -> VA 0x43f7db10 [0x00000000, 0x00000000]
438defea:	9301      	str	r3, [sp, #4]
438defec:	ab36      	add	r3, sp, #216	@ 0xd8
438defee:	f242 feca 	bl	0x43b21d86
438deff2:	e00d      	b.n	0x438df010
438deff4:	ab30      	add	r3, sp, #192	@ 0xc0
438deff6:	9300      	str	r3, [sp, #0]
438deff8:	4b69      	ldr	r3, [pc, #420]	@ (0x438df1a0)  ; =0x69eb0c (signed 6941452)
438deffa:	2003      	movs	r0, #3
438deffc:	4629      	mov	r1, r5
438deffe:	9a09      	ldr	r2, [sp, #36]	@ 0x24
438df000:	447b      	add	r3, pc  ; -> VA 0x43f7db10 [0x00000000, 0x00000000]
438df002:	9301      	str	r3, [sp, #4]
438df004:	f894 329e 	ldrb.w	r3, [r4, #670]	@ 0x29e
438df008:	9302      	str	r3, [sp, #8]
438df00a:	ab38      	add	r3, sp, #224	@ 0xe0
438df00c:	f000 ff78 	bl	0x438dff00
438df010:	990b      	ldr	r1, [sp, #44]	@ 0x2c
438df012:	f504 73c3 	add.w	r3, r4, #390	@ 0x186
438df016:	f8df 818c 	ldr.w	r8, [pc, #396]	@ 0x438df1a4
438df01a:	4f63      	ldr	r7, [pc, #396]	@ (0x438df1a8)  ; =0x69eae6 (signed 6941414)
438df01c:	44f8      	add	r8, pc
438df01e:	f8b1 012e 	ldrh.w	r0, [r1, #302]	@ 0x12e
438df022:	4642      	mov	r2, r8
438df024:	4629      	mov	r1, r5
438df026:	447f      	add	r7, pc  ; -> VA 0x43f7db10 [0x00000000, 0x00000000]
438df028:	f7fe f85c 	bl	0x438dd0e4
438df02c:	f504 73c7 	add.w	r3, r4, #398	@ 0x18e
438df030:	f8bd 00fa 	ldrh.w	r0, [sp, #250]	@ 0xfa
438df034:	4629      	mov	r1, r5
438df036:	463a      	mov	r2, r7
438df038:	f7fe f854 	bl	0x438dd0e4
438df03c:	8828      	ldrh	r0, [r5, #0]
438df03e:	f765 febd 	bl	0x43844dbc
438df042:	4b5a      	ldr	r3, [pc, #360]	@ (0x438df1ac)  ; =0x6c30f7 (signed 7090423)
438df044:	447b      	add	r3, pc  ; -> VA 0x43fa213f [0x00000000, 0x00000000]
438df046:	7018      	strb	r0, [r3, #0]
438df048:	4b59      	ldr	r3, [pc, #356]	@ (0x438df1b0)  ; =0x2550 (signed 9552)
438df04a:	58f3      	ldr	r3, [r6, r3]
438df04c:	781b      	ldrb	r3, [r3, #0]
438df04e:	2b00      	cmp	r3, #0
438df050:	f000 809c 	beq.w	0x438df18c
438df054:	09da      	lsrs	r2, r3, #7
438df056:	f000 8099 	beq.w	0x438df18c
438df05a:	115a      	asrs	r2, r3, #5
438df05c:	f002 0203 	and.w	r2, r2, #3
438df060:	2a02      	cmp	r2, #2
438df062:	d00a      	beq.n	0x438df07a
438df064:	2a03      	cmp	r2, #3
438df066:	d004      	beq.n	0x438df072
438df068:	2a01      	cmp	r2, #1
438df06a:	d005      	beq.n	0x438df078
438df06c:	4f51      	ldr	r7, [pc, #324]	@ (0x438df1b4)  ; =0x69e908 (signed 6940936)
438df06e:	447f      	add	r7, pc  ; -> VA 0x43f7d97a [0x00000000, 0x00000000]
438df070:	e003      	b.n	0x438df07a
438df072:	4f51      	ldr	r7, [pc, #324]	@ (0x438df1b8)  ; =0x69eb64 (signed 6941540)
438df074:	447f      	add	r7, pc  ; -> VA 0x43f7dbdc [0x00000000, 0x00000000]
438df076:	e000      	b.n	0x438df07a
438df078:	4647      	mov	r7, r8
438df07a:	4a50      	ldr	r2, [pc, #320]	@ (0x438df1bc)  ; =0x2eb950 (signed 3062096)
438df07c:	10d9      	asrs	r1, r3, #3
438df07e:	f001 0103 	and.w	r1, r1, #3
438df082:	2400      	movs	r4, #0
438df084:	447a      	add	r2, pc  ; -> VA 0x43bca9d8 [0x00000000, 0x00000001]
438df086:	484e      	ldr	r0, [pc, #312]	@ (0x438df1c0)  ; =0x31bc (signed 12732)
438df088:	f003 0307 	and.w	r3, r3, #7
438df08c:	f852 5021 	ldr.w	r5, [r2, r1, lsl #2]
438df090:	4a4c      	ldr	r2, [pc, #304]	@ (0x438df1c4)  ; =0x688 (signed 1672)
438df092:	009b      	lsls	r3, r3, #2
438df094:	494c      	ldr	r1, [pc, #304]	@ (0x438df1c8)  ; =0x2c00 (signed 11264)
438df096:	58b2      	ldr	r2, [r6, r2]
438df098:	8014      	strh	r4, [r2, #0]
438df09a:	5871      	ldr	r1, [r6, r1]
438df09c:	800c      	strh	r4, [r1, #0]
438df09e:	5830      	ldr	r0, [r6, r0]
438df0a0:	8004      	strh	r4, [r0, #0]
438df0a2:	4c4a      	ldr	r4, [pc, #296]	@ (0x438df1cc)  ; =0x8cc (signed 2252)
438df0a4:	5934      	ldr	r4, [r6, r4]
438df0a6:	2600      	movs	r6, #0
438df0a8:	2b13      	cmp	r3, #19
438df0aa:	8026      	strh	r6, [r4, #0]
438df0ac:	dc6e      	bgt.n	0x438df18c
438df0ae:	f04f 0814 	mov.w	r8, #20
438df0b2:	fb08 3805 	mla	r8, r8, r5, r3
438df0b6:	eb07 0548 	add.w	r5, r7, r8, lsl #1
438df0ba:	886d      	ldrh	r5, [r5, #2]
438df0bc:	8025      	strh	r5, [r4, #0]
438df0be:	d065      	beq.n	0x438df18c
438df0c0:	eb07 0448 	add.w	r4, r7, r8, lsl #1
438df0c4:	2b12      	cmp	r3, #18
438df0c6:	88a4      	ldrh	r4, [r4, #4]
438df0c8:	8004      	strh	r4, [r0, #0]
438df0ca:	d05f      	beq.n	0x438df18c
438df0cc:	eb07 0048 	add.w	r0, r7, r8, lsl #1
438df0d0:	2b11      	cmp	r3, #17
438df0d2:	88c0      	ldrh	r0, [r0, #6]
438df0d4:	8008      	strh	r0, [r1, #0]
438df0d6:	d059      	beq.n	0x438df18c
438df0d8:	eb07 0748 	add.w	r7, r7, r8, lsl #1
438df0dc:	893f      	ldrh	r7, [r7, #8]
438df0de:	8017      	strh	r7, [r2, #0]
438df0e0:	e054      	b.n	0x438df18c
438df0e2:	f8bd 00c0 	ldrh.w	r0, [sp, #192]	@ 0xc0
438df0e6:	f10d 02f6 	add.w	r2, sp, #246	@ 0xf6
438df0ea:	f8bd 10e0 	ldrh.w	r1, [sp, #224]	@ 0xe0
438df0ee:	f20c fea0 	bl	0x43aebe32
438df0f2:	f8bd 30f6 	ldrh.w	r3, [sp, #246]	@ 0xf6
438df0f6:	f8ad 30e0 	strh.w	r3, [sp, #224]	@ 0xe0
438df0fa:	f8ad 30c0 	strh.w	r3, [sp, #192]	@ 0xc0
438df0fe:	f7fe bea8 	b.w	0x438dde52
438df102:	4b33      	ldr	r3, [pc, #204]	@ (0x438df1d0)  ; =0x6b94 (signed 27540)
438df104:	58f3      	ldr	r3, [r6, r3]
438df106:	781b      	ldrb	r3, [r3, #0]
438df108:	2b00      	cmp	r3, #0
438df10a:	f47e af03 	bne.w	0x438ddf14
438df10e:	f7fe bf08 	b.w	0x438ddf22
438df112:	f884 8124 	strb.w	r8, [r4, #292]	@ 0x124
438df116:	2301      	movs	r3, #1
438df118:	f884 8128 	strb.w	r8, [r4, #296]	@ 0x128
438df11c:	f884 3127 	strb.w	r3, [r4, #295]	@ 0x127
438df120:	f8b5 350c 	ldrh.w	r3, [r5, #1292]	@ 0x50c
438df124:	f8b5 0508 	ldrh.w	r0, [r5, #1288]	@ 0x508
438df128:	f8a4 312c 	strh.w	r3, [r4, #300]	@ 0x12c
438df12c:	f8a4 312a 	strh.w	r3, [r4, #298]	@ 0x12a
438df130:	f8a4 012e 	strh.w	r0, [r4, #302]	@ 0x12e
438df134:	f7ff b894 	b.w	0x438de260
438df138:	2305      	movs	r3, #5
438df13a:	f884 3124 	strb.w	r3, [r4, #292]	@ 0x124
438df13e:	f610 fe25 	bl	0x436efd8c
438df142:	f8b4 312e 	ldrh.w	r3, [r4, #302]	@ 0x12e
438df146:	4498      	add	r8, r3
438df148:	4540      	cmp	r0, r8
438df14a:	f73f a826 	bgt.w	0x438de19a
438df14e:	f7ff b827 	b.w	0x438de1a0
438df152:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438df156:	2b02      	cmp	r3, #2
438df158:	f47f aa09 	bne.w	0x438de56e
438df15c:	f7ff ba09 	b.w	0x438de572
438df160:	4628      	mov	r0, r5
438df162:	f22a f95d 	bl	0x43b09420
438df166:	2800      	cmp	r0, #0
438df168:	f47f aa56 	bne.w	0x438de618
438df16c:	4683      	mov	fp, r0
438df16e:	f7ff ba5d 	b.w	0x438de62c
438df172:	4628      	mov	r0, r5
438df174:	f22a f954 	bl	0x43b09420
438df178:	2800      	cmp	r0, #0
438df17a:	f47f aa85 	bne.w	0x438de688
438df17e:	4681      	mov	r9, r0
438df180:	f7ff ba8b 	b.w	0x438de69a
438df184:	2301      	movs	r3, #1
438df186:	f884 329e 	strb.w	r3, [r4, #670]	@ 0x29e
438df18a:	e44a      	b.n	0x438dea22
438df18c:	b041      	add	sp, #260	@ 0x104
438df18e:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
438df192:	bf00      	nop
438df194:	ecdc 0069 	ldcl	0, cr0, [ip], {105}	@ 0x69
438df198:	0414      	lsls	r4, r2, #16
438df19a:	0000      	movs	r0, r0
438df19c:	eb24 0069 			@ <UNDEFINED> instruction: 0xeb240069
438df1a0:	eb0c 0069 	add.w	r0, ip, r9, asr #1
438df1a4:	ec88 0069 	stc	0, cr0, [r8], {105}	@ 0x69
438df1a8:	eae6 0069 			@ <UNDEFINED> instruction: 0xeae60069
438df1ac:	30f7      	adds	r0, #247	@ 0xf7
438df1ae:	006c      	lsls	r4, r5, #1
438df1b0:	2550      	movs	r5, #80	@ 0x50
438df1b2:	0000      	movs	r0, r0
438df1b4:	e908 0069 	stmdb	r8, {r0, r3, r5, r6}
438df1b8:	eb64 0069 	sbc.w	r0, r4, r9, asr #1
438df1bc:	b950      	cbnz	r0, 0x438df1d4
438df1be:	002e      	movs	r6, r5
438df1c0:	31bc      	adds	r1, #188	@ 0xbc
438df1c2:	0000      	movs	r0, r0
438df1c4:	0688      	lsls	r0, r1, #26
438df1c6:	0000      	movs	r0, r0
438df1c8:	2c00      	cmp	r4, #0
438df1ca:	0000      	movs	r0, r0
438df1cc:	08cc      	lsrs	r4, r1, #3
438df1ce:	0000      	movs	r0, r0
438df1d0:	6b94      	ldr	r4, [r2, #56]	@ 0x38
438df1d2:	0000      	movs	r0, r0
438df1d4:	3901      	subs	r1, #1
438df1d6:	b538      	push	{r3, r4, r5, lr}
438df1d8:	2905      	cmp	r1, #5
438df1da:	d80c      	bhi.n	0x438df1f6
438df1dc:	e8df f001 	tbb	[pc, r1]
438df1e0:	0b07      	lsrs	r7, r0, #12
438df1e2:	0b07      	lsrs	r7, r0, #12
438df1e4:	1003      	asrs	r3, r0, #32
438df1e6:	4c12      	ldr	r4, [pc, #72]	@ (0x438df230)  ; =0x73e202 (signed 7594498)
438df1e8:	250b      	movs	r5, #11
438df1ea:	447c      	add	r4, pc  ; -> VA 0x4401d3f0 [0x15a516a5, 0x150b1596]
438df1ec:	e00b      	b.n	0x438df206
438df1ee:	4c11      	ldr	r4, [pc, #68]	@ (0x438df234)  ; =0x73e1d2 (signed 7594450)
438df1f0:	250a      	movs	r5, #10
438df1f2:	447c      	add	r4, pc  ; -> VA 0x4401d3c8 [0x15a516a5, 0x14a5150b]
438df1f4:	e002      	b.n	0x438df1fc
438df1f6:	4c10      	ldr	r4, [pc, #64]	@ (0x438df238)  ; =0x73e1de (signed 7594462)
438df1f8:	250a      	movs	r5, #10
438df1fa:	447c      	add	r4, pc  ; -> VA 0x4401d3dc [0x15e816e8, 0x14e81553]
438df1fc:	2300      	movs	r3, #0
438df1fe:	e003      	b.n	0x438df208
438df200:	4c0e      	ldr	r4, [pc, #56]	@ (0x438df23c)  ; =0x73e1fe (signed 7594494)
438df202:	250b      	movs	r5, #11
438df204:	447c      	add	r4, pc  ; -> VA 0x4401d406 [0x15e816e8, 0x15531596]
438df206:	2301      	movs	r3, #1
438df208:	4611      	mov	r1, r2
438df20a:	461a      	mov	r2, r3
438df20c:	f242 fc6d 	bl	0x43b21aea
438df210:	2200      	movs	r2, #0
438df212:	4601      	mov	r1, r0
438df214:	e000      	b.n	0x438df218
438df216:	4619      	mov	r1, r3
438df218:	f834 3b02 	ldrh.w	r3, [r4], #2
438df21c:	4283      	cmp	r3, r0
438df21e:	d304      	bcc.n	0x438df22a
438df220:	3201      	adds	r2, #1
438df222:	b2d2      	uxtb	r2, r2
438df224:	42aa      	cmp	r2, r5
438df226:	d3f6      	bcc.n	0x438df216
438df228:	e000      	b.n	0x438df22c
438df22a:	460b      	mov	r3, r1
438df22c:	4618      	mov	r0, r3
438df22e:	bd38      	pop	{r3, r4, r5, pc}
438df230:	e202      	b.n	0x438df638
438df232:	0073      	lsls	r3, r6, #1
438df234:	e1d2      	b.n	0x438df5dc
438df236:	0073      	lsls	r3, r6, #1
438df238:	e1de      	b.n	0x438df5f8
438df23a:	0073      	lsls	r3, r6, #1
438df23c:	e1fe      	b.n	0x438df63c
438df23e:	0073      	lsls	r3, r6, #1
438df240:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
438df242:	4606      	mov	r6, r0
438df244:	f242 fbf3 	bl	0x43b21a2e
438df248:	4d1b      	ldr	r5, [pc, #108]	@ (0x438df2b8)  ; =0x73fc92 (signed 7601298)
438df24a:	f8d6 7640 	ldr.w	r7, [r6, #1600]	@ 0x640
438df24e:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438df250:	4604      	mov	r4, r0
438df252:	f8b6 051c 	ldrh.w	r0, [r6, #1308]	@ 0x51c
438df256:	281e      	cmp	r0, #30
438df258:	bf38      	it	cc
438df25a:	201e      	movcc	r0, #30
438df25c:	f750 ff90 	bl	0x43830180
438df260:	2c07      	cmp	r4, #7
438df262:	f8ad 0006 	strh.w	r0, [sp, #6]
438df266:	d00e      	beq.n	0x438df286
438df268:	dc03      	bgt.n	0x438df272
438df26a:	3c04      	subs	r4, #4
438df26c:	2c01      	cmp	r4, #1
438df26e:	d813      	bhi.n	0x438df298
438df270:	e009      	b.n	0x438df286
438df272:	2c1d      	cmp	r4, #29
438df274:	d00d      	beq.n	0x438df292
438df276:	2c2c      	cmp	r4, #44	@ 0x2c
438df278:	d005      	beq.n	0x438df286
438df27a:	2c08      	cmp	r4, #8
438df27c:	d10c      	bne.n	0x438df298
438df27e:	f896 36a3 	ldrb.w	r3, [r6, #1699]	@ 0x6a3
438df282:	b94b      	cbnz	r3, 0x438df298
438df284:	e005      	b.n	0x438df292
438df286:	b93f      	cbnz	r7, 0x438df298
438df288:	4b0c      	ldr	r3, [pc, #48]	@ (0x438df2bc)  ; =0x5f74 (signed 24436)
438df28a:	58eb      	ldr	r3, [r5, r3]
438df28c:	f8b3 3100 	ldrh.w	r3, [r3, #256]	@ 0x100
438df290:	b113      	cbz	r3, 0x438df298
438df292:	f241 7055 	movw	r0, #5973	@ 0x1755
438df296:	e001      	b.n	0x438df29c
438df298:	f44f 50b0 	mov.w	r0, #5632	@ 0x1600
438df29c:	f10d 0106 	add.w	r1, sp, #6
438df2a0:	f20d fe76 	bl	0x43aecf90
438df2a4:	f44f 50c8 	mov.w	r0, #6400	@ 0x1900
438df2a8:	f10d 0106 	add.w	r1, sp, #6
438df2ac:	f20d f9af 	bl	0x43aec60e
438df2b0:	f8bd 0006 	ldrh.w	r0, [sp, #6]
438df2b4:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
438df2b6:	bf00      	nop
438df2b8:	fc92 0073 	ldc2	0, cr0, [r2], {115}	@ 0x73
438df2bc:	5f74      	ldrsh	r4, [r6, r5]
438df2be:	0000      	movs	r0, r0
438df2c0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438df2c4:	460d      	mov	r5, r1
438df2c6:	b089      	sub	sp, #36	@ 0x24
438df2c8:	2100      	movs	r1, #0
438df2ca:	f8df 9354 	ldr.w	r9, [pc, #852]	@ 0x438df620
438df2ce:	2804      	cmp	r0, #4
438df2d0:	4682      	mov	sl, r0
438df2d2:	9203      	str	r2, [sp, #12]
438df2d4:	44f9      	add	r9, pc
438df2d6:	461f      	mov	r7, r3
438df2d8:	9e12      	ldr	r6, [sp, #72]	@ 0x48
438df2da:	9c13      	ldr	r4, [sp, #76]	@ 0x4c
438df2dc:	f8ad 101e 	strh.w	r1, [sp, #30]
438df2e0:	f8ad 101c 	strh.w	r1, [sp, #28]
438df2e4:	f8ad 101a 	strh.w	r1, [sp, #26]
438df2e8:	f8ad 1018 	strh.w	r1, [sp, #24]
438df2ec:	f8ad 1016 	strh.w	r1, [sp, #22]
438df2f0:	d110      	bne.n	0x438df314
438df2f2:	4bcc      	ldr	r3, [pc, #816]	@ (0x438df624)  ; =0x16b8 (signed 5816)
438df2f4:	f44f 52c0 	mov.w	r2, #6144	@ 0x1800
438df2f8:	f8ad 2016 	strh.w	r2, [sp, #22]
438df2fc:	f859 8003 	ldr.w	r8, [r9, r3]
438df300:	f8b8 3012 	ldrh.w	r3, [r8, #18]
438df304:	b1eb      	cbz	r3, 0x438df342
438df306:	4628      	mov	r0, r5
438df308:	f22a f8cf 	bl	0x43b094aa
438df30c:	2800      	cmp	r0, #0
438df30e:	f040 817c 	bne.w	0x438df60a
438df312:	e016      	b.n	0x438df342
438df314:	2801      	cmp	r0, #1
438df316:	d810      	bhi.n	0x438df33a
438df318:	4bc2      	ldr	r3, [pc, #776]	@ (0x438df624)  ; =0x16b8 (signed 5816)
438df31a:	f859 8003 	ldr.w	r8, [r9, r3]
438df31e:	f8b8 301a 	ldrh.w	r3, [r8, #26]
438df322:	b12b      	cbz	r3, 0x438df330
438df324:	4628      	mov	r0, r5
438df326:	f22a f8c0 	bl	0x43b094aa
438df32a:	2800      	cmp	r0, #0
438df32c:	f040 8170 	bne.w	0x438df610
438df330:	f44f 53c0 	mov.w	r3, #6144	@ 0x1800
438df334:	f8ad 3016 	strh.w	r3, [sp, #22]
438df338:	e003      	b.n	0x438df342
438df33a:	f44f 51c0 	mov.w	r1, #6144	@ 0x1800
438df33e:	f8ad 1016 	strh.w	r1, [sp, #22]
438df342:	8830      	ldrh	r0, [r6, #0]
438df344:	f10d 0216 	add.w	r2, sp, #22
438df348:	8839      	ldrh	r1, [r7, #0]
438df34a:	f20c fd72 	bl	0x43aebe32
438df34e:	f1ba 0f01 	cmp.w	sl, #1
438df352:	d106      	bne.n	0x438df362
438df354:	8833      	ldrh	r3, [r6, #0]
438df356:	f8bd 8016 	ldrh.w	r8, [sp, #22]
438df35a:	4598      	cmp	r8, r3
438df35c:	bf28      	it	cs
438df35e:	4698      	movcs	r8, r3
438df360:	e031      	b.n	0x438df3c6
438df362:	f1ba 0f04 	cmp.w	sl, #4
438df366:	f8b7 8000 	ldrh.w	r8, [r7]
438df36a:	d12c      	bne.n	0x438df3c6
438df36c:	f895 322a 	ldrb.w	r3, [r5, #554]	@ 0x22a
438df370:	b123      	cbz	r3, 0x438df37c
438df372:	f241 52a5 	movw	r2, #5541	@ 0x15a5
438df376:	f8ad 201a 	strh.w	r2, [sp, #26]
438df37a:	e003      	b.n	0x438df384
438df37c:	f241 53e8 	movw	r3, #5608	@ 0x15e8
438df380:	f8ad 301a 	strh.w	r3, [sp, #26]
438df384:	f895 3241 	ldrb.w	r3, [r5, #577]	@ 0x241
438df388:	b11b      	cbz	r3, 0x438df392
438df38a:	f241 5196 	movw	r1, #5526	@ 0x1596
438df38e:	f8ad 101a 	strh.w	r1, [sp, #26]
438df392:	f895 3244 	ldrb.w	r3, [r5, #580]	@ 0x244
438df396:	b11b      	cbz	r3, 0x438df3a0
438df398:	f241 42e8 	movw	r2, #5352	@ 0x14e8
438df39c:	f8ad 201a 	strh.w	r2, [sp, #26]
438df3a0:	f895 3245 	ldrb.w	r3, [r5, #581]	@ 0x245
438df3a4:	b19b      	cbz	r3, 0x438df3ce
438df3a6:	4ba0      	ldr	r3, [pc, #640]	@ (0x438df628)  ; =0x414 (signed 1044)
438df3a8:	f859 3003 	ldr.w	r3, [r9, r3]
438df3ac:	f893 3024 	ldrb.w	r3, [r3, #36]	@ 0x24
438df3b0:	b123      	cbz	r3, 0x438df3bc
438df3b2:	f241 53a5 	movw	r3, #5541	@ 0x15a5
438df3b6:	f8ad 301a 	strh.w	r3, [sp, #26]
438df3ba:	e008      	b.n	0x438df3ce
438df3bc:	f241 41a5 	movw	r1, #5285	@ 0x14a5
438df3c0:	f8ad 101a 	strh.w	r1, [sp, #26]
438df3c4:	e003      	b.n	0x438df3ce
438df3c6:	f44f 52a8 	mov.w	r2, #5376	@ 0x1500
438df3ca:	f8ad 201a 	strh.w	r2, [sp, #26]
438df3ce:	88b0      	ldrh	r0, [r6, #4]
438df3d0:	f10d 021a 	add.w	r2, sp, #26
438df3d4:	88b9      	ldrh	r1, [r7, #4]
438df3d6:	f20c fd2c 	bl	0x43aebe32
438df3da:	f1aa 0301 	sub.w	r3, sl, #1
438df3de:	f1d3 0b00 	rsbs	fp, r3, #0
438df3e2:	4628      	mov	r0, r5
438df3e4:	eb4b 0b03 	adc.w	fp, fp, r3
438df3e8:	f22a f81a 	bl	0x43b09420
438df3ec:	b128      	cbz	r0, 0x438df3fa
438df3ee:	f895 2241 	ldrb.w	r2, [r5, #577]	@ 0x241
438df3f2:	3a00      	subs	r2, #0
438df3f4:	bf18      	it	ne
438df3f6:	2201      	movne	r2, #1
438df3f8:	e000      	b.n	0x438df3fc
438df3fa:	4602      	mov	r2, r0
438df3fc:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438df400:	f895 3623 	ldrb.w	r3, [r5, #1571]	@ 0x623
438df404:	9100      	str	r1, [sp, #0]
438df406:	9903      	ldr	r1, [sp, #12]
438df408:	6808      	ldr	r0, [r1, #0]
438df40a:	4659      	mov	r1, fp
438df40c:	f242 fb27 	bl	0x43b21a5e
438df410:	f241 62e8 	movw	r2, #5864	@ 0x16e8
438df414:	f8ad 201c 	strh.w	r2, [sp, #28]
438df418:	4601      	mov	r1, r0
438df41a:	f1bb 0f00 	cmp.w	fp, #0
438df41e:	d00b      	beq.n	0x438df438
438df420:	f895 019d 	ldrb.w	r0, [r5, #413]	@ 0x19d
438df424:	b910      	cbnz	r0, 0x438df42c
438df426:	f895 3623 	ldrb.w	r3, [r5, #1571]	@ 0x623
438df42a:	b12b      	cbz	r3, 0x438df438
438df42c:	f895 222a 	ldrb.w	r2, [r5, #554]	@ 0x22a
438df430:	f7ff fed0 	bl	0x438df1d4
438df434:	f8ad 001c 	strh.w	r0, [sp, #28]
438df438:	88b0      	ldrh	r0, [r6, #4]
438df43a:	aa07      	add	r2, sp, #28
438df43c:	f8bd 101a 	ldrh.w	r1, [sp, #26]
438df440:	f20c fcf7 	bl	0x43aebe32
438df444:	f1bb 0f00 	cmp.w	fp, #0
438df448:	d019      	beq.n	0x438df47e
438df44a:	f895 322a 	ldrb.w	r3, [r5, #554]	@ 0x22a
438df44e:	2b01      	cmp	r3, #1
438df450:	4b76      	ldr	r3, [pc, #472]	@ (0x438df62c)  ; =0x2f14 (signed 12052)
438df452:	f859 3003 	ldr.w	r3, [r9, r3]
438df456:	d106      	bne.n	0x438df466
438df458:	8a5b      	ldrh	r3, [r3, #18]
438df45a:	b90b      	cbnz	r3, 0x438df460
438df45c:	f44f 6330 	mov.w	r3, #2816	@ 0xb00
438df460:	f8ad 3018 	strh.w	r3, [sp, #24]
438df464:	e006      	b.n	0x438df474
438df466:	8a9b      	ldrh	r3, [r3, #20]
438df468:	2b00      	cmp	r3, #0
438df46a:	d1f9      	bne.n	0x438df460
438df46c:	f44f 6130 	mov.w	r1, #2816	@ 0xb00
438df470:	f8ad 1018 	strh.w	r1, [sp, #24]
438df474:	f8bd 201c 	ldrh.w	r2, [sp, #28]
438df478:	f8ad 201e 	strh.w	r2, [sp, #30]
438df47c:	e01a      	b.n	0x438df4b4
438df47e:	f1ba 0f00 	cmp.w	sl, #0
438df482:	d002      	beq.n	0x438df48a
438df484:	f1ba 0f02 	cmp.w	sl, #2
438df488:	d10d      	bne.n	0x438df4a6
438df48a:	4b68      	ldr	r3, [pc, #416]	@ (0x438df62c)  ; =0x2f14 (signed 12052)
438df48c:	f859 3003 	ldr.w	r3, [r9, r3]
438df490:	8a1b      	ldrh	r3, [r3, #16]
438df492:	b90b      	cbnz	r3, 0x438df498
438df494:	f44f 6330 	mov.w	r3, #2816	@ 0xb00
438df498:	f44f 51b0 	mov.w	r1, #5632	@ 0x1600
438df49c:	f8ad 3018 	strh.w	r3, [sp, #24]
438df4a0:	f8ad 101e 	strh.w	r1, [sp, #30]
438df4a4:	e006      	b.n	0x438df4b4
438df4a6:	88f2      	ldrh	r2, [r6, #6]
438df4a8:	f8bd 301a 	ldrh.w	r3, [sp, #26]
438df4ac:	f8ad 2018 	strh.w	r2, [sp, #24]
438df4b0:	f8ad 301e 	strh.w	r3, [sp, #30]
438df4b4:	88f9      	ldrh	r1, [r7, #6]
438df4b6:	aa06      	add	r2, sp, #24
438df4b8:	88f0      	ldrh	r0, [r6, #6]
438df4ba:	f20c fcba 	bl	0x43aebe32
438df4be:	88b9      	ldrh	r1, [r7, #4]
438df4c0:	88b0      	ldrh	r0, [r6, #4]
438df4c2:	f10d 021e 	add.w	r2, sp, #30
438df4c6:	f20c fcb4 	bl	0x43aebe32
438df4ca:	8839      	ldrh	r1, [r7, #0]
438df4cc:	887b      	ldrh	r3, [r7, #2]
438df4ce:	88b8      	ldrh	r0, [r7, #4]
438df4d0:	88fa      	ldrh	r2, [r7, #6]
438df4d2:	8061      	strh	r1, [r4, #2]
438df4d4:	1859      	adds	r1, r3, r1
438df4d6:	1841      	adds	r1, r0, r1
438df4d8:	f8a4 0052 	strh.w	r0, [r4, #82]	@ 0x52
438df4dc:	1851      	adds	r1, r2, r1
438df4de:	f8a4 10a2 	strh.w	r1, [r4, #162]	@ 0xa2
438df4e2:	eb08 0103 	add.w	r1, r8, r3
438df4e6:	f8a4 0054 	strh.w	r0, [r4, #84]	@ 0x54
438df4ea:	1810      	adds	r0, r2, r0
438df4ec:	f8a4 207a 	strh.w	r2, [r4, #122]	@ 0x7a
438df4f0:	b289      	uxth	r1, r1
438df4f2:	f8a4 207c 	strh.w	r2, [r4, #124]	@ 0x7c
438df4f6:	1808      	adds	r0, r1, r0
438df4f8:	f8a4 00a4 	strh.w	r0, [r4, #164]	@ 0xa4
438df4fc:	f8bd 001a 	ldrh.w	r0, [sp, #26]
438df500:	f8a4 207e 	strh.w	r2, [r4, #126]	@ 0x7e
438df504:	180d      	adds	r5, r1, r0
438df506:	8563      	strh	r3, [r4, #42]	@ 0x2a
438df508:	f8a4 0056 	strh.w	r0, [r4, #86]	@ 0x56
438df50c:	b2ad      	uxth	r5, r5
438df50e:	f8a4 0058 	strh.w	r0, [r4, #88]	@ 0x58
438df512:	18aa      	adds	r2, r5, r2
438df514:	f8bd 001e 	ldrh.w	r0, [sp, #30]
438df518:	f8a4 20a6 	strh.w	r2, [r4, #166]	@ 0xa6
438df51c:	f8bd 2018 	ldrh.w	r2, [sp, #24]
438df520:	85a3      	strh	r3, [r4, #44]	@ 0x2c
438df522:	18ad      	adds	r5, r5, r2
438df524:	f8a4 50a8 	strh.w	r5, [r4, #168]	@ 0xa8
438df528:	180d      	adds	r5, r1, r0
438df52a:	85e3      	strh	r3, [r4, #46]	@ 0x2e
438df52c:	8623      	strh	r3, [r4, #48]	@ 0x30
438df52e:	b2ad      	uxth	r5, r5
438df530:	f8a4 2080 	strh.w	r2, [r4, #128]	@ 0x80
438df534:	8663      	strh	r3, [r4, #50]	@ 0x32
438df536:	f8a4 005a 	strh.w	r0, [r4, #90]	@ 0x5a
438df53a:	f8a4 2082 	strh.w	r2, [r4, #130]	@ 0x82
438df53e:	18aa      	adds	r2, r5, r2
438df540:	f8a4 8004 	strh.w	r8, [r4, #4]
438df544:	f8a4 20aa 	strh.w	r2, [r4, #170]	@ 0xaa
438df548:	f8a4 8006 	strh.w	r8, [r4, #6]
438df54c:	f8a4 8008 	strh.w	r8, [r4, #8]
438df550:	f8a4 800a 	strh.w	r8, [r4, #10]
438df554:	f8a4 800c 	strh.w	r8, [r4, #12]
438df558:	86a3      	strh	r3, [r4, #52]	@ 0x34
438df55a:	88f2      	ldrh	r2, [r6, #6]
438df55c:	f8a4 005c 	strh.w	r0, [r4, #92]	@ 0x5c
438df560:	f8bd 001c 	ldrh.w	r0, [sp, #28]
438df564:	18ad      	adds	r5, r5, r2
438df566:	f8a4 50ac 	strh.w	r5, [r4, #172]	@ 0xac
438df56a:	1885      	adds	r5, r0, r2
438df56c:	86e3      	strh	r3, [r4, #54]	@ 0x36
438df56e:	f8a4 005e 	strh.w	r0, [r4, #94]	@ 0x5e
438df572:	b2ad      	uxth	r5, r5
438df574:	8723      	strh	r3, [r4, #56]	@ 0x38
438df576:	1949      	adds	r1, r1, r5
438df578:	f8a4 10ae 	strh.w	r1, [r4, #174]	@ 0xae
438df57c:	f8bd 1016 	ldrh.w	r1, [sp, #22]
438df580:	f8a4 0060 	strh.w	r0, [r4, #96]	@ 0x60
438df584:	18cf      	adds	r7, r1, r3
438df586:	8830      	ldrh	r0, [r6, #0]
438df588:	8221      	strh	r1, [r4, #16]
438df58a:	8261      	strh	r1, [r4, #18]
438df58c:	b2bf      	uxth	r7, r7
438df58e:	88b1      	ldrh	r1, [r6, #4]
438df590:	197d      	adds	r5, r7, r5
438df592:	8763      	strh	r3, [r4, #58]	@ 0x3a
438df594:	87a3      	strh	r3, [r4, #60]	@ 0x3c
438df596:	18d3      	adds	r3, r2, r3
438df598:	18cb      	adds	r3, r1, r3
438df59a:	f8a4 50b0 	strh.w	r5, [r4, #176]	@ 0xb0
438df59e:	18c3      	adds	r3, r0, r3
438df5a0:	188d      	adds	r5, r1, r2
438df5a2:	f8a4 30b4 	strh.w	r3, [r4, #180]	@ 0xb4
438df5a6:	8873      	ldrh	r3, [r6, #2]
438df5a8:	b2ad      	uxth	r5, r5
438df5aa:	82a0      	strh	r0, [r4, #20]
438df5ac:	19ef      	adds	r7, r5, r7
438df5ae:	82e0      	strh	r0, [r4, #22]
438df5b0:	1818      	adds	r0, r3, r0
438df5b2:	87e3      	strh	r3, [r4, #62]	@ 0x3e
438df5b4:	182d      	adds	r5, r5, r0
438df5b6:	f8a4 2084 	strh.w	r2, [r4, #132]	@ 0x84
438df5ba:	230b      	movs	r3, #11
438df5bc:	f8a4 800e 	strh.w	r8, [r4, #14]
438df5c0:	f8a4 2086 	strh.w	r2, [r4, #134]	@ 0x86
438df5c4:	f8a4 2088 	strh.w	r2, [r4, #136]	@ 0x88
438df5c8:	f8a4 1062 	strh.w	r1, [r4, #98]	@ 0x62
438df5cc:	f8a4 208a 	strh.w	r2, [r4, #138]	@ 0x8a
438df5d0:	f8a4 70b2 	strh.w	r7, [r4, #178]	@ 0xb2
438df5d4:	f8a4 1064 	strh.w	r1, [r4, #100]	@ 0x64
438df5d8:	f8a4 208c 	strh.w	r2, [r4, #140]	@ 0x8c
438df5dc:	f8a4 1066 	strh.w	r1, [r4, #102]	@ 0x66
438df5e0:	f8a4 208e 	strh.w	r2, [r4, #142]	@ 0x8e
438df5e4:	f8a4 50b6 	strh.w	r5, [r4, #182]	@ 0xb6
438df5e8:	7023      	strb	r3, [r4, #0]
438df5ea:	3301      	adds	r3, #1
438df5ec:	f04f 31ff 	mov.w	r1, #4294967295	@ 0xffffffff
438df5f0:	8321      	strh	r1, [r4, #24]
438df5f2:	f8a4 1040 	strh.w	r1, [r4, #64]	@ 0x40
438df5f6:	f8a4 1068 	strh.w	r1, [r4, #104]	@ 0x68
438df5fa:	f8a4 1090 	strh.w	r1, [r4, #144]	@ 0x90
438df5fe:	f8a4 10b8 	strh.w	r1, [r4, #184]	@ 0xb8
438df602:	3402      	adds	r4, #2
438df604:	2b14      	cmp	r3, #20
438df606:	d1f0      	bne.n	0x438df5ea
438df608:	e007      	b.n	0x438df61a
438df60a:	f8b8 8012 	ldrh.w	r8, [r8, #18]
438df60e:	e001      	b.n	0x438df614
438df610:	f8b8 801a 	ldrh.w	r8, [r8, #26]
438df614:	f8ad 8016 	strh.w	r8, [sp, #22]
438df618:	e693      	b.n	0x438df342
438df61a:	b009      	add	sp, #36	@ 0x24
438df61c:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
438df620:	fc0c 0073 	stc2	0, cr0, [ip], {115}	@ 0x73
438df624:	16b8      	asrs	r0, r7, #26
438df626:	0000      	movs	r0, r0
438df628:	0414      	lsls	r4, r2, #16
438df62a:	0000      	movs	r0, r0
438df62c:	2f14      	cmp	r7, #20
438df62e:	0000      	movs	r0, r0
438df630:	b5f0      	push	{r4, r5, r6, r7, lr}
438df632:	461f      	mov	r7, r3
438df634:	4c97      	ldr	r4, [pc, #604]	@ (0x438df894)  ; =0x73f8a6 (signed 7600294)
438df636:	b087      	sub	sp, #28
438df638:	4b97      	ldr	r3, [pc, #604]	@ (0x438df898)  ; =0x414 (signed 1044)
438df63a:	447c      	add	r4, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438df63c:	9e0c      	ldr	r6, [sp, #48]	@ 0x30
438df63e:	9d0d      	ldr	r5, [sp, #52]	@ 0x34
438df640:	58e3      	ldr	r3, [r4, r3]
438df642:	f893 3022 	ldrb.w	r3, [r3, #34]	@ 0x22
438df646:	2b00      	cmp	r3, #0
438df648:	f000 811b 	beq.w	0x438df882
438df64c:	2804      	cmp	r0, #4
438df64e:	f040 8118 	bne.w	0x438df882
438df652:	88b9      	ldrh	r1, [r7, #4]
438df654:	2200      	movs	r2, #0
438df656:	f8ad 2016 	strh.w	r2, [sp, #22]
438df65a:	f44f 5380 	mov.w	r3, #4096	@ 0x1000
438df65e:	f8ad 2014 	strh.w	r2, [sp, #20]
438df662:	f8ad 2010 	strh.w	r2, [sp, #16]
438df666:	aa06      	add	r2, sp, #24
438df668:	88b0      	ldrh	r0, [r6, #4]
438df66a:	f822 1d06 	strh.w	r1, [r2, #-6]!
438df66e:	f8ad 300e 	strh.w	r3, [sp, #14]
438df672:	f8ad 300c 	strh.w	r3, [sp, #12]
438df676:	f8ad 300a 	strh.w	r3, [sp, #10]
438df67a:	f8ad 3008 	strh.w	r3, [sp, #8]
438df67e:	f20c fbd8 	bl	0x43aebe32
438df682:	f8bd 1012 	ldrh.w	r1, [sp, #18]
438df686:	aa06      	add	r2, sp, #24
438df688:	88b0      	ldrh	r0, [r6, #4]
438df68a:	f822 1d04 	strh.w	r1, [r2, #-4]!
438df68e:	f20c fbd0 	bl	0x43aebe32
438df692:	f8bd 2012 	ldrh.w	r2, [sp, #18]
438df696:	88f0      	ldrh	r0, [r6, #6]
438df698:	88f9      	ldrh	r1, [r7, #6]
438df69a:	f8ad 2016 	strh.w	r2, [sp, #22]
438df69e:	aa04      	add	r2, sp, #16
438df6a0:	f8ad 0010 	strh.w	r0, [sp, #16]
438df6a4:	f20c fbc5 	bl	0x43aebe32
438df6a8:	88b9      	ldrh	r1, [r7, #4]
438df6aa:	f10d 0216 	add.w	r2, sp, #22
438df6ae:	88b0      	ldrh	r0, [r6, #4]
438df6b0:	f20c fbbf 	bl	0x43aebe32
438df6b4:	4b79      	ldr	r3, [pc, #484]	@ (0x438df89c)  ; =0x619c (signed 24988)
438df6b6:	88b0      	ldrh	r0, [r6, #4]
438df6b8:	f10d 020e 	add.w	r2, sp, #14
438df6bc:	f8bd 1014 	ldrh.w	r1, [sp, #20]
438df6c0:	58e4      	ldr	r4, [r4, r3]
438df6c2:	6823      	ldr	r3, [r4, #0]
438df6c4:	f8b3 32e0 	ldrh.w	r3, [r3, #736]	@ 0x2e0
438df6c8:	f8ad 300e 	strh.w	r3, [sp, #14]
438df6cc:	f20c fbb1 	bl	0x43aebe32
438df6d0:	6823      	ldr	r3, [r4, #0]
438df6d2:	aa03      	add	r2, sp, #12
438df6d4:	88b0      	ldrh	r0, [r6, #4]
438df6d6:	f8bd 100e 	ldrh.w	r1, [sp, #14]
438df6da:	f8b3 32e2 	ldrh.w	r3, [r3, #738]	@ 0x2e2
438df6de:	f8ad 300c 	strh.w	r3, [sp, #12]
438df6e2:	f20c fba6 	bl	0x43aebe32
438df6e6:	6823      	ldr	r3, [r4, #0]
438df6e8:	aa06      	add	r2, sp, #24
438df6ea:	8839      	ldrh	r1, [r7, #0]
438df6ec:	8830      	ldrh	r0, [r6, #0]
438df6ee:	f8b3 32e4 	ldrh.w	r3, [r3, #740]	@ 0x2e4
438df6f2:	f822 3d0e 	strh.w	r3, [r2, #-14]!
438df6f6:	f20c fb9c 	bl	0x43aebe32
438df6fa:	6823      	ldr	r3, [r4, #0]
438df6fc:	8830      	ldrh	r0, [r6, #0]
438df6fe:	aa02      	add	r2, sp, #8
438df700:	f8bd 100a 	ldrh.w	r1, [sp, #10]
438df704:	f8b3 32e6 	ldrh.w	r3, [r3, #742]	@ 0x2e6
438df708:	f8ad 3008 	strh.w	r3, [sp, #8]
438df70c:	f20c fb91 	bl	0x43aebe32
438df710:	887b      	ldrh	r3, [r7, #2]
438df712:	8839      	ldrh	r1, [r7, #0]
438df714:	88bc      	ldrh	r4, [r7, #4]
438df716:	88fa      	ldrh	r2, [r7, #6]
438df718:	1858      	adds	r0, r3, r1
438df71a:	8069      	strh	r1, [r5, #2]
438df71c:	b280      	uxth	r0, r0
438df71e:	f8a5 4052 	strh.w	r4, [r5, #82]	@ 0x52
438df722:	1914      	adds	r4, r2, r4
438df724:	f8a5 207a 	strh.w	r2, [r5, #122]	@ 0x7a
438df728:	1904      	adds	r4, r0, r4
438df72a:	f8a5 40a2 	strh.w	r4, [r5, #162]	@ 0xa2
438df72e:	f8bd 4012 	ldrh.w	r4, [sp, #18]
438df732:	f8a5 207c 	strh.w	r2, [r5, #124]	@ 0x7c
438df736:	1907      	adds	r7, r0, r4
438df738:	856b      	strh	r3, [r5, #42]	@ 0x2a
438df73a:	f8a5 4054 	strh.w	r4, [r5, #84]	@ 0x54
438df73e:	b2bf      	uxth	r7, r7
438df740:	f8a5 4056 	strh.w	r4, [r5, #86]	@ 0x56
438df744:	18ba      	adds	r2, r7, r2
438df746:	f8bd 4016 	ldrh.w	r4, [sp, #22]
438df74a:	f8a5 20a4 	strh.w	r2, [r5, #164]	@ 0xa4
438df74e:	f8bd 2010 	ldrh.w	r2, [sp, #16]
438df752:	80a9      	strh	r1, [r5, #4]
438df754:	18bf      	adds	r7, r7, r2
438df756:	f8a5 70a6 	strh.w	r7, [r5, #166]	@ 0xa6
438df75a:	1907      	adds	r7, r0, r4
438df75c:	f8a5 207e 	strh.w	r2, [r5, #126]	@ 0x7e
438df760:	f8a5 2080 	strh.w	r2, [r5, #128]	@ 0x80
438df764:	b2bf      	uxth	r7, r7
438df766:	85ab      	strh	r3, [r5, #44]	@ 0x2c
438df768:	18ba      	adds	r2, r7, r2
438df76a:	f8a5 20a8 	strh.w	r2, [r5, #168]	@ 0xa8
438df76e:	88f2      	ldrh	r2, [r6, #6]
438df770:	80e9      	strh	r1, [r5, #6]
438df772:	18bf      	adds	r7, r7, r2
438df774:	85eb      	strh	r3, [r5, #46]	@ 0x2e
438df776:	8129      	strh	r1, [r5, #8]
438df778:	862b      	strh	r3, [r5, #48]	@ 0x30
438df77a:	f8a5 4058 	strh.w	r4, [r5, #88]	@ 0x58
438df77e:	8169      	strh	r1, [r5, #10]
438df780:	866b      	strh	r3, [r5, #50]	@ 0x32
438df782:	f8a5 405a 	strh.w	r4, [r5, #90]	@ 0x5a
438df786:	f8a5 2082 	strh.w	r2, [r5, #130]	@ 0x82
438df78a:	f8a5 70aa 	strh.w	r7, [r5, #170]	@ 0xaa
438df78e:	81a9      	strh	r1, [r5, #12]
438df790:	f8bd 4014 	ldrh.w	r4, [sp, #20]
438df794:	f8bd 100a 	ldrh.w	r1, [sp, #10]
438df798:	eb04 0c02 	add.w	ip, r4, r2
438df79c:	86ab      	strh	r3, [r5, #52]	@ 0x34
438df79e:	18cf      	adds	r7, r1, r3
438df7a0:	f8a5 405c 	strh.w	r4, [r5, #92]	@ 0x5c
438df7a4:	fa1f fc8c 	uxth.w	ip, ip
438df7a8:	f8a5 405e 	strh.w	r4, [r5, #94]	@ 0x5e
438df7ac:	4460      	add	r0, ip
438df7ae:	f8a5 00ac 	strh.w	r0, [r5, #172]	@ 0xac
438df7b2:	f8bd 000e 	ldrh.w	r0, [sp, #14]
438df7b6:	b2bf      	uxth	r7, r7
438df7b8:	81e9      	strh	r1, [r5, #14]
438df7ba:	44bc      	add	ip, r7
438df7bc:	1884      	adds	r4, r0, r2
438df7be:	8229      	strh	r1, [r5, #16]
438df7c0:	f8bd 1008 	ldrh.w	r1, [sp, #8]
438df7c4:	b2a4      	uxth	r4, r4
438df7c6:	f8a5 0060 	strh.w	r0, [r5, #96]	@ 0x60
438df7ca:	19e7      	adds	r7, r4, r7
438df7cc:	f8a5 70b0 	strh.w	r7, [r5, #176]	@ 0xb0
438df7d0:	18cf      	adds	r7, r1, r3
438df7d2:	f8a5 0062 	strh.w	r0, [r5, #98]	@ 0x62
438df7d6:	f8bd 000c 	ldrh.w	r0, [sp, #12]
438df7da:	b2bf      	uxth	r7, r7
438df7dc:	8269      	strh	r1, [r5, #18]
438df7de:	193c      	adds	r4, r7, r4
438df7e0:	82a9      	strh	r1, [r5, #20]
438df7e2:	f8a5 40b2 	strh.w	r4, [r5, #178]	@ 0xb2
438df7e6:	1884      	adds	r4, r0, r2
438df7e8:	8831      	ldrh	r1, [r6, #0]
438df7ea:	f8a5 0064 	strh.w	r0, [r5, #100]	@ 0x64
438df7ee:	b2a4      	uxth	r4, r4
438df7f0:	f8a5 0066 	strh.w	r0, [r5, #102]	@ 0x66
438df7f4:	18c8      	adds	r0, r1, r3
438df7f6:	f8a5 2084 	strh.w	r2, [r5, #132]	@ 0x84
438df7fa:	19e7      	adds	r7, r4, r7
438df7fc:	86eb      	strh	r3, [r5, #54]	@ 0x36
438df7fe:	b280      	uxth	r0, r0
438df800:	f8a5 2086 	strh.w	r2, [r5, #134]	@ 0x86
438df804:	1904      	adds	r4, r0, r4
438df806:	872b      	strh	r3, [r5, #56]	@ 0x38
438df808:	f8a5 2088 	strh.w	r2, [r5, #136]	@ 0x88
438df80c:	876b      	strh	r3, [r5, #58]	@ 0x3a
438df80e:	f8a5 208a 	strh.w	r2, [r5, #138]	@ 0x8a
438df812:	87ab      	strh	r3, [r5, #60]	@ 0x3c
438df814:	f8a5 208c 	strh.w	r2, [r5, #140]	@ 0x8c
438df818:	87eb      	strh	r3, [r5, #62]	@ 0x3e
438df81a:	f8a5 c0ae 	strh.w	ip, [r5, #174]	@ 0xae
438df81e:	f8a5 70b4 	strh.w	r7, [r5, #180]	@ 0xb4
438df822:	82e9      	strh	r1, [r5, #22]
438df824:	f8a5 208e 	strh.w	r2, [r5, #142]	@ 0x8e
438df828:	f8a5 3040 	strh.w	r3, [r5, #64]	@ 0x40
438df82c:	88b3      	ldrh	r3, [r6, #4]
438df82e:	f8a5 40b6 	strh.w	r4, [r5, #182]	@ 0xb6
438df832:	189c      	adds	r4, r3, r2
438df834:	f8a5 2090 	strh.w	r2, [r5, #144]	@ 0x90
438df838:	1900      	adds	r0, r0, r4
438df83a:	f8a5 00b8 	strh.w	r0, [r5, #184]	@ 0xb8
438df83e:	8870      	ldrh	r0, [r6, #2]
438df840:	f8a5 2092 	strh.w	r2, [r5, #146]	@ 0x92
438df844:	188a      	adds	r2, r1, r2
438df846:	f8a5 3068 	strh.w	r3, [r5, #104]	@ 0x68
438df84a:	f8a5 306a 	strh.w	r3, [r5, #106]	@ 0x6a
438df84e:	189b      	adds	r3, r3, r2
438df850:	f8a5 0042 	strh.w	r0, [r5, #66]	@ 0x42
438df854:	18c0      	adds	r0, r0, r3
438df856:	8329      	strh	r1, [r5, #24]
438df858:	230d      	movs	r3, #13
438df85a:	8369      	strh	r1, [r5, #26]
438df85c:	f8a5 00ba 	strh.w	r0, [r5, #186]	@ 0xba
438df860:	702b      	strb	r3, [r5, #0]
438df862:	3301      	adds	r3, #1
438df864:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438df868:	83aa      	strh	r2, [r5, #28]
438df86a:	f8a5 2044 	strh.w	r2, [r5, #68]	@ 0x44
438df86e:	f8a5 206c 	strh.w	r2, [r5, #108]	@ 0x6c
438df872:	f8a5 2094 	strh.w	r2, [r5, #148]	@ 0x94
438df876:	f8a5 20bc 	strh.w	r2, [r5, #188]	@ 0xbc
438df87a:	3502      	adds	r5, #2
438df87c:	2b14      	cmp	r3, #20
438df87e:	d1f0      	bne.n	0x438df862
438df880:	e006      	b.n	0x438df890
438df882:	f502 722f 	add.w	r2, r2, #700	@ 0x2bc
438df886:	463b      	mov	r3, r7
438df888:	9600      	str	r6, [sp, #0]
438df88a:	9501      	str	r5, [sp, #4]
438df88c:	f7ff fd18 	bl	0x438df2c0
438df890:	b007      	add	sp, #28
438df892:	bdf0      	pop	{r4, r5, r6, r7, pc}
438df894:	f8a6 0073 	strh.w	r0, [r6, #115]	@ 0x73
438df898:	0414      	lsls	r4, r2, #16
438df89a:	0000      	movs	r0, r0
438df89c:	619c      	str	r4, [r3, #24]
438df89e:	0000      	movs	r0, r0
438df8a0:	b5f7      	push	{r0, r1, r2, r4, r5, r6, r7, lr}
438df8a2:	4608      	mov	r0, r1
438df8a4:	9e08      	ldr	r6, [sp, #32]
438df8a6:	4614      	mov	r4, r2
438df8a8:	461f      	mov	r7, r3
438df8aa:	f7ff fcc9 	bl	0x438df240
438df8ae:	4d4b      	ldr	r5, [pc, #300]	@ (0x438df9dc)  ; =0x73f62e (signed 7599662)
438df8b0:	4b4b      	ldr	r3, [pc, #300]	@ (0x438df9e0)  ; =0x619c (signed 24988)
438df8b2:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438df8b4:	88a1      	ldrh	r1, [r4, #4]
438df8b6:	f8ad 0006 	strh.w	r0, [sp, #6]
438df8ba:	58eb      	ldr	r3, [r5, r3]
438df8bc:	88b8      	ldrh	r0, [r7, #4]
438df8be:	681b      	ldr	r3, [r3, #0]
438df8c0:	f8b3 2040 	ldrh.w	r2, [r3, #64]	@ 0x40
438df8c4:	f8b3 3058 	ldrh.w	r3, [r3, #88]	@ 0x58
438df8c8:	f8ad 2004 	strh.w	r2, [sp, #4]
438df8cc:	f10d 0206 	add.w	r2, sp, #6
438df8d0:	f8ad 3002 	strh.w	r3, [sp, #2]
438df8d4:	f20c faad 	bl	0x43aebe32
438df8d8:	88e1      	ldrh	r1, [r4, #6]
438df8da:	aa01      	add	r2, sp, #4
438df8dc:	88f8      	ldrh	r0, [r7, #6]
438df8de:	f20c faa8 	bl	0x43aebe32
438df8e2:	88a1      	ldrh	r1, [r4, #4]
438df8e4:	88b8      	ldrh	r0, [r7, #4]
438df8e6:	f10d 0202 	add.w	r2, sp, #2
438df8ea:	f20c faa2 	bl	0x43aebe32
438df8ee:	f8b4 c000 	ldrh.w	ip, [r4]
438df8f2:	8861      	ldrh	r1, [r4, #2]
438df8f4:	88a2      	ldrh	r2, [r4, #4]
438df8f6:	f8a7 c000 	strh.w	ip, [r7]
438df8fa:	8823      	ldrh	r3, [r4, #0]
438df8fc:	88e5      	ldrh	r5, [r4, #6]
438df8fe:	18cc      	adds	r4, r1, r3
438df900:	f8a6 2052 	strh.w	r2, [r6, #82]	@ 0x52
438df904:	18aa      	adds	r2, r5, r2
438df906:	8073      	strh	r3, [r6, #2]
438df908:	b2a4      	uxth	r4, r4
438df90a:	f8a6 507a 	strh.w	r5, [r6, #122]	@ 0x7a
438df90e:	18a2      	adds	r2, r4, r2
438df910:	f8a6 20a2 	strh.w	r2, [r6, #162]	@ 0xa2
438df914:	f8bd 2006 	ldrh.w	r2, [sp, #6]
438df918:	f8a6 507c 	strh.w	r5, [r6, #124]	@ 0x7c
438df91c:	18a0      	adds	r0, r4, r2
438df91e:	8571      	strh	r1, [r6, #42]	@ 0x2a
438df920:	f8a6 2054 	strh.w	r2, [r6, #84]	@ 0x54
438df924:	b280      	uxth	r0, r0
438df926:	f8a6 2056 	strh.w	r2, [r6, #86]	@ 0x56
438df92a:	f8bd 2002 	ldrh.w	r2, [sp, #2]
438df92e:	1945      	adds	r5, r0, r5
438df930:	f8a6 50a4 	strh.w	r5, [r6, #164]	@ 0xa4
438df934:	f8bd 5004 	ldrh.w	r5, [sp, #4]
438df938:	f8a6 2058 	strh.w	r2, [r6, #88]	@ 0x58
438df93c:	1940      	adds	r0, r0, r5
438df93e:	f8a6 205a 	strh.w	r2, [r6, #90]	@ 0x5a
438df942:	f8a6 00a6 	strh.w	r0, [r6, #166]	@ 0xa6
438df946:	18a0      	adds	r0, r4, r2
438df948:	88fa      	ldrh	r2, [r7, #6]
438df94a:	b280      	uxth	r0, r0
438df94c:	80b3      	strh	r3, [r6, #4]
438df94e:	85b1      	strh	r1, [r6, #44]	@ 0x2c
438df950:	80f3      	strh	r3, [r6, #6]
438df952:	85f1      	strh	r1, [r6, #46]	@ 0x2e
438df954:	f8a6 507e 	strh.w	r5, [r6, #126]	@ 0x7e
438df958:	8133      	strh	r3, [r6, #8]
438df95a:	8631      	strh	r1, [r6, #48]	@ 0x30
438df95c:	f8a6 5080 	strh.w	r5, [r6, #128]	@ 0x80
438df960:	1945      	adds	r5, r0, r5
438df962:	8173      	strh	r3, [r6, #10]
438df964:	1880      	adds	r0, r0, r2
438df966:	8671      	strh	r1, [r6, #50]	@ 0x32
438df968:	f8a6 50a8 	strh.w	r5, [r6, #168]	@ 0xa8
438df96c:	f8a6 2082 	strh.w	r2, [r6, #130]	@ 0x82
438df970:	86b1      	strh	r1, [r6, #52]	@ 0x34
438df972:	88b9      	ldrh	r1, [r7, #4]
438df974:	f8a6 00aa 	strh.w	r0, [r6, #170]	@ 0xaa
438df978:	1888      	adds	r0, r1, r2
438df97a:	81b3      	strh	r3, [r6, #12]
438df97c:	1824      	adds	r4, r4, r0
438df97e:	8878      	ldrh	r0, [r7, #2]
438df980:	f8a6 2084 	strh.w	r2, [r6, #132]	@ 0x84
438df984:	81f3      	strh	r3, [r6, #14]
438df986:	18d3      	adds	r3, r2, r3
438df988:	f8a6 2086 	strh.w	r2, [r6, #134]	@ 0x86
438df98c:	18cb      	adds	r3, r1, r3
438df98e:	f8a6 2088 	strh.w	r2, [r6, #136]	@ 0x88
438df992:	4462      	add	r2, ip
438df994:	f8a6 105c 	strh.w	r1, [r6, #92]	@ 0x5c
438df998:	18c3      	adds	r3, r0, r3
438df99a:	f8a6 105e 	strh.w	r1, [r6, #94]	@ 0x5e
438df99e:	f8a6 1060 	strh.w	r1, [r6, #96]	@ 0x60
438df9a2:	1889      	adds	r1, r1, r2
438df9a4:	86f0      	strh	r0, [r6, #54]	@ 0x36
438df9a6:	f8a6 30ae 	strh.w	r3, [r6, #174]	@ 0xae
438df9aa:	2308      	movs	r3, #8
438df9ac:	8730      	strh	r0, [r6, #56]	@ 0x38
438df9ae:	1840      	adds	r0, r0, r1
438df9b0:	f8a6 40ac 	strh.w	r4, [r6, #172]	@ 0xac
438df9b4:	f8a6 c010 	strh.w	ip, [r6, #16]
438df9b8:	f8a6 00b0 	strh.w	r0, [r6, #176]	@ 0xb0
438df9bc:	7033      	strb	r3, [r6, #0]
438df9be:	3301      	adds	r3, #1
438df9c0:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438df9c4:	8272      	strh	r2, [r6, #18]
438df9c6:	8772      	strh	r2, [r6, #58]	@ 0x3a
438df9c8:	f8a6 2062 	strh.w	r2, [r6, #98]	@ 0x62
438df9cc:	f8a6 208a 	strh.w	r2, [r6, #138]	@ 0x8a
438df9d0:	f8a6 20b2 	strh.w	r2, [r6, #178]	@ 0xb2
438df9d4:	3602      	adds	r6, #2
438df9d6:	2b14      	cmp	r3, #20
438df9d8:	d1f1      	bne.n	0x438df9be
438df9da:	bdfe      	pop	{r1, r2, r3, r4, r5, r6, r7, pc}
438df9dc:	f62e 0073 			@ <UNDEFINED> instruction: 0xf62e0073
438df9e0:	619c      	str	r4, [r3, #24]
438df9e2:	0000      	movs	r0, r0
438df9e4:	e92d 41ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
438df9e8:	4608      	mov	r0, r1
438df9ea:	4688      	mov	r8, r1
438df9ec:	4614      	mov	r4, r2
438df9ee:	461f      	mov	r7, r3
438df9f0:	f44f 5290 	mov.w	r2, #4608	@ 0x1200
438df9f4:	f44f 53a0 	mov.w	r3, #5120	@ 0x1400
438df9f8:	f8ad 200e 	strh.w	r2, [sp, #14]
438df9fc:	f8ad 300c 	strh.w	r3, [sp, #12]
438dfa00:	f44f 52c0 	mov.w	r2, #6144	@ 0x1800
438dfa04:	9e0a      	ldr	r6, [sp, #40]	@ 0x28
438dfa06:	f8ad 200a 	strh.w	r2, [sp, #10]
438dfa0a:	f7ff fc19 	bl	0x438df240
438dfa0e:	f8b8 34de 	ldrh.w	r3, [r8, #1246]	@ 0x4de
438dfa12:	4d53      	ldr	r5, [pc, #332]	@ (0x438dfb60)  ; =0x73f4c8 (signed 7599304)
438dfa14:	f8ad 3006 	strh.w	r3, [sp, #6]
438dfa18:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438dfa1a:	4b52      	ldr	r3, [pc, #328]	@ (0x438dfb64)  ; =0x16b8 (signed 5816)
438dfa1c:	f8ad 0008 	strh.w	r0, [sp, #8]
438dfa20:	58ed      	ldr	r5, [r5, r3]
438dfa22:	8beb      	ldrh	r3, [r5, #30]
438dfa24:	b133      	cbz	r3, 0x438dfa34
438dfa26:	4640      	mov	r0, r8
438dfa28:	f229 fd3c 	bl	0x43b094a4
438dfa2c:	b110      	cbz	r0, 0x438dfa34
438dfa2e:	8bed      	ldrh	r5, [r5, #30]
438dfa30:	f8ad 500a 	strh.w	r5, [sp, #10]
438dfa34:	8821      	ldrh	r1, [r4, #0]
438dfa36:	f10d 020e 	add.w	r2, sp, #14
438dfa3a:	8838      	ldrh	r0, [r7, #0]
438dfa3c:	f20c f9f9 	bl	0x43aebe32
438dfa40:	88a1      	ldrh	r1, [r4, #4]
438dfa42:	88b8      	ldrh	r0, [r7, #4]
438dfa44:	aa02      	add	r2, sp, #8
438dfa46:	f20c f9f4 	bl	0x43aebe32
438dfa4a:	8821      	ldrh	r1, [r4, #0]
438dfa4c:	8838      	ldrh	r0, [r7, #0]
438dfa4e:	aa03      	add	r2, sp, #12
438dfa50:	f20c f9ef 	bl	0x43aebe32
438dfa54:	8821      	ldrh	r1, [r4, #0]
438dfa56:	8838      	ldrh	r0, [r7, #0]
438dfa58:	f10d 020a 	add.w	r2, sp, #10
438dfa5c:	f20c f9e9 	bl	0x43aebe32
438dfa60:	88e1      	ldrh	r1, [r4, #6]
438dfa62:	88f8      	ldrh	r0, [r7, #6]
438dfa64:	f10d 0206 	add.w	r2, sp, #6
438dfa68:	f20c f9e3 	bl	0x43aebe32
438dfa6c:	8820      	ldrh	r0, [r4, #0]
438dfa6e:	8863      	ldrh	r3, [r4, #2]
438dfa70:	88a1      	ldrh	r1, [r4, #4]
438dfa72:	88e2      	ldrh	r2, [r4, #6]
438dfa74:	8070      	strh	r0, [r6, #2]
438dfa76:	1818      	adds	r0, r3, r0
438dfa78:	1808      	adds	r0, r1, r0
438dfa7a:	f8a6 1052 	strh.w	r1, [r6, #82]	@ 0x52
438dfa7e:	1810      	adds	r0, r2, r0
438dfa80:	f8a6 00a2 	strh.w	r0, [r6, #162]	@ 0xa2
438dfa84:	f8bd 000e 	ldrh.w	r0, [sp, #14]
438dfa88:	f8a6 1054 	strh.w	r1, [r6, #84]	@ 0x54
438dfa8c:	1851      	adds	r1, r2, r1
438dfa8e:	18c4      	adds	r4, r0, r3
438dfa90:	f8a6 207a 	strh.w	r2, [r6, #122]	@ 0x7a
438dfa94:	80b0      	strh	r0, [r6, #4]
438dfa96:	b2a4      	uxth	r4, r4
438dfa98:	80f0      	strh	r0, [r6, #6]
438dfa9a:	1861      	adds	r1, r4, r1
438dfa9c:	f8a6 10a4 	strh.w	r1, [r6, #164]	@ 0xa4
438dfaa0:	f8bd 1008 	ldrh.w	r1, [sp, #8]
438dfaa4:	f8a6 207c 	strh.w	r2, [r6, #124]	@ 0x7c
438dfaa8:	1888      	adds	r0, r1, r2
438dfaaa:	f8a6 207e 	strh.w	r2, [r6, #126]	@ 0x7e
438dfaae:	1824      	adds	r4, r4, r0
438dfab0:	f8bd 000c 	ldrh.w	r0, [sp, #12]
438dfab4:	f8a6 40a6 	strh.w	r4, [r6, #166]	@ 0xa6
438dfab8:	18cc      	adds	r4, r1, r3
438dfaba:	1904      	adds	r4, r0, r4
438dfabc:	f8a6 2080 	strh.w	r2, [r6, #128]	@ 0x80
438dfac0:	8130      	strh	r0, [r6, #8]
438dfac2:	b2a4      	uxth	r4, r4
438dfac4:	8170      	strh	r0, [r6, #10]
438dfac6:	18a2      	adds	r2, r4, r2
438dfac8:	f8bd 000a 	ldrh.w	r0, [sp, #10]
438dfacc:	f8a6 20a8 	strh.w	r2, [r6, #168]	@ 0xa8
438dfad0:	88fa      	ldrh	r2, [r7, #6]
438dfad2:	8573      	strh	r3, [r6, #42]	@ 0x2a
438dfad4:	85b3      	strh	r3, [r6, #44]	@ 0x2c
438dfad6:	18a4      	adds	r4, r4, r2
438dfad8:	85f3      	strh	r3, [r6, #46]	@ 0x2e
438dfada:	f8a6 1056 	strh.w	r1, [r6, #86]	@ 0x56
438dfade:	8633      	strh	r3, [r6, #48]	@ 0x30
438dfae0:	f8a6 1058 	strh.w	r1, [r6, #88]	@ 0x58
438dfae4:	8673      	strh	r3, [r6, #50]	@ 0x32
438dfae6:	f8a6 105a 	strh.w	r1, [r6, #90]	@ 0x5a
438dfaea:	f8a6 2082 	strh.w	r2, [r6, #130]	@ 0x82
438dfaee:	f8a6 40aa 	strh.w	r4, [r6, #170]	@ 0xaa
438dfaf2:	81b0      	strh	r0, [r6, #12]
438dfaf4:	88b9      	ldrh	r1, [r7, #4]
438dfaf6:	86b3      	strh	r3, [r6, #52]	@ 0x34
438dfaf8:	18d3      	adds	r3, r2, r3
438dfafa:	18c3      	adds	r3, r0, r3
438dfafc:	81f0      	strh	r0, [r6, #14]
438dfafe:	18cb      	adds	r3, r1, r3
438dfb00:	1880      	adds	r0, r0, r2
438dfb02:	f8a6 30ac 	strh.w	r3, [r6, #172]	@ 0xac
438dfb06:	1808      	adds	r0, r1, r0
438dfb08:	887b      	ldrh	r3, [r7, #2]
438dfb0a:	f8a6 2084 	strh.w	r2, [r6, #132]	@ 0x84
438dfb0e:	1818      	adds	r0, r3, r0
438dfb10:	f8a6 00ae 	strh.w	r0, [r6, #174]	@ 0xae
438dfb14:	8838      	ldrh	r0, [r7, #0]
438dfb16:	f8a6 2086 	strh.w	r2, [r6, #134]	@ 0x86
438dfb1a:	f8a6 2088 	strh.w	r2, [r6, #136]	@ 0x88
438dfb1e:	188a      	adds	r2, r1, r2
438dfb20:	86f3      	strh	r3, [r6, #54]	@ 0x36
438dfb22:	8733      	strh	r3, [r6, #56]	@ 0x38
438dfb24:	189b      	adds	r3, r3, r2
438dfb26:	8230      	strh	r0, [r6, #16]
438dfb28:	18c0      	adds	r0, r0, r3
438dfb2a:	f8a6 105c 	strh.w	r1, [r6, #92]	@ 0x5c
438dfb2e:	2308      	movs	r3, #8
438dfb30:	f8a6 105e 	strh.w	r1, [r6, #94]	@ 0x5e
438dfb34:	f8a6 1060 	strh.w	r1, [r6, #96]	@ 0x60
438dfb38:	f8a6 00b0 	strh.w	r0, [r6, #176]	@ 0xb0
438dfb3c:	7033      	strb	r3, [r6, #0]
438dfb3e:	3301      	adds	r3, #1
438dfb40:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438dfb44:	8272      	strh	r2, [r6, #18]
438dfb46:	8772      	strh	r2, [r6, #58]	@ 0x3a
438dfb48:	f8a6 2062 	strh.w	r2, [r6, #98]	@ 0x62
438dfb4c:	f8a6 208a 	strh.w	r2, [r6, #138]	@ 0x8a
438dfb50:	f8a6 20b2 	strh.w	r2, [r6, #178]	@ 0xb2
438dfb54:	3602      	adds	r6, #2
438dfb56:	2b14      	cmp	r3, #20
438dfb58:	d1f1      	bne.n	0x438dfb3e
438dfb5a:	e8bd 81ff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, pc}
438dfb5e:	bf00      	nop
438dfb60:	f4c8 0073 			@ <UNDEFINED> instruction: 0xf4c80073
438dfb64:	16b8      	asrs	r0, r7, #26
438dfb66:	0000      	movs	r0, r0
438dfb68:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
438dfb6c:	b085      	sub	sp, #20
438dfb6e:	4608      	mov	r0, r1
438dfb70:	461f      	mov	r7, r3
438dfb72:	4688      	mov	r8, r1
438dfb74:	f44f 53a0 	mov.w	r3, #5120	@ 0x1400
438dfb78:	4614      	mov	r4, r2
438dfb7a:	f8ad 300c 	strh.w	r3, [sp, #12]
438dfb7e:	f44f 5290 	mov.w	r2, #4608	@ 0x1200
438dfb82:	f8ad 300a 	strh.w	r3, [sp, #10]
438dfb86:	f8ad 200e 	strh.w	r2, [sp, #14]
438dfb8a:	f44f 52c0 	mov.w	r2, #6144	@ 0x1800
438dfb8e:	9e0c      	ldr	r6, [sp, #48]	@ 0x30
438dfb90:	f8ad 2008 	strh.w	r2, [sp, #8]
438dfb94:	f7ff fb54 	bl	0x438df240
438dfb98:	88fb      	ldrh	r3, [r7, #6]
438dfb9a:	4d69      	ldr	r5, [pc, #420]	@ (0x438dfd40)  ; =0x73f340 (signed 7598912)
438dfb9c:	f8ad 3004 	strh.w	r3, [sp, #4]
438dfba0:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438dfba2:	4b68      	ldr	r3, [pc, #416]	@ (0x438dfd44)  ; =0x16b8 (signed 5816)
438dfba4:	f8ad 0006 	strh.w	r0, [sp, #6]
438dfba8:	f855 9003 	ldr.w	r9, [r5, r3]
438dfbac:	f8b9 301e 	ldrh.w	r3, [r9, #30]
438dfbb0:	b13b      	cbz	r3, 0x438dfbc2
438dfbb2:	4640      	mov	r0, r8
438dfbb4:	f229 fc76 	bl	0x43b094a4
438dfbb8:	b118      	cbz	r0, 0x438dfbc2
438dfbba:	f8b9 901e 	ldrh.w	r9, [r9, #30]
438dfbbe:	f8ad 9008 	strh.w	r9, [sp, #8]
438dfbc2:	f8b8 86a4 	ldrh.w	r8, [r8, #1700]	@ 0x6a4
438dfbc6:	4b60      	ldr	r3, [pc, #384]	@ (0x438dfd48)  ; =0x5f74 (signed 24436)
438dfbc8:	f8ad 800a 	strh.w	r8, [sp, #10]
438dfbcc:	58eb      	ldr	r3, [r5, r3]
438dfbce:	f8b3 3100 	ldrh.w	r3, [r3, #256]	@ 0x100
438dfbd2:	b10b      	cbz	r3, 0x438dfbd8
438dfbd4:	f8ad 3004 	strh.w	r3, [sp, #4]
438dfbd8:	8821      	ldrh	r1, [r4, #0]
438dfbda:	f10d 020e 	add.w	r2, sp, #14
438dfbde:	8838      	ldrh	r0, [r7, #0]
438dfbe0:	f20c f927 	bl	0x43aebe32
438dfbe4:	88a1      	ldrh	r1, [r4, #4]
438dfbe6:	88b8      	ldrh	r0, [r7, #4]
438dfbe8:	f10d 0206 	add.w	r2, sp, #6
438dfbec:	f20c f921 	bl	0x43aebe32
438dfbf0:	8821      	ldrh	r1, [r4, #0]
438dfbf2:	8838      	ldrh	r0, [r7, #0]
438dfbf4:	aa03      	add	r2, sp, #12
438dfbf6:	f20c f91c 	bl	0x43aebe32
438dfbfa:	8821      	ldrh	r1, [r4, #0]
438dfbfc:	8838      	ldrh	r0, [r7, #0]
438dfbfe:	aa02      	add	r2, sp, #8
438dfc00:	f20c f917 	bl	0x43aebe32
438dfc04:	f8bd 0008 	ldrh.w	r0, [sp, #8]
438dfc08:	f8bd 100c 	ldrh.w	r1, [sp, #12]
438dfc0c:	f10d 020a 	add.w	r2, sp, #10
438dfc10:	f20c f90f 	bl	0x43aebe32
438dfc14:	88e1      	ldrh	r1, [r4, #6]
438dfc16:	88f8      	ldrh	r0, [r7, #6]
438dfc18:	aa01      	add	r2, sp, #4
438dfc1a:	f20c f90a 	bl	0x43aebe32
438dfc1e:	8820      	ldrh	r0, [r4, #0]
438dfc20:	8863      	ldrh	r3, [r4, #2]
438dfc22:	88a2      	ldrh	r2, [r4, #4]
438dfc24:	88e1      	ldrh	r1, [r4, #6]
438dfc26:	8070      	strh	r0, [r6, #2]
438dfc28:	1818      	adds	r0, r3, r0
438dfc2a:	1810      	adds	r0, r2, r0
438dfc2c:	f8a6 2052 	strh.w	r2, [r6, #82]	@ 0x52
438dfc30:	1808      	adds	r0, r1, r0
438dfc32:	f8a6 00a2 	strh.w	r0, [r6, #162]	@ 0xa2
438dfc36:	f8bd 000e 	ldrh.w	r0, [sp, #14]
438dfc3a:	f8a6 2054 	strh.w	r2, [r6, #84]	@ 0x54
438dfc3e:	188a      	adds	r2, r1, r2
438dfc40:	18c4      	adds	r4, r0, r3
438dfc42:	f8a6 107a 	strh.w	r1, [r6, #122]	@ 0x7a
438dfc46:	80b0      	strh	r0, [r6, #4]
438dfc48:	b2a4      	uxth	r4, r4
438dfc4a:	80f0      	strh	r0, [r6, #6]
438dfc4c:	18a2      	adds	r2, r4, r2
438dfc4e:	f8a6 20a4 	strh.w	r2, [r6, #164]	@ 0xa4
438dfc52:	f8bd 2006 	ldrh.w	r2, [sp, #6]
438dfc56:	f8a6 107c 	strh.w	r1, [r6, #124]	@ 0x7c
438dfc5a:	1850      	adds	r0, r2, r1
438dfc5c:	f8a6 107e 	strh.w	r1, [r6, #126]	@ 0x7e
438dfc60:	1824      	adds	r4, r4, r0
438dfc62:	f8bd 000c 	ldrh.w	r0, [sp, #12]
438dfc66:	f8a6 40a6 	strh.w	r4, [r6, #166]	@ 0xa6
438dfc6a:	18d4      	adds	r4, r2, r3
438dfc6c:	1904      	adds	r4, r0, r4
438dfc6e:	f8a6 1080 	strh.w	r1, [r6, #128]	@ 0x80
438dfc72:	8130      	strh	r0, [r6, #8]
438dfc74:	b2a4      	uxth	r4, r4
438dfc76:	8170      	strh	r0, [r6, #10]
438dfc78:	1861      	adds	r1, r4, r1
438dfc7a:	f8a6 10a8 	strh.w	r1, [r6, #168]	@ 0xa8
438dfc7e:	f8bd 100a 	ldrh.w	r1, [sp, #10]
438dfc82:	f8bd 0004 	ldrh.w	r0, [sp, #4]
438dfc86:	18cd      	adds	r5, r1, r3
438dfc88:	8573      	strh	r3, [r6, #42]	@ 0x2a
438dfc8a:	1824      	adds	r4, r4, r0
438dfc8c:	f8a6 40aa 	strh.w	r4, [r6, #170]	@ 0xaa
438dfc90:	b2ad      	uxth	r5, r5
438dfc92:	85b3      	strh	r3, [r6, #44]	@ 0x2c
438dfc94:	18ac      	adds	r4, r5, r2
438dfc96:	85f3      	strh	r3, [r6, #46]	@ 0x2e
438dfc98:	f8a6 2056 	strh.w	r2, [r6, #86]	@ 0x56
438dfc9c:	8633      	strh	r3, [r6, #48]	@ 0x30
438dfc9e:	b2a4      	uxth	r4, r4
438dfca0:	f8a6 2058 	strh.w	r2, [r6, #88]	@ 0x58
438dfca4:	8673      	strh	r3, [r6, #50]	@ 0x32
438dfca6:	f8a6 205a 	strh.w	r2, [r6, #90]	@ 0x5a
438dfcaa:	f8a6 0082 	strh.w	r0, [r6, #130]	@ 0x82
438dfcae:	81b1      	strh	r1, [r6, #12]
438dfcb0:	f8a6 205c 	strh.w	r2, [r6, #92]	@ 0x5c
438dfcb4:	f8a6 205e 	strh.w	r2, [r6, #94]	@ 0x5e
438dfcb8:	88fa      	ldrh	r2, [r7, #6]
438dfcba:	86b3      	strh	r3, [r6, #52]	@ 0x34
438dfcbc:	86f3      	strh	r3, [r6, #54]	@ 0x36
438dfcbe:	8733      	strh	r3, [r6, #56]	@ 0x38
438dfcc0:	88bb      	ldrh	r3, [r7, #4]
438dfcc2:	f8a6 0084 	strh.w	r0, [r6, #132]	@ 0x84
438dfcc6:	1820      	adds	r0, r4, r0
438dfcc8:	81f1      	strh	r1, [r6, #14]
438dfcca:	18a4      	adds	r4, r4, r2
438dfccc:	f8a6 00ac 	strh.w	r0, [r6, #172]	@ 0xac
438dfcd0:	8231      	strh	r1, [r6, #16]
438dfcd2:	8878      	ldrh	r0, [r7, #2]
438dfcd4:	8271      	strh	r1, [r6, #18]
438dfcd6:	1851      	adds	r1, r2, r1
438dfcd8:	1859      	adds	r1, r3, r1
438dfcda:	f8a6 40ae 	strh.w	r4, [r6, #174]	@ 0xae
438dfcde:	1841      	adds	r1, r0, r1
438dfce0:	189c      	adds	r4, r3, r2
438dfce2:	f8a6 10b2 	strh.w	r1, [r6, #178]	@ 0xb2
438dfce6:	8839      	ldrh	r1, [r7, #0]
438dfce8:	b2a4      	uxth	r4, r4
438dfcea:	8770      	strh	r0, [r6, #58]	@ 0x3a
438dfcec:	1965      	adds	r5, r4, r5
438dfcee:	87b0      	strh	r0, [r6, #60]	@ 0x3c
438dfcf0:	1808      	adds	r0, r1, r0
438dfcf2:	f8a6 3060 	strh.w	r3, [r6, #96]	@ 0x60
438dfcf6:	1824      	adds	r4, r4, r0
438dfcf8:	f8a6 3062 	strh.w	r3, [r6, #98]	@ 0x62
438dfcfc:	f8a6 3064 	strh.w	r3, [r6, #100]	@ 0x64
438dfd00:	230a      	movs	r3, #10
438dfd02:	f8a6 2086 	strh.w	r2, [r6, #134]	@ 0x86
438dfd06:	f8a6 2088 	strh.w	r2, [r6, #136]	@ 0x88
438dfd0a:	f8a6 50b0 	strh.w	r5, [r6, #176]	@ 0xb0
438dfd0e:	f8a6 208a 	strh.w	r2, [r6, #138]	@ 0x8a
438dfd12:	82b1      	strh	r1, [r6, #20]
438dfd14:	f8a6 208c 	strh.w	r2, [r6, #140]	@ 0x8c
438dfd18:	f8a6 40b4 	strh.w	r4, [r6, #180]	@ 0xb4
438dfd1c:	7033      	strb	r3, [r6, #0]
438dfd1e:	3301      	adds	r3, #1
438dfd20:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438dfd24:	82f2      	strh	r2, [r6, #22]
438dfd26:	87f2      	strh	r2, [r6, #62]	@ 0x3e
438dfd28:	f8a6 2066 	strh.w	r2, [r6, #102]	@ 0x66
438dfd2c:	f8a6 208e 	strh.w	r2, [r6, #142]	@ 0x8e
438dfd30:	f8a6 20b6 	strh.w	r2, [r6, #182]	@ 0xb6
438dfd34:	3602      	adds	r6, #2
438dfd36:	2b14      	cmp	r3, #20
438dfd38:	d1f1      	bne.n	0x438dfd1e
438dfd3a:	b005      	add	sp, #20
438dfd3c:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
438dfd40:	f340 0073 			@ <UNDEFINED> instruction: 0xf3400073
438dfd44:	16b8      	asrs	r0, r7, #26
438dfd46:	0000      	movs	r0, r0
438dfd48:	5f74      	ldrsh	r4, [r6, r5]
438dfd4a:	0000      	movs	r0, r0
438dfd4c:	e92d 41ff 	stmdb	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, lr}
438dfd50:	4608      	mov	r0, r1
438dfd52:	4688      	mov	r8, r1
438dfd54:	4614      	mov	r4, r2
438dfd56:	461f      	mov	r7, r3
438dfd58:	f44f 5290 	mov.w	r2, #4608	@ 0x1200
438dfd5c:	f44f 53a0 	mov.w	r3, #5120	@ 0x1400
438dfd60:	f8ad 200e 	strh.w	r2, [sp, #14]
438dfd64:	f8ad 300c 	strh.w	r3, [sp, #12]
438dfd68:	f44f 52c0 	mov.w	r2, #6144	@ 0x1800
438dfd6c:	9e0a      	ldr	r6, [sp, #40]	@ 0x28
438dfd6e:	f8ad 200a 	strh.w	r2, [sp, #10]
438dfd72:	f7ff fa65 	bl	0x438df240
438dfd76:	f8b8 34de 	ldrh.w	r3, [r8, #1246]	@ 0x4de
438dfd7a:	4d5e      	ldr	r5, [pc, #376]	@ (0x438dfef4)  ; =0x73f160 (signed 7598432)
438dfd7c:	f8ad 3006 	strh.w	r3, [sp, #6]
438dfd80:	447d      	add	r5, pc  ; -> VA 0x4401eee4 [0x00000001, 0x00000000]
438dfd82:	4b5d      	ldr	r3, [pc, #372]	@ (0x438dfef8)  ; =0x5f74 (signed 24436)
438dfd84:	f8ad 0008 	strh.w	r0, [sp, #8]
438dfd88:	58eb      	ldr	r3, [r5, r3]
438dfd8a:	f8b3 3100 	ldrh.w	r3, [r3, #256]	@ 0x100
438dfd8e:	f8ad 3004 	strh.w	r3, [sp, #4]
438dfd92:	4b5a      	ldr	r3, [pc, #360]	@ (0x438dfefc)  ; =0x16b8 (signed 5816)
438dfd94:	58ed      	ldr	r5, [r5, r3]
438dfd96:	8beb      	ldrh	r3, [r5, #30]
438dfd98:	b133      	cbz	r3, 0x438dfda8
438dfd9a:	4640      	mov	r0, r8
438dfd9c:	f229 fb82 	bl	0x43b094a4
438dfda0:	b110      	cbz	r0, 0x438dfda8
438dfda2:	8bed      	ldrh	r5, [r5, #30]
438dfda4:	f8ad 500a 	strh.w	r5, [sp, #10]
438dfda8:	8821      	ldrh	r1, [r4, #0]
438dfdaa:	f10d 020e 	add.w	r2, sp, #14
438dfdae:	8838      	ldrh	r0, [r7, #0]
438dfdb0:	f20c f83f 	bl	0x43aebe32
438dfdb4:	88a1      	ldrh	r1, [r4, #4]
438dfdb6:	88b8      	ldrh	r0, [r7, #4]
438dfdb8:	aa02      	add	r2, sp, #8
438dfdba:	f20c f83a 	bl	0x43aebe32
438dfdbe:	8821      	ldrh	r1, [r4, #0]
438dfdc0:	8838      	ldrh	r0, [r7, #0]
438dfdc2:	aa03      	add	r2, sp, #12
438dfdc4:	f20c f835 	bl	0x43aebe32
438dfdc8:	8821      	ldrh	r1, [r4, #0]
438dfdca:	8838      	ldrh	r0, [r7, #0]
438dfdcc:	f10d 020a 	add.w	r2, sp, #10
438dfdd0:	f20c f82f 	bl	0x43aebe32
438dfdd4:	88e1      	ldrh	r1, [r4, #6]
438dfdd6:	88f8      	ldrh	r0, [r7, #6]
438dfdd8:	f10d 0206 	add.w	r2, sp, #6
438dfddc:	f20c f829 	bl	0x43aebe32
438dfde0:	88e1      	ldrh	r1, [r4, #6]
438dfde2:	88f8      	ldrh	r0, [r7, #6]
438dfde4:	aa01      	add	r2, sp, #4
438dfde6:	f20c f824 	bl	0x43aebe32
438dfdea:	8820      	ldrh	r0, [r4, #0]
438dfdec:	8863      	ldrh	r3, [r4, #2]
438dfdee:	88a2      	ldrh	r2, [r4, #4]
438dfdf0:	88e1      	ldrh	r1, [r4, #6]
438dfdf2:	8070      	strh	r0, [r6, #2]
438dfdf4:	1818      	adds	r0, r3, r0
438dfdf6:	1810      	adds	r0, r2, r0
438dfdf8:	f8a6 2052 	strh.w	r2, [r6, #82]	@ 0x52
438dfdfc:	1808      	adds	r0, r1, r0
438dfdfe:	f8a6 00a2 	strh.w	r0, [r6, #162]	@ 0xa2
438dfe02:	f8bd 000e 	ldrh.w	r0, [sp, #14]
438dfe06:	f8a6 2054 	strh.w	r2, [r6, #84]	@ 0x54
438dfe0a:	188a      	adds	r2, r1, r2
438dfe0c:	18c4      	adds	r4, r0, r3
438dfe0e:	f8a6 107a 	strh.w	r1, [r6, #122]	@ 0x7a
438dfe12:	f8a6 107c 	strh.w	r1, [r6, #124]	@ 0x7c
438dfe16:	b2a4      	uxth	r4, r4
438dfe18:	f8a6 107e 	strh.w	r1, [r6, #126]	@ 0x7e
438dfe1c:	18a2      	adds	r2, r4, r2
438dfe1e:	f8a6 20a4 	strh.w	r2, [r6, #164]	@ 0xa4
438dfe22:	f8bd 2008 	ldrh.w	r2, [sp, #8]
438dfe26:	80b0      	strh	r0, [r6, #4]
438dfe28:	18a4      	adds	r4, r4, r2
438dfe2a:	80f0      	strh	r0, [r6, #6]
438dfe2c:	8130      	strh	r0, [r6, #8]
438dfe2e:	b2a4      	uxth	r4, r4
438dfe30:	f8bd 000c 	ldrh.w	r0, [sp, #12]
438dfe34:	1861      	adds	r1, r4, r1
438dfe36:	f8a6 10a6 	strh.w	r1, [r6, #166]	@ 0xa6
438dfe3a:	f8bd 1004 	ldrh.w	r1, [sp, #4]
438dfe3e:	8573      	strh	r3, [r6, #42]	@ 0x2a
438dfe40:	1864      	adds	r4, r4, r1
438dfe42:	f8a6 40a8 	strh.w	r4, [r6, #168]	@ 0xa8
438dfe46:	18d4      	adds	r4, r2, r3
438dfe48:	85b3      	strh	r3, [r6, #44]	@ 0x2c
438dfe4a:	1904      	adds	r4, r0, r4
438dfe4c:	85f3      	strh	r3, [r6, #46]	@ 0x2e
438dfe4e:	f8a6 2056 	strh.w	r2, [r6, #86]	@ 0x56
438dfe52:	b2a4      	uxth	r4, r4
438dfe54:	8633      	strh	r3, [r6, #48]	@ 0x30
438dfe56:	f8a6 2058 	strh.w	r2, [r6, #88]	@ 0x58
438dfe5a:	f8a6 1080 	strh.w	r1, [r6, #128]	@ 0x80
438dfe5e:	8170      	strh	r0, [r6, #10]
438dfe60:	8673      	strh	r3, [r6, #50]	@ 0x32
438dfe62:	f8a6 205a 	strh.w	r2, [r6, #90]	@ 0x5a
438dfe66:	f8a6 1082 	strh.w	r1, [r6, #130]	@ 0x82
438dfe6a:	1861      	adds	r1, r4, r1
438dfe6c:	f8a6 10aa 	strh.w	r1, [r6, #170]	@ 0xaa
438dfe70:	81b0      	strh	r0, [r6, #12]
438dfe72:	f8a6 205c 	strh.w	r2, [r6, #92]	@ 0x5c
438dfe76:	88fa      	ldrh	r2, [r7, #6]
438dfe78:	f8bd 000a 	ldrh.w	r0, [sp, #10]
438dfe7c:	88b9      	ldrh	r1, [r7, #4]
438dfe7e:	18a4      	adds	r4, r4, r2
438dfe80:	86b3      	strh	r3, [r6, #52]	@ 0x34
438dfe82:	86f3      	strh	r3, [r6, #54]	@ 0x36
438dfe84:	18d3      	adds	r3, r2, r3
438dfe86:	18c3      	adds	r3, r0, r3
438dfe88:	81f0      	strh	r0, [r6, #14]
438dfe8a:	18cb      	adds	r3, r1, r3
438dfe8c:	8230      	strh	r0, [r6, #16]
438dfe8e:	f8a6 30ae 	strh.w	r3, [r6, #174]	@ 0xae
438dfe92:	1880      	adds	r0, r0, r2
438dfe94:	887b      	ldrh	r3, [r7, #2]
438dfe96:	1808      	adds	r0, r1, r0
438dfe98:	f8a6 2084 	strh.w	r2, [r6, #132]	@ 0x84
438dfe9c:	1818      	adds	r0, r3, r0
438dfe9e:	f8a6 00b0 	strh.w	r0, [r6, #176]	@ 0xb0
438dfea2:	8838      	ldrh	r0, [r7, #0]
438dfea4:	f8a6 2086 	strh.w	r2, [r6, #134]	@ 0x86
438dfea8:	f8a6 2088 	strh.w	r2, [r6, #136]	@ 0x88
438dfeac:	f8a6 208a 	strh.w	r2, [r6, #138]	@ 0x8a
438dfeb0:	188a      	adds	r2, r1, r2
438dfeb2:	8733      	strh	r3, [r6, #56]	@ 0x38
438dfeb4:	8773      	strh	r3, [r6, #58]	@ 0x3a
438dfeb6:	189b      	adds	r3, r3, r2
438dfeb8:	8270      	strh	r0, [r6, #18]
438dfeba:	18c0      	adds	r0, r0, r3
438dfebc:	f8a6 40ac 	strh.w	r4, [r6, #172]	@ 0xac
438dfec0:	2309      	movs	r3, #9
438dfec2:	f8a6 105e 	strh.w	r1, [r6, #94]	@ 0x5e
438dfec6:	f8a6 1060 	strh.w	r1, [r6, #96]	@ 0x60
438dfeca:	f8a6 1062 	strh.w	r1, [r6, #98]	@ 0x62
438dfece:	f8a6 00b2 	strh.w	r0, [r6, #178]	@ 0xb2
438dfed2:	7033      	strb	r3, [r6, #0]
438dfed4:	3301      	adds	r3, #1
438dfed6:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438dfeda:	82b2      	strh	r2, [r6, #20]
438dfedc:	87b2      	strh	r2, [r6, #60]	@ 0x3c
438dfede:	f8a6 2064 	strh.w	r2, [r6, #100]	@ 0x64
438dfee2:	f8a6 208c 	strh.w	r2, [r6, #140]	@ 0x8c
438dfee6:	f8a6 20b4 	strh.w	r2, [r6, #180]	@ 0xb4
438dfeea:	3602      	adds	r6, #2
438dfeec:	2b14      	cmp	r3, #20
438dfeee:	d1f1      	bne.n	0x438dfed4
438dfef0:	e8bd 81ff 	ldmia.w	sp!, {r0, r1, r2, r3, r4, r5, r6, r7, r8, pc}
438dfef4:	f160 0073 	sbc.w	r0, r0, #115	@ 0x73
438dfef8:	5f74      	ldrsh	r4, [r6, r5]
438dfefa:	0000      	movs	r0, r0
438dfefc:	16b8      	asrs	r0, r7, #26
438dfefe:	0000      	movs	r0, r0
438dff00:	e92d 47f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, lr}
438dff04:	b086      	sub	sp, #24
438dff06:	4681      	mov	r9, r0
438dff08:	4608      	mov	r0, r1
438dff0a:	460f      	mov	r7, r1
438dff0c:	461d      	mov	r5, r3
438dff0e:	9e0e      	ldr	r6, [sp, #56]	@ 0x38
438dff10:	9c0f      	ldr	r4, [sp, #60]	@ 0x3c
438dff12:	f89d a040 	ldrb.w	sl, [sp, #64]	@ 0x40
438dff16:	f241 fd8a 	bl	0x43b21a2e
438dff1a:	f8df 8280 	ldr.w	r8, [pc, #640]	@ 0x438e019c
438dff1e:	44f8      	add	r8, pc
438dff20:	280f      	cmp	r0, #15
438dff22:	dc0b      	bgt.n	0x438dff3c
438dff24:	280e      	cmp	r0, #14
438dff26:	da13      	bge.n	0x438dff50
438dff28:	2807      	cmp	r0, #7
438dff2a:	d029      	beq.n	0x438dff80
438dff2c:	dc03      	bgt.n	0x438dff36
438dff2e:	3804      	subs	r0, #4
438dff30:	2801      	cmp	r0, #1
438dff32:	d838      	bhi.n	0x438dffa6
438dff34:	e024      	b.n	0x438dff80
438dff36:	2808      	cmp	r0, #8
438dff38:	d135      	bne.n	0x438dffa6
438dff3a:	e029      	b.n	0x438dff90
438dff3c:	282b      	cmp	r0, #43	@ 0x2b
438dff3e:	d00f      	beq.n	0x438dff60
438dff40:	dc03      	bgt.n	0x438dff4a
438dff42:	3811      	subs	r0, #17
438dff44:	2801      	cmp	r0, #1
438dff46:	d82e      	bhi.n	0x438dffa6
438dff48:	e012      	b.n	0x438dff70
438dff4a:	282c      	cmp	r0, #44	@ 0x2c
438dff4c:	d12b      	bne.n	0x438dffa6
438dff4e:	e017      	b.n	0x438dff80
438dff50:	4648      	mov	r0, r9
438dff52:	4639      	mov	r1, r7
438dff54:	462a      	mov	r2, r5
438dff56:	4633      	mov	r3, r6
438dff58:	9400      	str	r4, [sp, #0]
438dff5a:	f242 f8ad 	bl	0x43b220b8
438dff5e:	e029      	b.n	0x438dffb4
438dff60:	4648      	mov	r0, r9
438dff62:	4639      	mov	r1, r7
438dff64:	462a      	mov	r2, r5
438dff66:	4633      	mov	r3, r6
438dff68:	9400      	str	r4, [sp, #0]
438dff6a:	f7ff fc99 	bl	0x438df8a0
438dff6e:	e021      	b.n	0x438dffb4
438dff70:	4648      	mov	r0, r9
438dff72:	4639      	mov	r1, r7
438dff74:	462a      	mov	r2, r5
438dff76:	4633      	mov	r3, r6
438dff78:	9400      	str	r4, [sp, #0]
438dff7a:	f241 ffbd 	bl	0x43b21ef8
438dff7e:	e019      	b.n	0x438dffb4
438dff80:	4648      	mov	r0, r9
438dff82:	4639      	mov	r1, r7
438dff84:	462a      	mov	r2, r5
438dff86:	4633      	mov	r3, r6
438dff88:	9400      	str	r4, [sp, #0]
438dff8a:	f7ff fedf 	bl	0x438dfd4c
438dff8e:	e011      	b.n	0x438dffb4
438dff90:	f897 36a3 	ldrb.w	r3, [r7, #1699]	@ 0x6a3
438dff94:	b13b      	cbz	r3, 0x438dffa6
438dff96:	4648      	mov	r0, r9
438dff98:	4639      	mov	r1, r7
438dff9a:	462a      	mov	r2, r5
438dff9c:	4633      	mov	r3, r6
438dff9e:	9400      	str	r4, [sp, #0]
438dffa0:	f7ff fde2 	bl	0x438dfb68
438dffa4:	e006      	b.n	0x438dffb4
438dffa6:	4648      	mov	r0, r9
438dffa8:	4639      	mov	r1, r7
438dffaa:	462a      	mov	r2, r5
438dffac:	4633      	mov	r3, r6
438dffae:	9400      	str	r4, [sp, #0]
438dffb0:	f7ff fd18 	bl	0x438df9e4
438dffb4:	f1ba 0f01 	cmp.w	sl, #1
438dffb8:	f040 80ec 	bne.w	0x438e0194
438dffbc:	4638      	mov	r0, r7
438dffbe:	f44f 53a0 	mov.w	r3, #5120	@ 0x1400
438dffc2:	f44f 5290 	mov.w	r2, #4608	@ 0x1200
438dffc6:	f8ad 3014 	strh.w	r3, [sp, #20]
438dffca:	f8ad 2016 	strh.w	r2, [sp, #22]
438dffce:	f44f 52c0 	mov.w	r2, #6144	@ 0x1800
438dffd2:	f8ad 2012 	strh.w	r2, [sp, #18]
438dffd6:	f7ff f933 	bl	0x438df240
438dffda:	f8b7 34de 	ldrh.w	r3, [r7, #1246]	@ 0x4de
438dffde:	f8ad 300e 	strh.w	r3, [sp, #14]
438dffe2:	4b6f      	ldr	r3, [pc, #444]	@ (0x438e01a0)  ; =0x19b8 (signed 6584)
438dffe4:	f8ad 0010 	strh.w	r0, [sp, #16]
438dffe8:	f858 3003 	ldr.w	r3, [r8, r3]
438dffec:	f8b3 2056 	ldrh.w	r2, [r3, #86]	@ 0x56
438dfff0:	f8b3 3052 	ldrh.w	r3, [r3, #82]	@ 0x52
438dfff4:	f8ad 200c 	strh.w	r2, [sp, #12]
438dfff8:	b92b      	cbnz	r3, 0x438e0006
438dfffa:	4b6a      	ldr	r3, [pc, #424]	@ (0x438e01a4)  ; =0x619c (signed 24988)
438dfffc:	f858 3003 	ldr.w	r3, [r8, r3]
438e0000:	681b      	ldr	r3, [r3, #0]
438e0002:	f8b3 3186 	ldrh.w	r3, [r3, #390]	@ 0x186
438e0006:	f8ad 300a 	strh.w	r3, [sp, #10]
438e000a:	4b67      	ldr	r3, [pc, #412]	@ (0x438e01a8)  ; =0x16b8 (signed 5816)
438e000c:	f858 8003 	ldr.w	r8, [r8, r3]
438e0010:	f8b8 301e 	ldrh.w	r3, [r8, #30]
438e0014:	b13b      	cbz	r3, 0x438e0026
438e0016:	4638      	mov	r0, r7
438e0018:	f229 fa44 	bl	0x43b094a4
438e001c:	b118      	cbz	r0, 0x438e0026
438e001e:	f8b8 801e 	ldrh.w	r8, [r8, #30]
438e0022:	f8ad 8012 	strh.w	r8, [sp, #18]
438e0026:	8829      	ldrh	r1, [r5, #0]
438e0028:	f10d 0216 	add.w	r2, sp, #22
438e002c:	8830      	ldrh	r0, [r6, #0]
438e002e:	f20b ff00 	bl	0x43aebe32
438e0032:	88a9      	ldrh	r1, [r5, #4]
438e0034:	88b0      	ldrh	r0, [r6, #4]
438e0036:	aa04      	add	r2, sp, #16
438e0038:	f20b fefb 	bl	0x43aebe32
438e003c:	8829      	ldrh	r1, [r5, #0]
438e003e:	8830      	ldrh	r0, [r6, #0]
438e0040:	aa05      	add	r2, sp, #20
438e0042:	f20b fef6 	bl	0x43aebe32
438e0046:	8829      	ldrh	r1, [r5, #0]
438e0048:	8830      	ldrh	r0, [r6, #0]
438e004a:	f10d 0212 	add.w	r2, sp, #18
438e004e:	f20b fef0 	bl	0x43aebe32
438e0052:	88e9      	ldrh	r1, [r5, #6]
438e0054:	88f0      	ldrh	r0, [r6, #6]
438e0056:	f10d 020e 	add.w	r2, sp, #14
438e005a:	f20b feea 	bl	0x43aebe32
438e005e:	88e9      	ldrh	r1, [r5, #6]
438e0060:	88f0      	ldrh	r0, [r6, #6]
438e0062:	f10d 020a 	add.w	r2, sp, #10
438e0066:	f20b fee4 	bl	0x43aebe32
438e006a:	88a9      	ldrh	r1, [r5, #4]
438e006c:	f8bd 0010 	ldrh.w	r0, [sp, #16]
438e0070:	aa03      	add	r2, sp, #12
438e0072:	f20b fede 	bl	0x43aebe32
438e0076:	8829      	ldrh	r1, [r5, #0]
438e0078:	886b      	ldrh	r3, [r5, #2]
438e007a:	88a8      	ldrh	r0, [r5, #4]
438e007c:	88ea      	ldrh	r2, [r5, #6]
438e007e:	8061      	strh	r1, [r4, #2]
438e0080:	1859      	adds	r1, r3, r1
438e0082:	1841      	adds	r1, r0, r1
438e0084:	f8a4 0052 	strh.w	r0, [r4, #82]	@ 0x52
438e0088:	1851      	adds	r1, r2, r1
438e008a:	f8a4 10a2 	strh.w	r1, [r4, #162]	@ 0xa2
438e008e:	f8bd 1016 	ldrh.w	r1, [sp, #22]
438e0092:	f8a4 0054 	strh.w	r0, [r4, #84]	@ 0x54
438e0096:	1810      	adds	r0, r2, r0
438e0098:	18cd      	adds	r5, r1, r3
438e009a:	f8a4 207a 	strh.w	r2, [r4, #122]	@ 0x7a
438e009e:	80a1      	strh	r1, [r4, #4]
438e00a0:	b2ad      	uxth	r5, r5
438e00a2:	f8a4 207c 	strh.w	r2, [r4, #124]	@ 0x7c
438e00a6:	1828      	adds	r0, r5, r0
438e00a8:	f8a4 00a4 	strh.w	r0, [r4, #164]	@ 0xa4
438e00ac:	f8bd 000c 	ldrh.w	r0, [sp, #12]
438e00b0:	80e1      	strh	r1, [r4, #6]
438e00b2:	182f      	adds	r7, r5, r0
438e00b4:	f8a4 207e 	strh.w	r2, [r4, #126]	@ 0x7e
438e00b8:	8121      	strh	r1, [r4, #8]
438e00ba:	b2bf      	uxth	r7, r7
438e00bc:	8161      	strh	r1, [r4, #10]
438e00be:	18ba      	adds	r2, r7, r2
438e00c0:	f8bd 1010 	ldrh.w	r1, [sp, #16]
438e00c4:	f8a4 20a6 	strh.w	r2, [r4, #166]	@ 0xa6
438e00c8:	f8bd 200a 	ldrh.w	r2, [sp, #10]
438e00cc:	f8a4 0056 	strh.w	r0, [r4, #86]	@ 0x56
438e00d0:	f8a4 0058 	strh.w	r0, [r4, #88]	@ 0x58
438e00d4:	1888      	adds	r0, r1, r2
438e00d6:	182d      	adds	r5, r5, r0
438e00d8:	f8bd 0014 	ldrh.w	r0, [sp, #20]
438e00dc:	f8a4 50aa 	strh.w	r5, [r4, #170]	@ 0xaa
438e00e0:	18cd      	adds	r5, r1, r3
438e00e2:	1945      	adds	r5, r0, r5
438e00e4:	8563      	strh	r3, [r4, #42]	@ 0x2a
438e00e6:	85a3      	strh	r3, [r4, #44]	@ 0x2c
438e00e8:	18bf      	adds	r7, r7, r2
438e00ea:	b2ad      	uxth	r5, r5
438e00ec:	85e3      	strh	r3, [r4, #46]	@ 0x2e
438e00ee:	8623      	strh	r3, [r4, #48]	@ 0x30
438e00f0:	f8a4 2080 	strh.w	r2, [r4, #128]	@ 0x80
438e00f4:	8663      	strh	r3, [r4, #50]	@ 0x32
438e00f6:	f8a4 105a 	strh.w	r1, [r4, #90]	@ 0x5a
438e00fa:	f8a4 2082 	strh.w	r2, [r4, #130]	@ 0x82
438e00fe:	f8a4 70a8 	strh.w	r7, [r4, #168]	@ 0xa8
438e0102:	81a0      	strh	r0, [r4, #12]
438e0104:	f8a4 2084 	strh.w	r2, [r4, #132]	@ 0x84
438e0108:	18aa      	adds	r2, r5, r2
438e010a:	f8a4 20ac 	strh.w	r2, [r4, #172]	@ 0xac
438e010e:	88f2      	ldrh	r2, [r6, #6]
438e0110:	81e0      	strh	r0, [r4, #14]
438e0112:	f8bd 0012 	ldrh.w	r0, [sp, #18]
438e0116:	18ad      	adds	r5, r5, r2
438e0118:	86a3      	strh	r3, [r4, #52]	@ 0x34
438e011a:	f8a4 105c 	strh.w	r1, [r4, #92]	@ 0x5c
438e011e:	86e3      	strh	r3, [r4, #54]	@ 0x36
438e0120:	f8a4 105e 	strh.w	r1, [r4, #94]	@ 0x5e
438e0124:	8723      	strh	r3, [r4, #56]	@ 0x38
438e0126:	18d3      	adds	r3, r2, r3
438e0128:	88b1      	ldrh	r1, [r6, #4]
438e012a:	18c3      	adds	r3, r0, r3
438e012c:	8220      	strh	r0, [r4, #16]
438e012e:	18cb      	adds	r3, r1, r3
438e0130:	8260      	strh	r0, [r4, #18]
438e0132:	f8a4 30b0 	strh.w	r3, [r4, #176]	@ 0xb0
438e0136:	1880      	adds	r0, r0, r2
438e0138:	8873      	ldrh	r3, [r6, #2]
438e013a:	1808      	adds	r0, r1, r0
438e013c:	f8a4 2086 	strh.w	r2, [r4, #134]	@ 0x86
438e0140:	1818      	adds	r0, r3, r0
438e0142:	f8a4 00b2 	strh.w	r0, [r4, #178]	@ 0xb2
438e0146:	8830      	ldrh	r0, [r6, #0]
438e0148:	f8a4 2088 	strh.w	r2, [r4, #136]	@ 0x88
438e014c:	f8a4 208a 	strh.w	r2, [r4, #138]	@ 0x8a
438e0150:	f8a4 208c 	strh.w	r2, [r4, #140]	@ 0x8c
438e0154:	188a      	adds	r2, r1, r2
438e0156:	8763      	strh	r3, [r4, #58]	@ 0x3a
438e0158:	87a3      	strh	r3, [r4, #60]	@ 0x3c
438e015a:	189b      	adds	r3, r3, r2
438e015c:	82a0      	strh	r0, [r4, #20]
438e015e:	18c0      	adds	r0, r0, r3
438e0160:	f8a4 50ae 	strh.w	r5, [r4, #174]	@ 0xae
438e0164:	230a      	movs	r3, #10
438e0166:	f8a4 1060 	strh.w	r1, [r4, #96]	@ 0x60
438e016a:	f8a4 1062 	strh.w	r1, [r4, #98]	@ 0x62
438e016e:	f8a4 1064 	strh.w	r1, [r4, #100]	@ 0x64
438e0172:	f8a4 00b4 	strh.w	r0, [r4, #180]	@ 0xb4
438e0176:	7023      	strb	r3, [r4, #0]
438e0178:	3301      	adds	r3, #1
438e017a:	f04f 32ff 	mov.w	r2, #4294967295	@ 0xffffffff
438e017e:	82e2      	strh	r2, [r4, #22]
438e0180:	87e2      	strh	r2, [r4, #62]	@ 0x3e
438e0182:	f8a4 2066 	strh.w	r2, [r4, #102]	@ 0x66
438e0186:	f8a4 208e 	strh.w	r2, [r4, #142]	@ 0x8e
438e018a:	f8a4 20b6 	strh.w	r2, [r4, #182]	@ 0xb6
438e018e:	3402      	adds	r4, #2
438e0190:	2b14      	cmp	r3, #20
438e0192:	d1f1      	bne.n	0x438e0178
438e0194:	b006      	add	sp, #24
438e0196:	e8bd 87f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, pc}
438e019a:	bf00      	nop
438e019c:	efc2 0073 	vmvn.i32	q8, #35	@ 0x00000023
438e01a0:	19b8      	adds	r0, r7, r6
438e01a2:	0000      	movs	r0, r0
438e01a4:	619c      	str	r4, [r3, #24]
438e01a6:	0000      	movs	r0, r0
438e01a8:	16b8      	asrs	r0, r7, #26
438e01aa:	0000      	movs	r0, r0
438e01ac:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438e01b0:	460e      	mov	r6, r1
438e01b2:	b099      	sub	sp, #100	@ 0x64
438e01b4:	2100      	movs	r1, #0
438e01b6:	4605      	mov	r5, r0
438e01b8:	4614      	mov	r4, r2
438e01ba:	a811      	add	r0, sp, #68	@ 0x44
438e01bc:	220e      	movs	r2, #14
438e01be:	9307      	str	r3, [sp, #28]
438e01c0:	f8dd 8088 	ldr.w	r8, [sp, #136]	@ 0x88
438e01c4:	f0e5 ec1e 	blx	0x439c5a04
438e01c8:	7c30      	ldrb	r0, [r6, #16]
438e01ca:	7cb1      	ldrb	r1, [r6, #18]
438e01cc:	f1a0 0c01 	sub.w	ip, r0, #1
438e01d0:	7c72      	ldrb	r2, [r6, #17]
438e01d2:	f1dc 0000 	rsbs	r0, ip, #0
438e01d6:	f1a1 0a01 	sub.w	sl, r1, #1
438e01da:	eb40 000c 	adc.w	r0, r0, ip
438e01de:	f1a2 0b01 	sub.w	fp, r2, #1
438e01e2:	f1da 0100 	rsbs	r1, sl, #0
438e01e6:	7cf3      	ldrb	r3, [r6, #19]
438e01e8:	eb41 010a 	adc.w	r1, r1, sl
438e01ec:	f1db 0c00 	rsbs	ip, fp, #0
438e01f0:	f8df 95cc 	ldr.w	r9, [pc, #1484]	@ 0x438e07c0
438e01f4:	eb4c 0c0b 	adc.w	ip, ip, fp
438e01f8:	2b01      	cmp	r3, #1
438e01fa:	bf08      	it	eq
438e01fc:	f04c 0c01 	orreq.w	ip, ip, #1
438e0200:	ea41 0700 	orr.w	r7, r1, r0
438e0204:	44f9      	add	r9, pc
438e0206:	ea4c 0c07 	orr.w	ip, ip, r7
438e020a:	b900      	cbnz	r0, 0x438e020e
438e020c:	b181      	cbz	r1, 0x438e0230
438e020e:	f895 208b 	ldrb.w	r2, [r5, #139]	@ 0x8b
438e0212:	8833      	ldrh	r3, [r6, #0]
438e0214:	b112      	cbz	r2, 0x438e021c
438e0216:	f8b5 a08e 	ldrh.w	sl, [r5, #142]	@ 0x8e
438e021a:	e001      	b.n	0x438e0220
438e021c:	f8b6 a002 	ldrh.w	sl, [r6, #2]
438e0220:	449a      	add	sl, r3
438e0222:	f8b6 b000 	ldrh.w	fp, [r6]
438e0226:	f5aa 5a80 	sub.w	sl, sl, #4096	@ 0x1000
438e022a:	fa1f fa8a 	uxth.w	sl, sl
438e022e:	e017      	b.n	0x438e0260
438e0230:	2a01      	cmp	r2, #1
438e0232:	d001      	beq.n	0x438e0238
438e0234:	2b01      	cmp	r3, #1
438e0236:	d110      	bne.n	0x438e025a
438e0238:	f895 208b 	ldrb.w	r2, [r5, #139]	@ 0x8b
438e023c:	8933      	ldrh	r3, [r6, #8]
438e023e:	b112      	cbz	r2, 0x438e0246
438e0240:	f8b5 a08e 	ldrh.w	sl, [r5, #142]	@ 0x8e
438e0244:	e001      	b.n	0x438e024a
438e0246:	f8b6 a00a 	ldrh.w	sl, [r6, #10]
438e024a:	449a      	add	sl, r3
438e024c:	f8b6 b008 	ldrh.w	fp, [r6, #8]
438e0250:	f5aa 5a80 	sub.w	sl, sl, #4096	@ 0x1000
438e0254:	fa1f fa8a 	uxth.w	sl, sl
438e0258:	e002      	b.n	0x438e0260
438e025a:	f44f 5b80 	mov.w	fp, #4096	@ 0x1000
438e025e:	46da      	mov	sl, fp
438e0260:	7d32      	ldrb	r2, [r6, #20]
438e0262:	7d73      	ldrb	r3, [r6, #21]
438e0264:	f1a2 0701 	sub.w	r7, r2, #1
438e0268:	427a      	negs	r2, r7
438e026a:	f1a3 0e01 	sub.w	lr, r3, #1
438e026e:	eb42 0207 	adc.w	r2, r2, r7
438e0272:	f1de 0300 	rsbs	r3, lr, #0
438e0276:	eb43 030e 	adc.w	r3, r3, lr
438e027a:	ea43 0002 	orr.w	r0, r3, r2
438e027e:	9004      	str	r0, [sp, #16]
438e0280:	b10a      	cbz	r2, 0x438e0286
438e0282:	88b3      	ldrh	r3, [r6, #4]
438e0284:	e004      	b.n	0x438e0290
438e0286:	b10b      	cbz	r3, 0x438e028c
438e0288:	89b3      	ldrh	r3, [r6, #12]
438e028a:	e001      	b.n	0x438e0290
438e028c:	f44f 5380 	mov.w	r3, #4096	@ 0x1000
438e0290:	7db1      	ldrb	r1, [r6, #22]
438e0292:	f1a1 0201 	sub.w	r2, r1, #1
438e0296:	4251      	negs	r1, r2
438e0298:	eb41 0102 	adc.w	r1, r1, r2
438e029c:	7df2      	ldrb	r2, [r6, #23]
438e029e:	f1a2 0001 	sub.w	r0, r2, #1
438e02a2:	4242      	negs	r2, r0
438e02a4:	eb42 0200 	adc.w	r2, r2, r0
438e02a8:	ea42 0001 	orr.w	r0, r2, r1
438e02ac:	9005      	str	r0, [sp, #20]
438e02ae:	b109      	cbz	r1, 0x438e02b4
438e02b0:	88f7      	ldrh	r7, [r6, #6]
438e02b2:	e004      	b.n	0x438e02be
438e02b4:	b10a      	cbz	r2, 0x438e02ba
438e02b6:	89f7      	ldrh	r7, [r6, #14]
438e02b8:	e001      	b.n	0x438e02be
438e02ba:	f44f 5780 	mov.w	r7, #4096	@ 0x1000
438e02be:	220e      	movs	r2, #14
438e02c0:	a911      	add	r1, sp, #68	@ 0x44
438e02c2:	9807      	ldr	r0, [sp, #28]
438e02c4:	9302      	str	r3, [sp, #8]
438e02c6:	f8cd c00c 	str.w	ip, [sp, #12]
438e02ca:	f0e5 e82a 	blx	0x439c5320
438e02ce:	9907      	ldr	r1, [sp, #28]
438e02d0:	f8dd c00c 	ldr.w	ip, [sp, #12]
438e02d4:	f8a1 b002 	strh.w	fp, [r1, #2]
438e02d8:	f881 c004 	strb.w	ip, [r1, #4]
438e02dc:	9a04      	ldr	r2, [sp, #16]
438e02de:	9b02      	ldr	r3, [sp, #8]
438e02e0:	f8a1 a000 	strh.w	sl, [r1]
438e02e4:	720a      	strb	r2, [r1, #8]
438e02e6:	80cb      	strh	r3, [r1, #6]
438e02e8:	9b05      	ldr	r3, [sp, #20]
438e02ea:	814f      	strh	r7, [r1, #10]
438e02ec:	730b      	strb	r3, [r1, #12]
438e02ee:	f8df 34d4 	ldr.w	r3, [pc, #1236]	@ 0x438e07c4
438e02f2:	7862      	ldrb	r2, [r4, #1]
438e02f4:	f8b5 b198 	ldrh.w	fp, [r5, #408]	@ 0x198
438e02f8:	f859 3003 	ldr.w	r3, [r9, r3]
438e02fc:	2a01      	cmp	r2, #1
438e02fe:	930e      	str	r3, [sp, #56]	@ 0x38
438e0300:	d103      	bne.n	0x438e030a
438e0302:	681b      	ldr	r3, [r3, #0]
438e0304:	8e5b      	ldrh	r3, [r3, #50]	@ 0x32
438e0306:	425b      	negs	r3, r3
438e0308:	e009      	b.n	0x438e031e
438e030a:	980e      	ldr	r0, [sp, #56]	@ 0x38
438e030c:	6801      	ldr	r1, [r0, #0]
438e030e:	f8d5 03b0 	ldr.w	r0, [r5, #944]	@ 0x3b0
438e0312:	8e8b      	ldrh	r3, [r1, #52]	@ 0x34
438e0314:	425b      	negs	r3, r3
438e0316:	b29b      	uxth	r3, r3
438e0318:	b110      	cbz	r0, 0x438e0320
438e031a:	8dc9      	ldrh	r1, [r1, #46]	@ 0x2e
438e031c:	1a5b      	subs	r3, r3, r1
438e031e:	b29b      	uxth	r3, r3
438e0320:	445b      	add	r3, fp
438e0322:	b29b      	uxth	r3, r3
438e0324:	930a      	str	r3, [sp, #40]	@ 0x28
438e0326:	f8df 34a0 	ldr.w	r3, [pc, #1184]	@ 0x438e07c8
438e032a:	f859 3003 	ldr.w	r3, [r9, r3]
438e032e:	f893 3027 	ldrb.w	r3, [r3, #39]	@ 0x27
438e0332:	b11b      	cbz	r3, 0x438e033c
438e0334:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438e0338:	2b2d      	cmp	r3, #45	@ 0x2d
438e033a:	d10a      	bne.n	0x438e0352
438e033c:	f895 3342 	ldrb.w	r3, [r5, #834]	@ 0x342
438e0340:	2b01      	cmp	r3, #1
438e0342:	d106      	bne.n	0x438e0352
438e0344:	b92a      	cbnz	r2, 0x438e0352
438e0346:	f8b5 3344 	ldrh.w	r3, [r5, #836]	@ 0x344
438e034a:	455b      	cmp	r3, fp
438e034c:	bf84      	itt	hi
438e034e:	469b      	movhi	fp, r3
438e0350:	930a      	strhi	r3, [sp, #40]	@ 0x28
438e0352:	f895 108b 	ldrb.w	r1, [r5, #139]	@ 0x8b
438e0356:	f8d5 03d8 	ldr.w	r0, [r5, #984]	@ 0x3d8
438e035a:	3900      	subs	r1, #0
438e035c:	bf18      	it	ne
438e035e:	2101      	movne	r1, #1
438e0360:	f74f fe7e 	bl	0x43830060
438e0364:	2800      	cmp	r0, #0
438e0366:	f040 8214 	bne.w	0x438e0792
438e036a:	7a23      	ldrb	r3, [r4, #8]
438e036c:	3b02      	subs	r3, #2
438e036e:	b2db      	uxtb	r3, r3
438e0370:	2b01      	cmp	r3, #1
438e0372:	f200 820e 	bhi.w	0x438e0792
438e0376:	89a3      	ldrh	r3, [r4, #12]
438e0378:	8d61      	ldrh	r1, [r4, #42]	@ 0x2a
438e037a:	8d22      	ldrh	r2, [r4, #40]	@ 0x28
438e037c:	930d      	str	r3, [sp, #52]	@ 0x34
438e037e:	9109      	str	r1, [sp, #36]	@ 0x24
438e0380:	920b      	str	r2, [sp, #44]	@ 0x2c
438e0382:	930f      	str	r3, [sp, #60]	@ 0x3c
438e0384:	930c      	str	r3, [sp, #48]	@ 0x30
438e0386:	e00b      	b.n	0x438e03a0
438e0388:	18c0      	adds	r0, r0, r3
438e038a:	b280      	uxth	r0, r0
438e038c:	900b      	str	r0, [sp, #44]	@ 0x2c
438e038e:	f8b1 10da 	ldrh.w	r1, [r1, #218]	@ 0xda
438e0392:	b119      	cbz	r1, 0x438e039c
438e0394:	18cb      	adds	r3, r1, r3
438e0396:	b29b      	uxth	r3, r3
438e0398:	9309      	str	r3, [sp, #36]	@ 0x24
438e039a:	e000      	b.n	0x438e039e
438e039c:	9209      	str	r2, [sp, #36]	@ 0x24
438e039e:	920c      	str	r2, [sp, #48]	@ 0x30
438e03a0:	f8d5 32bc 	ldr.w	r3, [r5, #700]	@ 0x2bc
438e03a4:	f8b4 a032 	ldrh.w	sl, [r4, #50]	@ 0x32
438e03a8:	2b04      	cmp	r3, #4
438e03aa:	f8df 3420 	ldr.w	r3, [pc, #1056]	@ 0x438e07cc
438e03ae:	f8cd a010 	str.w	sl, [sp, #16]
438e03b2:	f859 a003 	ldr.w	sl, [r9, r3]
438e03b6:	d145      	bne.n	0x438e0444
438e03b8:	8de1      	ldrh	r1, [r4, #46]	@ 0x2e
438e03ba:	ab17      	add	r3, sp, #92	@ 0x5c
438e03bc:	8e22      	ldrh	r2, [r4, #48]	@ 0x30
438e03be:	8da0      	ldrh	r0, [r4, #44]	@ 0x2c
438e03c0:	9106      	str	r1, [sp, #24]
438e03c2:	4629      	mov	r1, r5
438e03c4:	9205      	str	r2, [sp, #20]
438e03c6:	4632      	mov	r2, r6
438e03c8:	9300      	str	r3, [sp, #0]
438e03ca:	f10d 035e 	add.w	r3, sp, #94	@ 0x5e
438e03ce:	9008      	str	r0, [sp, #32]
438e03d0:	f227 fb19 	bl	0x43b07a06
438e03d4:	ab16      	add	r3, sp, #88	@ 0x58
438e03d6:	9806      	ldr	r0, [sp, #24]
438e03d8:	9300      	str	r3, [sp, #0]
438e03da:	4629      	mov	r1, r5
438e03dc:	4632      	mov	r2, r6
438e03de:	f10d 035a 	add.w	r3, sp, #90	@ 0x5a
438e03e2:	f227 fb10 	bl	0x43b07a06
438e03e6:	ab15      	add	r3, sp, #84	@ 0x54
438e03e8:	9805      	ldr	r0, [sp, #20]
438e03ea:	4629      	mov	r1, r5
438e03ec:	9300      	str	r3, [sp, #0]
438e03ee:	4632      	mov	r2, r6
438e03f0:	f10d 0356 	add.w	r3, sp, #86	@ 0x56
438e03f4:	f227 fb07 	bl	0x43b07a06
438e03f8:	f8bd 005e 	ldrh.w	r0, [sp, #94]	@ 0x5e
438e03fc:	f60f fba6 	bl	0x436efb4c
