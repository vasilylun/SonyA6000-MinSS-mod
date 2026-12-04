
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

438dc200 <.data+0x39b200>:
438dc200:	dbef      	blt.n	0x438dc1e2
438dc202:	f108 0801 	add.w	r8, r8, #1
438dc206:	3304      	adds	r3, #4
438dc208:	f1b8 0f05 	cmp.w	r8, #5
438dc20c:	d004      	beq.n	0x438dc218
438dc20e:	2028      	movs	r0, #40	@ 0x28
438dc210:	2100      	movs	r1, #0
438dc212:	fb00 5008 	mla	r0, r0, r8, r5
438dc216:	e7f2      	b.n	0x438dc1fe
438dc218:	4e94      	ldr	r6, [pc, #592]	@ (0x438dc46c)  ; =0x6c5717 (signed 7100183)
438dc21a:	ab22      	add	r3, sp, #136	@ 0x88
438dc21c:	993c      	ldr	r1, [sp, #240]	@ 0xf0
438dc21e:	4620      	mov	r0, r4
438dc220:	9a3a      	ldr	r2, [sp, #232]	@ 0xe8
438dc222:	447e      	add	r6, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dc224:	9301      	str	r3, [sp, #4]
438dc226:	9b3b      	ldr	r3, [sp, #236]	@ 0xec
438dc228:	9500      	str	r5, [sp, #0]
438dc22a:	f7fc ff3b 	bl	0x438d90a4
438dc22e:	4630      	mov	r0, r6
438dc230:	f0e9 ec74 	blx	0x439c5b1c
438dc234:	4a8e      	ldr	r2, [pc, #568]	@ (0x438dc470)  ; =0x3eed1a (signed 4123930)
438dc236:	447a      	add	r2, pc  ; -> VA 0x43ccaf54 STR 'PsenzuCheckModeStart\n'
438dc238:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc23c:	4630      	mov	r0, r6
438dc23e:	f0e5 fcf5 	bl	0x439c1c2c
438dc242:	f894 322a 	ldrb.w	r3, [r4, #554]	@ 0x22a
438dc246:	eb06 0900 	add.w	r9, r6, r0
438dc24a:	b12b      	cbz	r3, 0x438dc258
438dc24c:	4889      	ldr	r0, [pc, #548]	@ (0x438dc474)  ; =0x6c5667 (signed 7100007)
438dc24e:	2180      	movs	r1, #128	@ 0x80
438dc250:	4a89      	ldr	r2, [pc, #548]	@ (0x438dc478)  ; =0x3eed12 (signed 4123922)
438dc252:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc254:	447a      	add	r2, pc  ; -> VA 0x43ccaf6a STR 'PAL_'
438dc256:	e004      	b.n	0x438dc262
438dc258:	4888      	ldr	r0, [pc, #544]	@ (0x438dc47c)  ; =0x6c565b (signed 7099995)
438dc25a:	2180      	movs	r1, #128	@ 0x80
438dc25c:	4a88      	ldr	r2, [pc, #544]	@ (0x438dc480)  ; =0x3eed0b (signed 4123915)
438dc25e:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc260:	447a      	add	r2, pc  ; -> VA 0x43ccaf6f STR 'NTSC_'
438dc262:	f0e5 fce3 	bl	0x439c1c2c
438dc266:	9a0f      	ldr	r2, [sp, #60]	@ 0x3c
438dc268:	f8d2 32c4 	ldr.w	r3, [r2, #708]	@ 0x2c4
438dc26c:	2b01      	cmp	r3, #1
438dc26e:	b2c6      	uxtb	r6, r0
438dc270:	d00a      	beq.n	0x438dc288
438dc272:	2b02      	cmp	r3, #2
438dc274:	d010      	beq.n	0x438dc298
438dc276:	b9d3      	cbnz	r3, 0x438dc2ae
438dc278:	4882      	ldr	r0, [pc, #520]	@ (0x438dc484)  ; =0x6c5639 (signed 7099961)
438dc27a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc27e:	4a82      	ldr	r2, [pc, #520]	@ (0x438dc488)  ; =0x3eeced (signed 4123885)
438dc280:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc282:	1980      	adds	r0, r0, r6
438dc284:	447a      	add	r2, pc  ; -> VA 0x43ccaf75 STR 'FKUN_'
438dc286:	e00e      	b.n	0x438dc2a6
438dc288:	4880      	ldr	r0, [pc, #512]	@ (0x438dc48c)  ; =0x6c5629 (signed 7099945)
438dc28a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc28e:	4a80      	ldr	r2, [pc, #512]	@ (0x438dc490)  ; =0x3eece3 (signed 4123875)
438dc290:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc292:	1980      	adds	r0, r0, r6
438dc294:	447a      	add	r2, pc  ; -> VA 0x43ccaf7b STR 'FK50_'
438dc296:	e006      	b.n	0x438dc2a6
438dc298:	487e      	ldr	r0, [pc, #504]	@ (0x438dc494)  ; =0x6c5619 (signed 7099929)
438dc29a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc29e:	4a7e      	ldr	r2, [pc, #504]	@ (0x438dc498)  ; =0x3eecd9 (signed 4123865)
438dc2a0:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc2a2:	1980      	adds	r0, r0, r6
438dc2a4:	447a      	add	r2, pc  ; -> VA 0x43ccaf81 STR 'FK60_'
438dc2a6:	f0e5 fcc1 	bl	0x439c1c2c
438dc2aa:	1836      	adds	r6, r6, r0
438dc2ac:	b2f6      	uxtb	r6, r6
438dc2ae:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dc2b2:	f245 f9e3 	bl	0x43b2167c
438dc2b6:	f8d4 22b4 	ldr.w	r2, [r4, #692]	@ 0x2b4
438dc2ba:	f8df 81e0 	ldr.w	r8, [pc, #480]	@ 0x438dc49c
438dc2be:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc2c2:	9200      	str	r2, [sp, #0]
438dc2c4:	44f8      	add	r8, pc
438dc2c6:	4a76      	ldr	r2, [pc, #472]	@ (0x438dc4a0)  ; =0x3eecbb (signed 4123835)
438dc2c8:	447a      	add	r2, pc  ; -> VA 0x43ccaf87 STR 'PAE%1X%02X_'
438dc2ca:	4603      	mov	r3, r0
438dc2cc:	eb08 0006 	add.w	r0, r8, r6
438dc2d0:	f0e5 fcac 	bl	0x439c1c2c
438dc2d4:	f8d4 3294 	ldr.w	r3, [r4, #660]	@ 0x294
438dc2d8:	2b13      	cmp	r3, #19
438dc2da:	4406      	add	r6, r0
438dc2dc:	b2f6      	uxtb	r6, r6
438dc2de:	d017      	beq.n	0x438dc310
438dc2e0:	dc05      	bgt.n	0x438dc2ee
438dc2e2:	2b01      	cmp	r3, #1
438dc2e4:	d014      	beq.n	0x438dc310
438dc2e6:	2b05      	cmp	r3, #5
438dc2e8:	d012      	beq.n	0x438dc310
438dc2ea:	b153      	cbz	r3, 0x438dc302
438dc2ec:	e018      	b.n	0x438dc320
438dc2ee:	2b1a      	cmp	r3, #26
438dc2f0:	d00e      	beq.n	0x438dc310
438dc2f2:	dc02      	bgt.n	0x438dc2fa
438dc2f4:	2b18      	cmp	r3, #24
438dc2f6:	d113      	bne.n	0x438dc320
438dc2f8:	e00a      	b.n	0x438dc310
438dc2fa:	3b1f      	subs	r3, #31
438dc2fc:	2b01      	cmp	r3, #1
438dc2fe:	d80f      	bhi.n	0x438dc320
438dc300:	e006      	b.n	0x438dc310
438dc302:	4a68      	ldr	r2, [pc, #416]	@ (0x438dc4a4)  ; =0x3eec83 (signed 4123779)
438dc304:	eb08 0006 	add.w	r0, r8, r6
438dc308:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc30c:	447a      	add	r2, pc  ; -> VA 0x43ccaf93 STR 'Single_'
438dc30e:	e00e      	b.n	0x438dc32e
438dc310:	4865      	ldr	r0, [pc, #404]	@ (0x438dc4a8)  ; =0x6c55a1 (signed 7099809)
438dc312:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc316:	4a65      	ldr	r2, [pc, #404]	@ (0x438dc4ac)  ; =0x3eec7b (signed 4123771)
438dc318:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc31a:	1980      	adds	r0, r0, r6
438dc31c:	447a      	add	r2, pc  ; -> VA 0x43ccaf9b STR 'Burst_'
438dc31e:	e006      	b.n	0x438dc32e
438dc320:	4863      	ldr	r0, [pc, #396]	@ (0x438dc4b0)  ; =0x6c5591 (signed 7099793)
438dc322:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc326:	4a63      	ldr	r2, [pc, #396]	@ (0x438dc4b4)  ; =0x3eec72 (signed 4123762)
438dc328:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc32a:	1980      	adds	r0, r0, r6
438dc32c:	447a      	add	r2, pc  ; -> VA 0x43ccafa2 STR 'Unknown_'
438dc32e:	f0e5 fc7d 	bl	0x439c1c2c
438dc332:	f8d4 3348 	ldr.w	r3, [r4, #840]	@ 0x348
438dc336:	1836      	adds	r6, r6, r0
438dc338:	b2f6      	uxtb	r6, r6
438dc33a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc33e:	2b03      	cmp	r3, #3
438dc340:	d81b      	bhi.n	0x438dc37a
438dc342:	e8df f003 	tbb	[pc, r3]
438dc346:	0802      	lsrs	r2, r0, #32
438dc348:	0e14      	lsrs	r4, r2, #24
438dc34a:	485b      	ldr	r0, [pc, #364]	@ (0x438dc4b8)  ; =0x6c556b (signed 7099755)
438dc34c:	4a5b      	ldr	r2, [pc, #364]	@ (0x438dc4bc)  ; =0x3eec55 (signed 4123733)
438dc34e:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc350:	1980      	adds	r0, r0, r6
438dc352:	447a      	add	r2, pc  ; -> VA 0x43ccafab STR 'SBAUTO_'
438dc354:	e016      	b.n	0x438dc384
438dc356:	485a      	ldr	r0, [pc, #360]	@ (0x438dc4c0)  ; =0x6c555f (signed 7099743)
438dc358:	4a5a      	ldr	r2, [pc, #360]	@ (0x438dc4c4)  ; =0x3eec51 (signed 4123729)
438dc35a:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc35c:	1980      	adds	r0, r0, r6
438dc35e:	447a      	add	r2, pc  ; -> VA 0x43ccafb3 STR 'SBON_'
438dc360:	e010      	b.n	0x438dc384
438dc362:	4859      	ldr	r0, [pc, #356]	@ (0x438dc4c8)  ; =0x6c5553 (signed 7099731)
438dc364:	4a59      	ldr	r2, [pc, #356]	@ (0x438dc4cc)  ; =0x3eec4b (signed 4123723)
438dc366:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc368:	1980      	adds	r0, r0, r6
438dc36a:	447a      	add	r2, pc  ; -> VA 0x43ccafb9 STR 'SBSLOW_'
438dc36c:	e00a      	b.n	0x438dc384
438dc36e:	4858      	ldr	r0, [pc, #352]	@ (0x438dc4d0)  ; =0x6c5547 (signed 7099719)
438dc370:	4a58      	ldr	r2, [pc, #352]	@ (0x438dc4d4)  ; =0x3eec47 (signed 4123719)
438dc372:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc374:	1980      	adds	r0, r0, r6
438dc376:	447a      	add	r2, pc  ; -> VA 0x43ccafc1 STR 'SBOFF_'
438dc378:	e004      	b.n	0x438dc384
438dc37a:	4857      	ldr	r0, [pc, #348]	@ (0x438dc4d8)  ; =0x6c553b (signed 7099707)
438dc37c:	4a57      	ldr	r2, [pc, #348]	@ (0x438dc4dc)  ; =0x3eec1c (signed 4123676)
438dc37e:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc380:	1980      	adds	r0, r0, r6
438dc382:	447a      	add	r2, pc  ; -> VA 0x43ccafa2 STR 'Unknown_'
438dc384:	f0e5 fc52 	bl	0x439c1c2c
438dc388:	f8df 8154 	ldr.w	r8, [pc, #340]	@ 0x438dc4e0
438dc38c:	4a55      	ldr	r2, [pc, #340]	@ (0x438dc4e4)  ; =0x3eec30 (signed 4123696)
438dc38e:	44f8      	add	r8, pc
438dc390:	f8d4 3328 	ldr.w	r3, [r4, #808]	@ 0x328
438dc394:	447a      	add	r2, pc  ; -> VA 0x43ccafc8 STR 'ISO%02Xh_'
438dc396:	1836      	adds	r6, r6, r0
438dc398:	b2f6      	uxtb	r6, r6
438dc39a:	eb08 0006 	add.w	r0, r8, r6
438dc39e:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc3a2:	f0e5 fc43 	bl	0x439c1c2c
438dc3a6:	4b50      	ldr	r3, [pc, #320]	@ (0x438dc4e8)  ; =0x6a12a4 (signed 6951588)
438dc3a8:	447b      	add	r3, pc  ; -> VA 0x43f7d650 [0x00000000, 0x00000000]
438dc3aa:	429d      	cmp	r5, r3
438dc3ac:	4406      	add	r6, r0
438dc3ae:	fa5f fa86 	uxtb.w	sl, r6
438dc3b2:	d106      	bne.n	0x438dc3c2
438dc3b4:	4a4d      	ldr	r2, [pc, #308]	@ (0x438dc4ec)  ; =0x3eec10 (signed 4123664)
438dc3b6:	eb08 000a 	add.w	r0, r8, sl
438dc3ba:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3be:	447a      	add	r2, pc  ; -> VA 0x43ccafd2 [0x006e6f4d, 0x6e616353]
438dc3c0:	e01f      	b.n	0x438dc402
438dc3c2:	4b4b      	ldr	r3, [pc, #300]	@ (0x438dc4f0)  ; =0x6a141e (signed 6951966)
438dc3c4:	447b      	add	r3, pc  ; -> VA 0x43f7d7e6 [0x00000000, 0x00000000]
438dc3c6:	429d      	cmp	r5, r3
438dc3c8:	d106      	bne.n	0x438dc3d8
438dc3ca:	4a4a      	ldr	r2, [pc, #296]	@ (0x438dc4f4)  ; =0x3eebfe (signed 4123646)
438dc3cc:	eb08 000a 	add.w	r0, r8, sl
438dc3d0:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3d4:	447a      	add	r2, pc  ; -> VA 0x43ccafd6 STR 'Scan'
438dc3d6:	e014      	b.n	0x438dc402
438dc3d8:	4b47      	ldr	r3, [pc, #284]	@ (0x438dc4f8)  ; =0x6a133e (signed 6951742)
438dc3da:	447b      	add	r3, pc  ; -> VA 0x43f7d71c [0x00000000, 0x00000000]
438dc3dc:	429d      	cmp	r5, r3
438dc3de:	d106      	bne.n	0x438dc3ee
438dc3e0:	4a46      	ldr	r2, [pc, #280]	@ (0x438dc4fc)  ; =0x3b3989 (signed 3881353)
438dc3e2:	eb08 000a 	add.w	r0, r8, sl
438dc3e6:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3ea:	447a      	add	r2, pc  ; -> VA 0x43c8fd77 STR 'Lock'
438dc3ec:	e009      	b.n	0x438dc402
438dc3ee:	4b44      	ldr	r3, [pc, #272]	@ (0x438dc500)  ; =0x6a14bc (signed 6952124)
438dc3f0:	447b      	add	r3, pc  ; -> VA 0x43f7d8b0 [0x00000000, 0x00000000]
438dc3f2:	429d      	cmp	r5, r3
438dc3f4:	d10b      	bne.n	0x438dc40e
438dc3f6:	4a43      	ldr	r2, [pc, #268]	@ (0x438dc504)  ; =0x414ff6 (signed 4280310)
438dc3f8:	eb08 000a 	add.w	r0, r8, sl
438dc3fc:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc400:	447a      	add	r2, pc  ; -> VA 0x43cf13fa [0x00706143, 0x5444495b]
438dc402:	f0e5 fc13 	bl	0x439c1c2c
438dc406:	eb0a 0600 	add.w	r6, sl, r0
438dc40a:	fa5f fa86 	uxtb.w	sl, r6
438dc40e:	7a23      	ldrb	r3, [r4, #8]
438dc410:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc414:	3b03      	subs	r3, #3
438dc416:	2b03      	cmp	r3, #3
438dc418:	f200 8097 	bhi.w	0x438dc54a
438dc41c:	e8df f003 	tbb	[pc, r3]
438dc420:	7802      	ldrb	r2, [r0, #0]
438dc422:	8880      	ldrh	r0, [r0, #4]
438dc424:	4838      	ldr	r0, [pc, #224]	@ (0x438dc508)  ; =0x6c5491 (signed 7099537)
438dc426:	4a39      	ldr	r2, [pc, #228]	@ (0x438dc50c)  ; =0x3eebab (signed 4123563)
438dc428:	4478      	add	r0, pc  ; -> VA 0x43fa18bd [0x00000000, 0x00000000]
438dc42a:	4450      	add	r0, sl
438dc42c:	447a      	add	r2, pc  ; -> VA 0x43ccafdb STR '[normal]_'
438dc42e:	e086      	b.n	0x438dc53e
438dc430:	35be      	adds	r5, #190	@ 0xbe
438dc432:	0074      	lsls	r4, r6, #1
438dc434:	0414      	lsls	r4, r2, #16
438dc436:	0000      	movs	r0, r0
438dc438:	2d90      	cmp	r5, #144	@ 0x90
438dc43a:	0073      	lsls	r3, r6, #1
438dc43c:	75d4      	strb	r4, [r2, #23]
438dc43e:	0000      	movs	r0, r0
438dc440:	5b42      	ldrh	r2, [r0, r5]
438dc442:	006c      	lsls	r4, r5, #1
438dc444:	5b1a      	ldrh	r2, [r3, r4]
438dc446:	006c      	lsls	r4, r5, #1
438dc448:	5b95      	ldrh	r5, [r2, r6]
438dc44a:	006c      	lsls	r4, r5, #1
438dc44c:	5afd      	ldrh	r5, [r7, r3]
438dc44e:	006c      	lsls	r4, r5, #1
438dc450:	1742      	asrs	r2, r0, #29
438dc452:	006a      	lsls	r2, r5, #1
438dc454:	188a      	adds	r2, r1, r2
438dc456:	006a      	lsls	r2, r5, #1
438dc458:	17b6      	asrs	r6, r6, #30
438dc45a:	006a      	lsls	r2, r5, #1
438dc45c:	1922      	adds	r2, r4, r4
438dc45e:	006a      	lsls	r2, r5, #1
438dc460:	18e0      	adds	r0, r4, r3
438dc462:	006a      	lsls	r2, r5, #1
438dc464:	18c0      	adds	r0, r0, r3
438dc466:	006a      	lsls	r2, r5, #1
438dc468:	1868      	adds	r0, r5, r1
438dc46a:	006a      	lsls	r2, r5, #1
438dc46c:	5717      	ldrsb	r7, [r2, r4]
438dc46e:	006c      	lsls	r4, r5, #1
438dc470:	ed1a 003e 	ldc	0, cr0, [sl, #-248]	@ 0xffffff08
438dc474:	5667      	ldrsb	r7, [r4, r1]
438dc476:	006c      	lsls	r4, r5, #1
438dc478:	ed12 003e 	ldc	0, cr0, [r2, #-248]	@ 0xffffff08
438dc47c:	565b      	ldrsb	r3, [r3, r1]
438dc47e:	006c      	lsls	r4, r5, #1
438dc480:	ed0b 003e 	stc	0, cr0, [fp, #-248]	@ 0xffffff08
438dc484:	5639      	ldrsb	r1, [r7, r0]
438dc486:	006c      	lsls	r4, r5, #1
438dc488:	eced 003e 	stcl	0, cr0, [sp], #248	@ 0xf8
438dc48c:	5629      	ldrsb	r1, [r5, r0]
438dc48e:	006c      	lsls	r4, r5, #1
438dc490:	ece3 003e 	stcl	0, cr0, [r3], #248	@ 0xf8
438dc494:	5619      	ldrsb	r1, [r3, r0]
438dc496:	006c      	lsls	r4, r5, #1
438dc498:	ecd9 003e 	ldcl	0, cr0, [r9], {62}	@ 0x3e
438dc49c:	55f5      	strb	r5, [r6, r7]
438dc49e:	006c      	lsls	r4, r5, #1
438dc4a0:	ecbb 003e 	ldc	0, cr0, [fp], #248	@ 0xf8
438dc4a4:	ec83 003e 	stc	0, cr0, [r3], {62}	@ 0x3e
438dc4a8:	55a1      	strb	r1, [r4, r6]
438dc4aa:	006c      	lsls	r4, r5, #1
438dc4ac:	ec7b 003e 	ldcl	0, cr0, [fp], #-248	@ 0xffffff08
438dc4b0:	5591      	strb	r1, [r2, r6]
438dc4b2:	006c      	lsls	r4, r5, #1
438dc4b4:	ec72 003e 	ldcl	0, cr0, [r2], #-248	@ 0xffffff08
438dc4b8:	556b      	strb	r3, [r5, r5]
438dc4ba:	006c      	lsls	r4, r5, #1
438dc4bc:	ec55 003e 	mrrc	0, 3, r0, r5, cr14
438dc4c0:	555f      	strb	r7, [r3, r5]
438dc4c2:	006c      	lsls	r4, r5, #1
438dc4c4:	ec51 003e 	mrrc	0, 3, r0, r1, cr14
438dc4c8:	5553      	strb	r3, [r2, r5]
438dc4ca:	006c      	lsls	r4, r5, #1
438dc4cc:	ec4b 003e 	mcrr	0, 3, r0, fp, cr14
438dc4d0:	5547      	strb	r7, [r0, r5]
438dc4d2:	006c      	lsls	r4, r5, #1
438dc4d4:	ec47 003e 	mcrr	0, 3, r0, r7, cr14
438dc4d8:	553b      	strb	r3, [r7, r4]
438dc4da:	006c      	lsls	r4, r5, #1
438dc4dc:	ec1c 003e 	ldc	0, cr0, [ip], {62}	@ 0x3e
438dc4e0:	552b      	strb	r3, [r5, r4]
438dc4e2:	006c      	lsls	r4, r5, #1
438dc4e4:	ec30 003e 	ldc	0, cr0, [r0], #-248	@ 0xffffff08
438dc4e8:	12a4      	asrs	r4, r4, #10
438dc4ea:	006a      	lsls	r2, r5, #1
438dc4ec:	ec10 003e 	ldc	0, cr0, [r0], {62}	@ 0x3e
438dc4f0:	141e      	asrs	r6, r3, #16
438dc4f2:	006a      	lsls	r2, r5, #1
438dc4f4:	ebfe 003e 			@ <UNDEFINED> instruction: 0xebfe003e
438dc4f8:	133e      	asrs	r6, r7, #12
438dc4fa:	006a      	lsls	r2, r5, #1
438dc4fc:	3989      	subs	r1, #137	@ 0x89
438dc4fe:	003b      	movs	r3, r7
438dc500:	14bc      	asrs	r4, r7, #18
438dc502:	006a      	lsls	r2, r5, #1
438dc504:	4ff6      	ldr	r7, [pc, #984]	@ (0x438dc8e0)  ; =0xf0e54630 (signed -253409744)
438dc506:	0041      	lsls	r1, r0, #1
438dc508:	5491      	strb	r1, [r2, r2]
438dc50a:	006c      	lsls	r4, r5, #1
438dc50c:	ebab 003e 	sub.w	r0, fp, lr, rrx
438dc510:	f8df 07f4 	ldr.w	r0, [pc, #2036]	@ 0x438dcd08
438dc514:	f8df 27f4 	ldr.w	r2, [pc, #2036]	@ 0x438dcd0c
438dc518:	4478      	add	r0, pc
438dc51a:	4450      	add	r0, sl
438dc51c:	447a      	add	r2, pc
438dc51e:	e00e      	b.n	0x438dc53e
438dc520:	f8df 07ec 	ldr.w	r0, [pc, #2028]	@ 0x438dcd10
438dc524:	f8df 27ec 	ldr.w	r2, [pc, #2028]	@ 0x438dcd14
438dc528:	4478      	add	r0, pc
438dc52a:	4450      	add	r0, sl
438dc52c:	447a      	add	r2, pc
438dc52e:	e006      	b.n	0x438dc53e
438dc530:	f8df 07e4 	ldr.w	r0, [pc, #2020]	@ 0x438dcd18
438dc534:	f8df 27e4 	ldr.w	r2, [pc, #2020]	@ 0x438dcd1c
438dc538:	4478      	add	r0, pc
438dc53a:	4450      	add	r0, sl
438dc53c:	447a      	add	r2, pc
438dc53e:	f0e5 fb75 	bl	0x439c1c2c
438dc542:	eb0a 0600 	add.w	r6, sl, r0
438dc546:	fa5f fa86 	uxtb.w	sl, r6
438dc54a:	9e3c      	ldr	r6, [sp, #240]	@ 0xf0
438dc54c:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc550:	f8df 87cc 	ldr.w	r8, [pc, #1996]	@ 0x438dcd20
438dc554:	f8df 27cc 	ldr.w	r2, [pc, #1996]	@ 0x438dcd24
438dc558:	44f8      	add	r8, pc
438dc55a:	f8b6 315e 	ldrh.w	r3, [r6, #350]	@ 0x15e
438dc55e:	eb08 000a 	add.w	r0, r8, sl
438dc562:	447a      	add	r2, pc
438dc564:	f0e5 fb62 	bl	0x439c1c2c
438dc568:	f8df 27bc 	ldr.w	r2, [pc, #1980]	@ 0x438dcd28
438dc56c:	447a      	add	r2, pc
438dc56e:	eb0a 0600 	add.w	r6, sl, r0
438dc572:	b2f1      	uxtb	r1, r6
438dc574:	eb08 0001 	add.w	r0, r8, r1
438dc578:	f1c1 0180 	rsb	r1, r1, #128	@ 0x80
438dc57c:	f0e5 fb56 	bl	0x439c1c2c
438dc580:	f8df 07a8 	ldr.w	r0, [pc, #1960]	@ 0x438dcd2c
438dc584:	4478      	add	r0, pc
438dc586:	f0e9 eaca 	blx	0x439c5b1c
438dc58a:	f8df 27a4 	ldr.w	r2, [pc, #1956]	@ 0x438dcd30
438dc58e:	4643      	mov	r3, r8
438dc590:	f04f 0800 	mov.w	r8, #0
438dc594:	447a      	add	r2, pc
438dc596:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc59a:	4648      	mov	r0, r9
438dc59c:	f0e5 fb46 	bl	0x439c1c2c
438dc5a0:	eb09 0600 	add.w	r6, r9, r0
438dc5a4:	f8df 978c 	ldr.w	r9, [pc, #1932]	@ 0x438dcd34
438dc5a8:	44f9      	add	r9, pc
438dc5aa:	4648      	mov	r0, r9
438dc5ac:	f0e9 eab6 	blx	0x439c5b1c
438dc5b0:	eb05 0308 	add.w	r3, r5, r8
438dc5b4:	f8df 2780 	ldr.w	r2, [pc, #1920]	@ 0x438dcd38
438dc5b8:	f108 0802 	add.w	r8, r8, #2
438dc5bc:	885b      	ldrh	r3, [r3, #2]
438dc5be:	447a      	add	r2, pc
438dc5c0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc5c4:	4630      	mov	r0, r6
438dc5c6:	f0e5 fb31 	bl	0x439c1c2c
438dc5ca:	f1b8 0f28 	cmp.w	r8, #40	@ 0x28
438dc5ce:	4406      	add	r6, r0
438dc5d0:	d1e8      	bne.n	0x438dc5a4
438dc5d2:	4648      	mov	r0, r9
438dc5d4:	f04f 0a00 	mov.w	sl, #0
438dc5d8:	f0e9 eaa0 	blx	0x439c5b1c
438dc5dc:	f8df 275c 	ldr.w	r2, [pc, #1884]	@ 0x438dcd3c
438dc5e0:	46a9      	mov	r9, r5
438dc5e2:	447a      	add	r2, pc
438dc5e4:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc5e8:	4630      	mov	r0, r6
438dc5ea:	f0e5 fb1f 	bl	0x439c1c2c
438dc5ee:	950f      	str	r5, [sp, #60]	@ 0x3c
438dc5f0:	1836      	adds	r6, r6, r0
438dc5f2:	f8df 874c 	ldr.w	r8, [pc, #1868]	@ 0x438dcd40
438dc5f6:	f10a 0a01 	add.w	sl, sl, #1
438dc5fa:	44f8      	add	r8, pc
438dc5fc:	4640      	mov	r0, r8
438dc5fe:	f0e9 ea8e 	blx	0x439c5b1c
438dc602:	f8df 2740 	ldr.w	r2, [pc, #1856]	@ 0x438dcd44
438dc606:	f8b9 302a 	ldrh.w	r3, [r9, #42]	@ 0x2a
438dc60a:	f109 0902 	add.w	r9, r9, #2
438dc60e:	447a      	add	r2, pc
438dc610:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc614:	4630      	mov	r0, r6
438dc616:	f0e5 fb09 	bl	0x439c1c2c
438dc61a:	f1ba 0f14 	cmp.w	sl, #20
438dc61e:	4406      	add	r6, r0
438dc620:	d1e7      	bne.n	0x438dc5f2
438dc622:	4640      	mov	r0, r8
438dc624:	46a9      	mov	r9, r5
438dc626:	f0e9 ea7a 	blx	0x439c5b1c
438dc62a:	f8df 271c 	ldr.w	r2, [pc, #1820]	@ 0x438dcd48
438dc62e:	f1aa 0a14 	sub.w	sl, sl, #20
438dc632:	447a      	add	r2, pc
438dc634:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc638:	4630      	mov	r0, r6
438dc63a:	f0e5 faf7 	bl	0x439c1c2c
438dc63e:	1836      	adds	r6, r6, r0
438dc640:	f8df 8708 	ldr.w	r8, [pc, #1800]	@ 0x438dcd4c
438dc644:	f10a 0a01 	add.w	sl, sl, #1
438dc648:	44f8      	add	r8, pc
438dc64a:	4640      	mov	r0, r8
438dc64c:	f0e9 ea66 	blx	0x439c5b1c
438dc650:	f8df 26fc 	ldr.w	r2, [pc, #1788]	@ 0x438dcd50
438dc654:	f8b9 3052 	ldrh.w	r3, [r9, #82]	@ 0x52
438dc658:	f109 0902 	add.w	r9, r9, #2
438dc65c:	447a      	add	r2, pc
438dc65e:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc662:	4630      	mov	r0, r6
438dc664:	f0e5 fae2 	bl	0x439c1c2c
438dc668:	f1ba 0f14 	cmp.w	sl, #20
438dc66c:	4406      	add	r6, r0
438dc66e:	d1e7      	bne.n	0x438dc640
438dc670:	4640      	mov	r0, r8
438dc672:	f04f 0900 	mov.w	r9, #0
438dc676:	f0e9 ea52 	blx	0x439c5b1c
438dc67a:	f8df 26d8 	ldr.w	r2, [pc, #1752]	@ 0x438dcd54
438dc67e:	46a8      	mov	r8, r5
438dc680:	447a      	add	r2, pc
438dc682:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc686:	4630      	mov	r0, r6
438dc688:	f0e5 fad0 	bl	0x439c1c2c
438dc68c:	1836      	adds	r6, r6, r0
438dc68e:	f8df 56c8 	ldr.w	r5, [pc, #1736]	@ 0x438dcd58
438dc692:	f109 0901 	add.w	r9, r9, #1
438dc696:	447d      	add	r5, pc
438dc698:	4628      	mov	r0, r5
438dc69a:	f0e9 ea40 	blx	0x439c5b1c
438dc69e:	f8df 26bc 	ldr.w	r2, [pc, #1724]	@ 0x438dcd5c
438dc6a2:	f8b8 307a 	ldrh.w	r3, [r8, #122]	@ 0x7a
438dc6a6:	f108 0802 	add.w	r8, r8, #2
438dc6aa:	447a      	add	r2, pc
438dc6ac:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc6b0:	4630      	mov	r0, r6
438dc6b2:	f0e5 fabb 	bl	0x439c1c2c
438dc6b6:	f1b9 0f14 	cmp.w	r9, #20
438dc6ba:	4406      	add	r6, r0
438dc6bc:	d1e7      	bne.n	0x438dc68e
438dc6be:	4628      	mov	r0, r5
438dc6c0:	f04f 0800 	mov.w	r8, #0
438dc6c4:	f0e9 ea2a 	blx	0x439c5b1c
438dc6c8:	f8df 2694 	ldr.w	r2, [pc, #1684]	@ 0x438dcd60
438dc6cc:	447a      	add	r2, pc
438dc6ce:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc6d2:	4630      	mov	r0, r6
438dc6d4:	f0e5 faaa 	bl	0x439c1c2c
438dc6d8:	f8dd 903c 	ldr.w	r9, [sp, #60]	@ 0x3c
438dc6dc:	1836      	adds	r6, r6, r0
438dc6de:	f8df 5684 	ldr.w	r5, [pc, #1668]	@ 0x438dcd64
438dc6e2:	f108 0801 	add.w	r8, r8, #1
438dc6e6:	447d      	add	r5, pc
438dc6e8:	4628      	mov	r0, r5
438dc6ea:	f0e9 ea18 	blx	0x439c5b1c
438dc6ee:	f8df 2678 	ldr.w	r2, [pc, #1656]	@ 0x438dcd68
438dc6f2:	f8b9 30a2 	ldrh.w	r3, [r9, #162]	@ 0xa2
438dc6f6:	f109 0902 	add.w	r9, r9, #2
438dc6fa:	447a      	add	r2, pc
438dc6fc:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc700:	4630      	mov	r0, r6
438dc702:	f0e5 fa93 	bl	0x439c1c2c
438dc706:	f1b8 0f14 	cmp.w	r8, #20
438dc70a:	4406      	add	r6, r0
438dc70c:	d1e7      	bne.n	0x438dc6de
438dc70e:	4628      	mov	r0, r5
438dc710:	f8df 8658 	ldr.w	r8, [pc, #1624]	@ 0x438dcd6c
438dc714:	f0e9 ea02 	blx	0x439c5b1c
438dc718:	44f8      	add	r8, pc
438dc71a:	4642      	mov	r2, r8
438dc71c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc720:	4630      	mov	r0, r6
438dc722:	f0e5 fa83 	bl	0x439c1c2c
438dc726:	1836      	adds	r6, r6, r0
438dc728:	4628      	mov	r0, r5
438dc72a:	f0e9 e9f8 	blx	0x439c5b1c
438dc72e:	f8bd 109c 	ldrh.w	r1, [sp, #156]	@ 0x9c
438dc732:	f8df 263c 	ldr.w	r2, [pc, #1596]	@ 0x438dcd70
438dc736:	910f      	str	r1, [sp, #60]	@ 0x3c
438dc738:	447a      	add	r2, pc
438dc73a:	9b0f      	ldr	r3, [sp, #60]	@ 0x3c
438dc73c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc740:	4630      	mov	r0, r6
438dc742:	f0e5 fa73 	bl	0x439c1c2c
438dc746:	1836      	adds	r6, r6, r0
438dc748:	4628      	mov	r0, r5
438dc74a:	f0e9 e9e8 	blx	0x439c5b1c
438dc74e:	f8bd 209e 	ldrh.w	r2, [sp, #158]	@ 0x9e
438dc752:	9211      	str	r2, [sp, #68]	@ 0x44
438dc754:	f8df 261c 	ldr.w	r2, [pc, #1564]	@ 0x438dcd74
438dc758:	9b11      	ldr	r3, [sp, #68]	@ 0x44
438dc75a:	447a      	add	r2, pc
438dc75c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc760:	4630      	mov	r0, r6
438dc762:	f0e5 fa63 	bl	0x439c1c2c
438dc766:	1836      	adds	r6, r6, r0
438dc768:	4628      	mov	r0, r5
438dc76a:	f0e9 e9d8 	blx	0x439c5b1c
438dc76e:	f8bd 30a0 	ldrh.w	r3, [sp, #160]	@ 0xa0
438dc772:	f8df 2604 	ldr.w	r2, [pc, #1540]	@ 0x438dcd78
438dc776:	447a      	add	r2, pc
438dc778:	9312      	str	r3, [sp, #72]	@ 0x48
438dc77a:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc77e:	4630      	mov	r0, r6
438dc780:	f0e5 fa54 	bl	0x439c1c2c
438dc784:	1836      	adds	r6, r6, r0
438dc786:	4628      	mov	r0, r5
438dc788:	f0e9 e9c8 	blx	0x439c5b1c
438dc78c:	f8bd 10a2 	ldrh.w	r1, [sp, #162]	@ 0xa2
438dc790:	f8df 25e8 	ldr.w	r2, [pc, #1512]	@ 0x438dcd7c
438dc794:	9113      	str	r1, [sp, #76]	@ 0x4c
438dc796:	447a      	add	r2, pc
438dc798:	9b13      	ldr	r3, [sp, #76]	@ 0x4c
438dc79a:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc79e:	4630      	mov	r0, r6
438dc7a0:	f0e5 fa44 	bl	0x439c1c2c
438dc7a4:	1836      	adds	r6, r6, r0
438dc7a6:	4628      	mov	r0, r5
438dc7a8:	f0e9 e9b8 	blx	0x439c5b1c
438dc7ac:	f8bd 20a4 	ldrh.w	r2, [sp, #164]	@ 0xa4
438dc7b0:	9214      	str	r2, [sp, #80]	@ 0x50
438dc7b2:	f8df 25cc 	ldr.w	r2, [pc, #1484]	@ 0x438dcd80
438dc7b6:	9b14      	ldr	r3, [sp, #80]	@ 0x50
438dc7b8:	447a      	add	r2, pc
438dc7ba:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc7be:	4630      	mov	r0, r6
438dc7c0:	f0e5 fa34 	bl	0x439c1c2c
438dc7c4:	1836      	adds	r6, r6, r0
438dc7c6:	4628      	mov	r0, r5
438dc7c8:	f0e9 e9a8 	blx	0x439c5b1c
438dc7cc:	f8bd 30a6 	ldrh.w	r3, [sp, #166]	@ 0xa6
438dc7d0:	f8df 25b0 	ldr.w	r2, [pc, #1456]	@ 0x438dcd84
438dc7d4:	447a      	add	r2, pc
438dc7d6:	9315      	str	r3, [sp, #84]	@ 0x54
438dc7d8:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc7dc:	4630      	mov	r0, r6
438dc7de:	f0e5 fa25 	bl	0x439c1c2c
438dc7e2:	1836      	adds	r6, r6, r0
438dc7e4:	4628      	mov	r0, r5
438dc7e6:	f0e9 e99a 	blx	0x439c5b1c
438dc7ea:	f8bd 10a8 	ldrh.w	r1, [sp, #168]	@ 0xa8
438dc7ee:	f8df 2598 	ldr.w	r2, [pc, #1432]	@ 0x438dcd88
438dc7f2:	9116      	str	r1, [sp, #88]	@ 0x58
438dc7f4:	447a      	add	r2, pc
438dc7f6:	9b16      	ldr	r3, [sp, #88]	@ 0x58
438dc7f8:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc7fc:	4630      	mov	r0, r6
438dc7fe:	f0e5 fa15 	bl	0x439c1c2c
438dc802:	1836      	adds	r6, r6, r0
438dc804:	4628      	mov	r0, r5
438dc806:	f0e9 e98a 	blx	0x439c5b1c
438dc80a:	f8bd c0aa 	ldrh.w	ip, [sp, #170]	@ 0xaa
438dc80e:	f8df 257c 	ldr.w	r2, [pc, #1404]	@ 0x438dcd8c
438dc812:	4663      	mov	r3, ip
438dc814:	447a      	add	r2, pc
438dc816:	f8cd c02c 	str.w	ip, [sp, #44]	@ 0x2c
438dc81a:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc81e:	4630      	mov	r0, r6
438dc820:	f0e5 fa04 	bl	0x439c1c2c
438dc824:	1836      	adds	r6, r6, r0
438dc826:	4628      	mov	r0, r5
438dc828:	f0e9 e978 	blx	0x439c5b1c
438dc82c:	f8bd a0ac 	ldrh.w	sl, [sp, #172]	@ 0xac
438dc830:	f8df 255c 	ldr.w	r2, [pc, #1372]	@ 0x438dcd90
438dc834:	4653      	mov	r3, sl
438dc836:	447a      	add	r2, pc
438dc838:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc83c:	4630      	mov	r0, r6
438dc83e:	f0e5 f9f5 	bl	0x439c1c2c
438dc842:	1836      	adds	r6, r6, r0
438dc844:	4628      	mov	r0, r5
438dc846:	f0e9 e96a 	blx	0x439c5b1c
438dc84a:	f8bd 90ae 	ldrh.w	r9, [sp, #174]	@ 0xae
438dc84e:	f8df 2544 	ldr.w	r2, [pc, #1348]	@ 0x438dcd94
438dc852:	464b      	mov	r3, r9
438dc854:	447a      	add	r2, pc
438dc856:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc85a:	4630      	mov	r0, r6
438dc85c:	f0e5 f9e6 	bl	0x439c1c2c
438dc860:	1836      	adds	r6, r6, r0
438dc862:	4628      	mov	r0, r5
438dc864:	f0e9 e95a 	blx	0x439c5b1c
438dc868:	1e3b      	subs	r3, r7, #0
438dc86a:	bf18      	it	ne
438dc86c:	2301      	movne	r3, #1
438dc86e:	e88d 0088 	stmia.w	sp, {r3, r7}
438dc872:	9f0e      	ldr	r7, [sp, #56]	@ 0x38
438dc874:	f8df 2520 	ldr.w	r2, [pc, #1312]	@ 0x438dcd98
438dc878:	1e3b      	subs	r3, r7, #0
438dc87a:	447a      	add	r2, pc
438dc87c:	bf18      	it	ne
438dc87e:	2301      	movne	r3, #1
438dc880:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc884:	4630      	mov	r0, r6
438dc886:	f0e5 f9d1 	bl	0x439c1c2c
438dc88a:	1836      	adds	r6, r6, r0
438dc88c:	4628      	mov	r0, r5
438dc88e:	f0e9 e946 	blx	0x439c5b1c
438dc892:	f8df 2508 	ldr.w	r2, [pc, #1288]	@ 0x438dcd9c
438dc896:	f1bb 0300 	subs.w	r3, fp, #0
438dc89a:	f8cd b000 	str.w	fp, [sp]
438dc89e:	bf18      	it	ne
438dc8a0:	2301      	movne	r3, #1
438dc8a2:	447a      	add	r2, pc
438dc8a4:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc8a8:	4630      	mov	r0, r6
438dc8aa:	f0e5 f9bf 	bl	0x439c1c2c
438dc8ae:	1836      	adds	r6, r6, r0
438dc8b0:	4628      	mov	r0, r5
438dc8b2:	f0e9 e934 	blx	0x439c5b1c
438dc8b6:	f8df 24e8 	ldr.w	r2, [pc, #1256]	@ 0x438dcda0
438dc8ba:	9b10      	ldr	r3, [sp, #64]	@ 0x40
438dc8bc:	447a      	add	r2, pc
438dc8be:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc8c2:	9810      	ldr	r0, [sp, #64]	@ 0x40
438dc8c4:	9000      	str	r0, [sp, #0]
438dc8c6:	4630      	mov	r0, r6
438dc8c8:	f0e5 f9b0 	bl	0x439c1c2c
438dc8cc:	1836      	adds	r6, r6, r0
438dc8ce:	4628      	mov	r0, r5
438dc8d0:	f0e9 e924 	blx	0x439c5b1c
438dc8d4:	f8df 24cc 	ldr.w	r2, [pc, #1228]	@ 0x438dcda4
438dc8d8:	9b17      	ldr	r3, [sp, #92]	@ 0x5c
438dc8da:	447a      	add	r2, pc
438dc8dc:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc8e0:	4630      	mov	r0, r6
438dc8e2:	f0e5 f9a3 	bl	0x439c1c2c
438dc8e6:	1837      	adds	r7, r6, r0
438dc8e8:	4628      	mov	r0, r5
438dc8ea:	f0e9 e918 	blx	0x439c5b1c
438dc8ee:	f8df 24b8 	ldr.w	r2, [pc, #1208]	@ 0x438dcda8
438dc8f2:	447a      	add	r2, pc
438dc8f4:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc8f8:	4638      	mov	r0, r7
438dc8fa:	f0e5 f997 	bl	0x439c1c2c
438dc8fe:	183f      	adds	r7, r7, r0
438dc900:	4628      	mov	r0, r5
438dc902:	f0e9 e90c 	blx	0x439c5b1c
438dc906:	9e12      	ldr	r6, [sp, #72]	@ 0x48
438dc908:	9b11      	ldr	r3, [sp, #68]	@ 0x44
438dc90a:	9a0f      	ldr	r2, [sp, #60]	@ 0x3c
438dc90c:	9602      	str	r6, [sp, #8]
438dc90e:	9e16      	ldr	r6, [sp, #88]	@ 0x58
438dc910:	9301      	str	r3, [sp, #4]
438dc912:	9b15      	ldr	r3, [sp, #84]	@ 0x54
438dc914:	9200      	str	r2, [sp, #0]
438dc916:	9606      	str	r6, [sp, #24]
438dc918:	9a14      	ldr	r2, [sp, #80]	@ 0x50
438dc91a:	f8df 6490 	ldr.w	r6, [pc, #1168]	@ 0x438dcdac
438dc91e:	f8dd c02c 	ldr.w	ip, [sp, #44]	@ 0x2c
438dc922:	9305      	str	r3, [sp, #20]
438dc924:	447e      	add	r6, pc
438dc926:	f8df 3488 	ldr.w	r3, [pc, #1160]	@ 0x438dcdb0
438dc92a:	9204      	str	r2, [sp, #16]
438dc92c:	4632      	mov	r2, r6
438dc92e:	447b      	add	r3, pc
438dc930:	f8cd c01c 	str.w	ip, [sp, #28]
438dc934:	f8cd a020 	str.w	sl, [sp, #32]
438dc938:	f8cd 9024 	str.w	r9, [sp, #36]	@ 0x24
438dc93c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc940:	9813      	ldr	r0, [sp, #76]	@ 0x4c
438dc942:	9003      	str	r0, [sp, #12]
438dc944:	4638      	mov	r0, r7
438dc946:	f0e5 f971 	bl	0x439c1c2c
438dc94a:	183f      	adds	r7, r7, r0
438dc94c:	4628      	mov	r0, r5
438dc94e:	f0e9 e8e6 	blx	0x439c5b1c
438dc952:	f8df 2460 	ldr.w	r2, [pc, #1120]	@ 0x438dcdb4
438dc956:	447a      	add	r2, pc
438dc958:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc95c:	4638      	mov	r0, r7
438dc95e:	f0e5 f965 	bl	0x439c1c2c
438dc962:	183f      	adds	r7, r7, r0
438dc964:	4628      	mov	r0, r5
438dc966:	f0e9 e8da 	blx	0x439c5b1c
438dc96a:	f8bd 3088 	ldrh.w	r3, [sp, #136]	@ 0x88
438dc96e:	4632      	mov	r2, r6
438dc970:	9300      	str	r3, [sp, #0]
438dc972:	f8bd 308a 	ldrh.w	r3, [sp, #138]	@ 0x8a
438dc976:	9301      	str	r3, [sp, #4]
438dc978:	f8bd 308c 	ldrh.w	r3, [sp, #140]	@ 0x8c
438dc97c:	9302      	str	r3, [sp, #8]
438dc97e:	f8bd 308e 	ldrh.w	r3, [sp, #142]	@ 0x8e
438dc982:	9303      	str	r3, [sp, #12]
438dc984:	f8bd 3090 	ldrh.w	r3, [sp, #144]	@ 0x90
438dc988:	9304      	str	r3, [sp, #16]
438dc98a:	f8bd 3092 	ldrh.w	r3, [sp, #146]	@ 0x92
438dc98e:	9305      	str	r3, [sp, #20]
438dc990:	f8bd 3094 	ldrh.w	r3, [sp, #148]	@ 0x94
438dc994:	9306      	str	r3, [sp, #24]
438dc996:	f8bd 3096 	ldrh.w	r3, [sp, #150]	@ 0x96
438dc99a:	9307      	str	r3, [sp, #28]
438dc99c:	f8bd 3098 	ldrh.w	r3, [sp, #152]	@ 0x98
438dc9a0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc9a4:	4638      	mov	r0, r7
438dc9a6:	9308      	str	r3, [sp, #32]
438dc9a8:	f8bd 309a 	ldrh.w	r3, [sp, #154]	@ 0x9a
438dc9ac:	9309      	str	r3, [sp, #36]	@ 0x24
438dc9ae:	f8df 3408 	ldr.w	r3, [pc, #1032]	@ 0x438dcdb8
438dc9b2:	447b      	add	r3, pc
438dc9b4:	f0e5 f93a 	bl	0x439c1c2c
438dc9b8:	4606      	mov	r6, r0
438dc9ba:	4628      	mov	r0, r5
438dc9bc:	f0e9 e8ae 	blx	0x439c5b1c
438dc9c0:	4642      	mov	r2, r8
438dc9c2:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc9c6:	19b8      	adds	r0, r7, r6
438dc9c8:	f0e5 f930 	bl	0x439c1c2c
438dc9cc:	4628      	mov	r0, r5
438dc9ce:	f0e9 e8a6 	blx	0x439c5b1c
438dc9d2:	f7fc fce3 	bl	0x438d939c
438dc9d6:	4bf9      	ldr	r3, [pc, #996]	@ (0x438dcdbc)  ; =0x75d4 (signed 30164)
438dc9d8:	9f0d      	ldr	r7, [sp, #52]	@ 0x34
438dc9da:	58fb      	ldr	r3, [r7, r3]
438dc9dc:	781a      	ldrb	r2, [r3, #0]
438dc9de:	3201      	adds	r2, #1
438dc9e0:	701a      	strb	r2, [r3, #0]
438dc9e2:	e011      	b.n	0x438dca08
438dc9e4:	4bf6      	ldr	r3, [pc, #984]	@ (0x438dcdc0)  ; =0x6c4ed2 (signed 7098066)
438dc9e6:	447b      	add	r3, pc  ; -> VA 0x43fa18bc [0x00000000, 0x00000000]
438dc9e8:	781a      	ldrb	r2, [r3, #0]
438dc9ea:	3201      	adds	r2, #1
438dc9ec:	b2d2      	uxtb	r2, r2
438dc9ee:	701a      	strb	r2, [r3, #0]
438dc9f0:	2a04      	cmp	r2, #4
438dc9f2:	d801      	bhi.n	0x438dc9f8
438dc9f4:	2302      	movs	r3, #2
438dc9f6:	e006      	b.n	0x438dca06
438dc9f8:	2200      	movs	r2, #0
438dc9fa:	701a      	strb	r2, [r3, #0]
438dc9fc:	702a      	strb	r2, [r5, #0]
438dc9fe:	e003      	b.n	0x438dca08
438dca00:	f7fc fcb4 	bl	0x438d936c
438dca04:	2300      	movs	r3, #0
438dca06:	702b      	strb	r3, [r5, #0]
438dca08:	4bee      	ldr	r3, [pc, #952]	@ (0x438dcdc4)  ; =0x2c74 (signed 11380)
438dca0a:	980d      	ldr	r0, [sp, #52]	@ 0x34
438dca0c:	58c2      	ldr	r2, [r0, r3]
438dca0e:	4691      	mov	r9, r2
438dca10:	7813      	ldrb	r3, [r2, #0]
438dca12:	3b01      	subs	r3, #1
438dca14:	2b03      	cmp	r3, #3
438dca16:	f200 815e 	bhi.w	0x438dccd6
438dca1a:	e8df f013 	tbh	[pc, r3, lsl #1]
438dca1e:	0004      	movs	r4, r0
438dca20:	0011      	movs	r1, r2
438dca22:	013c      	lsls	r4, r7, #4
438dca24:	0156      	lsls	r6, r2, #5
438dca26:	4be8      	ldr	r3, [pc, #928]	@ (0x438dcdc8)  ; =0x6c4e87 (signed 7097991)
438dca28:	2200      	movs	r2, #0
438dca2a:	9e0d      	ldr	r6, [sp, #52]	@ 0x34
438dca2c:	2101      	movs	r1, #1
438dca2e:	447b      	add	r3, pc  ; -> VA 0x43fa18b9 [0x00000000, 0x00000000]
438dca30:	701a      	strb	r2, [r3, #0]
438dca32:	4be6      	ldr	r3, [pc, #920]	@ (0x438dcdcc)  ; =0x799c (signed 31132)
438dca34:	58f3      	ldr	r3, [r6, r3]
438dca36:	7019      	strb	r1, [r3, #0]
438dca38:	4be5      	ldr	r3, [pc, #916]	@ (0x438dcdd0)  ; =0x51d0 (signed 20944)
438dca3a:	58f3      	ldr	r3, [r6, r3]
438dca3c:	701a      	strb	r2, [r3, #0]
438dca3e:	e13e      	b.n	0x438dccbe
438dca40:	4be4      	ldr	r3, [pc, #912]	@ (0x438dcdd4)  ; =0x6c4e74 (signed 7097972)
438dca42:	447b      	add	r3, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dca44:	781b      	ldrb	r3, [r3, #0]
438dca46:	2b03      	cmp	r3, #3
438dca48:	f200 811d 	bhi.w	0x438dcc86
438dca4c:	e8df f013 	tbh	[pc, r3, lsl #1]
438dca50:	0004      	movs	r4, r0
438dca52:	0008      	movs	r0, r1
438dca54:	0031      	movs	r1, r6
438dca56:	0108      	lsls	r0, r1, #4
438dca58:	4bdf      	ldr	r3, [pc, #892]	@ (0x438dcdd8)  ; =0x6c4e5a (signed 7097946)
438dca5a:	2201      	movs	r2, #1
438dca5c:	447b      	add	r3, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dca5e:	e026      	b.n	0x438dcaae
438dca60:	f7fc fc5a 	bl	0x438d9318
438dca64:	4edd      	ldr	r6, [pc, #884]	@ (0x438dcddc)  ; =0x6229c2 (signed 6433218)
438dca66:	f7fc fd13 	bl	0x438d9490
438dca6a:	4bdd      	ldr	r3, [pc, #884]	@ (0x438dcde0)  ; =0x6c4e47 (signed 7097927)
438dca6c:	990d      	ldr	r1, [sp, #52]	@ 0x34
438dca6e:	2200      	movs	r2, #0
438dca70:	447b      	add	r3, pc  ; -> VA 0x43fa18bb [0x00000000, 0x00000000]
438dca72:	447e      	add	r6, pc  ; -> VA 0x43eff438 [0x00000000, 0x00000000]
438dca74:	4ddb      	ldr	r5, [pc, #876]	@ (0x438dcde4)  ; =0x6c4ebf (signed 7098047)
438dca76:	701a      	strb	r2, [r3, #0]
438dca78:	4bdb      	ldr	r3, [pc, #876]	@ (0x438dcde8)  ; =0x73fc (signed 29692)
438dca7a:	447d      	add	r5, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dca7c:	6035      	str	r5, [r6, #0]
438dca7e:	4628      	mov	r0, r5
438dca80:	58ca      	ldr	r2, [r1, r3]
438dca82:	2301      	movs	r3, #1
438dca84:	7013      	strb	r3, [r2, #0]
438dca86:	4ad9      	ldr	r2, [pc, #868]	@ (0x438dcdec)  ; =0x3030 (signed 12336)
438dca88:	588a      	ldr	r2, [r1, r2]
438dca8a:	8013      	strh	r3, [r2, #0]
438dca8c:	f0e9 e846 	blx	0x439c5b1c
438dca90:	4ad7      	ldr	r2, [pc, #860]	@ (0x438dcdf0)  ; =0x3ee781 (signed 4122497)
438dca92:	f8d4 32b4 	ldr.w	r3, [r4, #692]	@ 0x2b4
438dca96:	447a      	add	r2, pc  ; -> VA 0x43ccb21b STR 'Scene%02d.txt\n'
438dca98:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dca9c:	4628      	mov	r0, r5
438dca9e:	f0e5 f8c5 	bl	0x439c1c2c
438dcaa2:	4bd4      	ldr	r3, [pc, #848]	@ (0x438dcdf4)  ; =0x6c4e12 (signed 7097874)
438dcaa4:	447b      	add	r3, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dcaa6:	1828      	adds	r0, r5, r0
438dcaa8:	6030      	str	r0, [r6, #0]
438dcaaa:	781a      	ldrb	r2, [r3, #0]
438dcaac:	3201      	adds	r2, #1
438dcaae:	701a      	strb	r2, [r3, #0]
438dcab0:	e0e9      	b.n	0x438dcc86
438dcab2:	48d1      	ldr	r0, [pc, #836]	@ (0x438dcdf8)  ; =0x6c4e81 (signed 7097985)
438dcab4:	2700      	movs	r7, #0
438dcab6:	4dd1      	ldr	r5, [pc, #836]	@ (0x438dcdfc)  ; =0x622976 (signed 6433142)
438dcab8:	4478      	add	r0, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dcaba:	f0e9 e830 	blx	0x439c5b1c
438dcabe:	447d      	add	r5, pc  ; -> VA 0x43eff438 [0x00000000, 0x00000000]
438dcac0:	f8b4 351c 	ldrh.w	r3, [r4, #1308]	@ 0x51c
438dcac4:	682e      	ldr	r6, [r5, #0]
438dcac6:	4ace      	ldr	r2, [pc, #824]	@ (0x438dce00)  ; =0x3ee75c (signed 4122460)
438dcac8:	9300      	str	r3, [sp, #0]
438dcaca:	447a      	add	r2, pc  ; -> VA 0x43ccb22a STR 'Scene,%d,FocalLength,%d\n'
438dcacc:	f8d4 32b4 	ldr.w	r3, [r4, #692]	@ 0x2b4
438dcad0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcad4:	4630      	mov	r0, r6
438dcad6:	f0e5 f8a9 	bl	0x439c1c2c
438dcada:	1836      	adds	r6, r6, r0
438dcadc:	602e      	str	r6, [r5, #0]
438dcade:	f8df 8324 	ldr.w	r8, [pc, #804]	@ 0x438dce04
438dcae2:	4dc9      	ldr	r5, [pc, #804]	@ (0x438dce08)  ; =0x6a0dc4 (signed 6950340)
438dcae4:	44f8      	add	r8, pc
438dcae6:	4640      	mov	r0, r8
438dcae8:	447d      	add	r5, pc  ; -> VA 0x43f7d8b0 [0x00000000, 0x00000000]
438dcaea:	f0e9 e818 	blx	0x439c5b1c
438dcaee:	19eb      	adds	r3, r5, r7
438dcaf0:	4ac6      	ldr	r2, [pc, #792]	@ (0x438dce0c)  ; =0x3ee516 (signed 4121878)
438dcaf2:	3702      	adds	r7, #2
438dcaf4:	885b      	ldrh	r3, [r3, #2]
438dcaf6:	447a      	add	r2, pc  ; -> VA 0x43ccb010 STR '%4X,'
438dcaf8:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcafc:	4630      	mov	r0, r6
438dcafe:	f0e5 f895 	bl	0x439c1c2c
438dcb02:	2f28      	cmp	r7, #40	@ 0x28
438dcb04:	4406      	add	r6, r0
438dcb06:	d1ea      	bne.n	0x438dcade
438dcb08:	4640      	mov	r0, r8
438dcb0a:	f105 072a 	add.w	r7, r5, #42	@ 0x2a
438dcb0e:	f0e9 e806 	blx	0x439c5b1c
438dcb12:	4abf      	ldr	r2, [pc, #764]	@ (0x438dce10)  ; =0x384c8b (signed 3689611)
438dcb14:	46a8      	mov	r8, r5
438dcb16:	f105 0a52 	add.w	sl, r5, #82	@ 0x52
438dcb1a:	447a      	add	r2, pc  ; -> VA 0x43c617a9 [0x6976000a, 0x61757472]
438dcb1c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb20:	4630      	mov	r0, r6
438dcb22:	f0e5 f883 	bl	0x439c1c2c
438dcb26:	1836      	adds	r6, r6, r0
438dcb28:	4dba      	ldr	r5, [pc, #744]	@ (0x438dce14)  ; =0x6c4e0f (signed 7097871)
438dcb2a:	447d      	add	r5, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dcb2c:	4628      	mov	r0, r5
438dcb2e:	f0e8 eff6 	blx	0x439c5b1c
438dcb32:	4ab9      	ldr	r2, [pc, #740]	@ (0x438dce18)  ; =0x3ee4d4 (signed 4121812)
438dcb34:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcb38:	447a      	add	r2, pc  ; -> VA 0x43ccb010 STR '%4X,'
438dcb3a:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb3e:	4630      	mov	r0, r6
438dcb40:	f0e5 f874 	bl	0x439c1c2c
438dcb44:	4557      	cmp	r7, sl
438dcb46:	4406      	add	r6, r0
438dcb48:	d1ee      	bne.n	0x438dcb28
438dcb4a:	4628      	mov	r0, r5
438dcb4c:	4fb3      	ldr	r7, [pc, #716]	@ (0x438dce1c)  ; =0x6a0d58 (signed 6950232)
438dcb4e:	f0e8 efe6 	blx	0x439c5b1c
438dcb52:	4ab3      	ldr	r2, [pc, #716]	@ (0x438dce20)  ; =0x384c4b (signed 3689547)
438dcb54:	447f      	add	r7, pc  ; -> VA 0x43f7d8b0 [0x00000000, 0x00000000]
438dcb56:	f108 0a7a 	add.w	sl, r8, #122	@ 0x7a
438dcb5a:	447a      	add	r2, pc  ; -> VA 0x43c617a9 [0x6976000a, 0x61757472]
438dcb5c:	3752      	adds	r7, #82	@ 0x52
438dcb5e:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb62:	4630      	mov	r0, r6
438dcb64:	f0e5 f862 	bl	0x439c1c2c
438dcb68:	1836      	adds	r6, r6, r0
438dcb6a:	4dae      	ldr	r5, [pc, #696]	@ (0x438dce24)  ; =0x6c4dcd (signed 7097805)
438dcb6c:	447d      	add	r5, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dcb6e:	4628      	mov	r0, r5
438dcb70:	f0e8 efd4 	blx	0x439c5b1c
438dcb74:	4aac      	ldr	r2, [pc, #688]	@ (0x438dce28)  ; =0x3ee492 (signed 4121746)
438dcb76:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcb7a:	447a      	add	r2, pc  ; -> VA 0x43ccb010 STR '%4X,'
438dcb7c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb80:	4630      	mov	r0, r6
438dcb82:	f0e5 f853 	bl	0x439c1c2c
438dcb86:	4557      	cmp	r7, sl
438dcb88:	4406      	add	r6, r0
438dcb8a:	d1ee      	bne.n	0x438dcb6a
438dcb8c:	4628      	mov	r0, r5
438dcb8e:	4fa7      	ldr	r7, [pc, #668]	@ (0x438dce2c)  ; =0x6a0d16 (signed 6950166)
438dcb90:	f0e8 efc4 	blx	0x439c5b1c
438dcb94:	4aa6      	ldr	r2, [pc, #664]	@ (0x438dce30)  ; =0x384c09 (signed 3689481)
438dcb96:	447f      	add	r7, pc  ; -> VA 0x43f7d8b0 [0x00000000, 0x00000000]
438dcb98:	f108 0aa2 	add.w	sl, r8, #162	@ 0xa2
438dcb9c:	447a      	add	r2, pc  ; -> VA 0x43c617a9 [0x6976000a, 0x61757472]
438dcb9e:	377a      	adds	r7, #122	@ 0x7a
438dcba0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcba4:	4630      	mov	r0, r6
438dcba6:	f0e5 f841 	bl	0x439c1c2c
438dcbaa:	1836      	adds	r6, r6, r0
438dcbac:	4da1      	ldr	r5, [pc, #644]	@ (0x438dce34)  ; =0x6c4d8b (signed 7097739)
438dcbae:	447d      	add	r5, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dcbb0:	4628      	mov	r0, r5
438dcbb2:	f0e8 efb4 	blx	0x439c5b1c
438dcbb6:	4aa0      	ldr	r2, [pc, #640]	@ (0x438dce38)  ; =0x3ee450 (signed 4121680)
438dcbb8:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcbbc:	447a      	add	r2, pc  ; -> VA 0x43ccb010 STR '%4X,'
438dcbbe:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcbc2:	4630      	mov	r0, r6
438dcbc4:	f0e5 f832 	bl	0x439c1c2c
438dcbc8:	4557      	cmp	r7, sl
438dcbca:	4406      	add	r6, r0
438dcbcc:	d1ee      	bne.n	0x438dcbac
438dcbce:	4628      	mov	r0, r5
438dcbd0:	4f9a      	ldr	r7, [pc, #616]	@ (0x438dce3c)  ; =0x6a0cd4 (signed 6950100)
438dcbd2:	f0e8 efa4 	blx	0x439c5b1c
438dcbd6:	4a9a      	ldr	r2, [pc, #616]	@ (0x438dce40)  ; =0x384bc7 (signed 3689415)
438dcbd8:	447f      	add	r7, pc  ; -> VA 0x43f7d8b0 [0x00000000, 0x00000000]
438dcbda:	f108 08ca 	add.w	r8, r8, #202	@ 0xca
438dcbde:	447a      	add	r2, pc  ; -> VA 0x43c617a9 [0x6976000a, 0x61757472]
438dcbe0:	37a2      	adds	r7, #162	@ 0xa2
438dcbe2:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcbe6:	4630      	mov	r0, r6
438dcbe8:	f0e5 f820 	bl	0x439c1c2c
438dcbec:	1836      	adds	r6, r6, r0
438dcbee:	4d95      	ldr	r5, [pc, #596]	@ (0x438dce44)  ; =0x6c4d49 (signed 7097673)
438dcbf0:	447d      	add	r5, pc  ; -> VA 0x43fa193d [0x00000000, 0x00000000]
438dcbf2:	4628      	mov	r0, r5
438dcbf4:	f0e8 ef92 	blx	0x439c5b1c
438dcbf8:	4a93      	ldr	r2, [pc, #588]	@ (0x438dce48)  ; =0x3ee40e (signed 4121614)
438dcbfa:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcbfe:	447a      	add	r2, pc  ; -> VA 0x43ccb010 STR '%4X,'
438dcc00:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcc04:	4630      	mov	r0, r6
438dcc06:	f0e5 f811 	bl	0x439c1c2c
438dcc0a:	4547      	cmp	r7, r8
438dcc0c:	4406      	add	r6, r0
438dcc0e:	d1ee      	bne.n	0x438dcbee
438dcc10:	4628      	mov	r0, r5
438dcc12:	4f8e      	ldr	r7, [pc, #568]	@ (0x438dce4c)  ; =0x62281a (signed 6432794)
438dcc14:	f0e8 ef82 	blx	0x439c5b1c
438dcc18:	4a8d      	ldr	r2, [pc, #564]	@ (0x438dce50)  ; =0x384b89 (signed 3689353)
438dcc1a:	447f      	add	r7, pc  ; -> VA 0x43eff438 [0x00000000, 0x00000000]
438dcc1c:	447a      	add	r2, pc  ; -> VA 0x43c617a9 [0x6976000a, 0x61757472]
438dcc1e:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcc22:	4630      	mov	r0, r6
438dcc24:	f0e5 f802 	bl	0x439c1c2c
438dcc28:	1830      	adds	r0, r6, r0
438dcc2a:	6038      	str	r0, [r7, #0]
438dcc2c:	4628      	mov	r0, r5
438dcc2e:	f0e8 ef76 	blx	0x439c5b1c
438dcc32:	f7fc fbb3 	bl	0x438d939c
438dcc36:	4b87      	ldr	r3, [pc, #540]	@ (0x438dce54)  ; =0x6c4c7d (signed 7097469)
438dcc38:	603d      	str	r5, [r7, #0]
438dcc3a:	447b      	add	r3, pc  ; -> VA 0x43fa18bb [0x00000000, 0x00000000]
438dcc3c:	781a      	ldrb	r2, [r3, #0]
438dcc3e:	3201      	adds	r2, #1
438dcc40:	b2d2      	uxtb	r2, r2
438dcc42:	701a      	strb	r2, [r3, #0]
438dcc44:	2a1a      	cmp	r2, #26
438dcc46:	d808      	bhi.n	0x438dcc5a
438dcc48:	4b68      	ldr	r3, [pc, #416]	@ (0x438dcdec)  ; =0x3030 (signed 12336)
438dcc4a:	9e0d      	ldr	r6, [sp, #52]	@ 0x34
438dcc4c:	58f1      	ldr	r1, [r6, r3]
438dcc4e:	4b82      	ldr	r3, [pc, #520]	@ (0x438dce58)  ; =0x341fd6 (signed 3416022)
438dcc50:	447b      	add	r3, pc  ; -> VA 0x43c1ec2a [0x10000001, 0x11000002]
438dcc52:	f833 3022 	ldrh.w	r3, [r3, r2, lsl #2]
438dcc56:	800b      	strh	r3, [r1, #0]
438dcc58:	e015      	b.n	0x438dcc86
438dcc5a:	4b80      	ldr	r3, [pc, #512]	@ (0x438dce5c)  ; =0x6c4c5a (signed 7097434)
438dcc5c:	447b      	add	r3, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dcc5e:	e724      	b.n	0x438dcaaa
438dcc60:	f7fc fb84 	bl	0x438d936c
438dcc64:	4a7e      	ldr	r2, [pc, #504]	@ (0x438dce60)  ; =0x6227ca (signed 6432714)
438dcc66:	2300      	movs	r3, #0
438dcc68:	9f0d      	ldr	r7, [sp, #52]	@ 0x34
438dcc6a:	447a      	add	r2, pc  ; -> VA 0x43eff438 [0x00000000, 0x00000000]
438dcc6c:	6013      	str	r3, [r2, #0]
438dcc6e:	4a7d      	ldr	r2, [pc, #500]	@ (0x438dce64)  ; =0x6c4c47 (signed 7097415)
438dcc70:	447a      	add	r2, pc  ; -> VA 0x43fa18bb [0x00000000, 0x00000000]
438dcc72:	7013      	strb	r3, [r2, #0]
438dcc74:	4a5c      	ldr	r2, [pc, #368]	@ (0x438dcde8)  ; =0x73fc (signed 29692)
438dcc76:	58ba      	ldr	r2, [r7, r2]
438dcc78:	7013      	strb	r3, [r2, #0]
438dcc7a:	4a5c      	ldr	r2, [pc, #368]	@ (0x438dcdec)  ; =0x3030 (signed 12336)
438dcc7c:	58ba      	ldr	r2, [r7, r2]
438dcc7e:	8013      	strh	r3, [r2, #0]
438dcc80:	4a79      	ldr	r2, [pc, #484]	@ (0x438dce68)  ; =0x6c4c34 (signed 7097396)
438dcc82:	447a      	add	r2, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dcc84:	7013      	strb	r3, [r2, #0]
438dcc86:	4b79      	ldr	r3, [pc, #484]	@ (0x438dce6c)  ; =0x6c4c2e (signed 7097390)
438dcc88:	447b      	add	r3, pc  ; -> VA 0x43fa18ba [0x00000000, 0x00000000]
438dcc8a:	781b      	ldrb	r3, [r3, #0]
438dcc8c:	bb1b      	cbnz	r3, 0x438dccd6
438dcc8e:	f899 3000 	ldrb.w	r3, [r9]
438dcc92:	3301      	adds	r3, #1
438dcc94:	e016      	b.n	0x438dccc4
438dcc96:	4b76      	ldr	r3, [pc, #472]	@ (0x438dce70)  ; =0x6c4c1d (signed 7097373)
438dcc98:	447b      	add	r3, pc  ; -> VA 0x43fa18b9 [0x00000000, 0x00000000]
438dcc9a:	781a      	ldrb	r2, [r3, #0]
438dcc9c:	3201      	adds	r2, #1
438dcc9e:	b2d2      	uxtb	r2, r2
438dcca0:	701a      	strb	r2, [r3, #0]
438dcca2:	2a2a      	cmp	r2, #42	@ 0x2a
438dcca4:	d80d      	bhi.n	0x438dccc2
438dcca6:	980d      	ldr	r0, [sp, #52]	@ 0x34
438dcca8:	2101      	movs	r1, #1
438dccaa:	4b48      	ldr	r3, [pc, #288]	@ (0x438dcdcc)  ; =0x799c (signed 31132)
438dccac:	58c3      	ldr	r3, [r0, r3]
438dccae:	7019      	strb	r1, [r3, #0]
438dccb0:	4b47      	ldr	r3, [pc, #284]	@ (0x438dcdd0)  ; =0x51d0 (signed 20944)
438dccb2:	58c1      	ldr	r1, [r0, r3]
438dccb4:	4b6f      	ldr	r3, [pc, #444]	@ (0x438dce74)  ; =0x2edbc6 (signed 3070918)
438dccb6:	447b      	add	r3, pc  ; -> VA 0x43bca880 [0x00000000, 0x00000000]
438dccb8:	f853 3032 	ldr.w	r3, [r3, r2, lsl #3]
438dccbc:	700b      	strb	r3, [r1, #0]
438dccbe:	2302      	movs	r3, #2
438dccc0:	e000      	b.n	0x438dccc4
438dccc2:	2304      	movs	r3, #4
438dccc4:	f889 3000 	strb.w	r3, [r9]
438dccc8:	e005      	b.n	0x438dccd6
438dccca:	4b6b      	ldr	r3, [pc, #428]	@ (0x438dce78)  ; =0x6c4be3 (signed 7097315)
438dcccc:	2200      	movs	r2, #0
438dccce:	f889 2000 	strb.w	r2, [r9]
438dccd2:	447b      	add	r3, pc  ; -> VA 0x43fa18b9 [0x00000000, 0x00000000]
438dccd4:	701a      	strb	r2, [r3, #0]
438dccd6:	a93a      	add	r1, sp, #232	@ 0xe8
438dccd8:	4620      	mov	r0, r4
438dccda:	c90e      	ldmia	r1, {r1, r2, r3}
438dccdc:	f7fc f924 	bl	0x438d8f28
438dcce0:	b031      	add	sp, #196	@ 0xc4
438dcce2:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
438dcce6:	4635      	mov	r5, r6
438dcce8:	f44f 5180 	mov.w	r1, #4096	@ 0x1000
438dccec:	f8ad 10ba 	strh.w	r1, [sp, #186]	@ 0xba
438dccf0:	461e      	mov	r6, r3
438dccf2:	f7fe bead 	b.w	0x438dba50
438dccf6:	2700      	movs	r7, #0
438dccf8:	e002      	b.n	0x438dcd00
438dccfa:	2700      	movs	r7, #0
438dccfc:	f7ff b96a 	b.w	0x438dbfd4
438dcd00:	f04f 0b00 	mov.w	fp, #0
438dcd04:	f7ff b9ae 	b.w	0x438dc064
438dcd08:	53a1      	strh	r1, [r4, r6]
438dcd0a:	006c      	lsls	r4, r5, #1
438dcd0c:	eac5 003e 			@ <UNDEFINED> instruction: 0xeac5003e
438dcd10:	5391      	strh	r1, [r2, r6]
438dcd12:	006c      	lsls	r4, r5, #1
438dcd14:	eabf 003e 			@ <UNDEFINED> instruction: 0xeabf003e
438dcd18:	5381      	strh	r1, [r0, r6]
438dcd1a:	006c      	lsls	r4, r5, #1
438dcd1c:	eab7 003e 			@ <UNDEFINED> instruction: 0xeab7003e
438dcd20:	5361      	strh	r1, [r4, r5]
438dcd22:	006c      	lsls	r4, r5, #1
438dcd24:	ea98 003e 	eors.w	r0, r8, lr, rrx
438dcd28:	ea9b 003e 	eors.w	r0, fp, lr, rrx
438dcd2c:	53b5      	strh	r5, [r6, r6]
438dcd2e:	006c      	lsls	r4, r5, #1
438dcd30:	f468 0038 	orn	r0, r8, #12058624	@ 0xb80000
438dcd34:	5391      	strh	r1, [r2, r6]
438dcd36:	006c      	lsls	r4, r5, #1
438dcd38:	ea4e 003e 	orr.w	r0, lr, lr, rrx
438dcd3c:	51c3      	str	r3, [r0, r7]
438dcd3e:	0038      	movs	r0, r7
438dcd40:	533f      	strh	r7, [r7, r4]
438dcd42:	006c      	lsls	r4, r5, #1
438dcd44:	e9fe 003e 	ldrd	r0, r0, [lr, #248]!	@ 0xf8
438dcd48:	5173      	str	r3, [r6, r5]
438dcd4a:	0038      	movs	r0, r7
438dcd4c:	52f1      	strh	r1, [r6, r3]
438dcd4e:	006c      	lsls	r4, r5, #1
438dcd50:	e9b0 003e 			@ <UNDEFINED> instruction: 0xe9b0003e
438dcd54:	5125      	str	r5, [r4, r4]
438dcd56:	0038      	movs	r0, r7
438dcd58:	52a3      	strh	r3, [r4, r2]
438dcd5a:	006c      	lsls	r4, r5, #1
438dcd5c:	e962 003e 	strd	r0, r0, [r2, #-248]!	@ 0xf8
438dcd60:	50d9      	str	r1, [r3, r3]
438dcd62:	0038      	movs	r0, r7
438dcd64:	5253      	strh	r3, [r2, r1]
438dcd66:	006c      	lsls	r4, r5, #1
438dcd68:	e912 003e 	ldmdb	r2, {r1, r2, r3, r4, r5}
438dcd6c:	508d      	str	r5, [r1, r2]
438dcd6e:	0038      	movs	r0, r7
438dcd70:	e8d9 003e 			@ <UNDEFINED> instruction: 0xe8d9003e
438dcd74:	e8c5 003e 			@ <UNDEFINED> instruction: 0xe8c5003e
438dcd78:	e8b7 003e 	ldmia.w	r7!, {r1, r2, r3, r4, r5}
438dcd7c:	e8a5 003e 	stmia.w	r5!, {r1, r2, r3, r4, r5}
438dcd80:	e891 003e 	ldmia.w	r1, {r1, r2, r3, r4, r5}
438dcd84:	e882 003e 	stmia.w	r2, {r1, r2, r3, r4, r5}
438dcd88:	e86f 003e 	strd	r0, r0, [pc], #-248	@ 0x438dcc94	@ 0xf8
438dcd8c:	e85b 003e 			@ <UNDEFINED> instruction: 0xe85b003e
438dcd90:	e845 003e 	strex	r0, r0, [r5, #248]	@ 0xf8
438dcd94:	e833 003e 			@ <UNDEFINED> instruction: 0xe833003e
438dcd98:	e819 003e 			@ <UNDEFINED> instruction: 0xe819003e
438dcd9c:	e809 003e 			@ <UNDEFINED> instruction: 0xe809003e
438dcda0:	e7fe      	b.n	0x438dcda0
438dcda2:	003e      	movs	r6, r7
438dcda4:	e7ef      	b.n	0x438dcd86
438dcda6:	003e      	movs	r6, r7
438dcda8:	e7e0      	b.n	0x438dcd6c
438dcdaa:	003e      	movs	r6, r7
438dcdac:	e816 003e 			@ <UNDEFINED> instruction: 0xe816003e
438dcdb0:	4f8b      	ldr	r7, [pc, #556]	@ (0x438dcfe0)  ; =0xb289fa8a (signed -1299580278)
438dcdb2:	006c      	lsls	r4, r5, #1
438dcdb4:	e806 003e 			@ <UNDEFINED> instruction: 0xe806003e
438dcdb8:	e859 003e 			@ <UNDEFINED> instruction: 0xe859003e
438dcdbc:	75d4      	strb	r4, [r2, #23]
438dcdbe:	0000      	movs	r0, r0
438dcdc0:	4ed2      	ldr	r6, [pc, #840]	@ (0x438dd10c)  ; =0x21ffe001 (signed 570417153)
438dcdc2:	006c      	lsls	r4, r5, #1
438dcdc4:	2c74      	cmp	r4, #116	@ 0x74
438dcdc6:	0000      	movs	r0, r0
438dcdc8:	4e87      	ldr	r6, [pc, #540]	@ (0x438dcfe8)  ; =0x46e2e000 (signed 1189273600)
438dcdca:	006c      	lsls	r4, r5, #1
438dcdcc:	799c      	ldrb	r4, [r3, #6]
438dcdce:	0000      	movs	r0, r0
438dcdd0:	51d0      	str	r0, [r2, r7]
438dcdd2:	0000      	movs	r0, r0
438dcdd4:	4e74      	ldr	r6, [pc, #464]	@ (0x438dcfa8)  ; =0xda0a4281 (signed -636861823)
438dcdd6:	006c      	lsls	r4, r5, #1
438dcdd8:	4e5a      	ldr	r6, [pc, #360]	@ (0x438dcf44)  ; =0xfb8bfa1f (signed -74712545)
438dcdda:	006c      	lsls	r4, r5, #1
438dcddc:	29c2      	cmp	r1, #194	@ 0xc2
438dcdde:	0062      	lsls	r2, r4, #1
438dcde0:	4e47      	ldr	r6, [pc, #284]	@ (0x438dcf00)  ; =0x46c32300 (signed 1187193600)
438dcde2:	006c      	lsls	r4, r5, #1
438dcde4:	4ebf      	ldr	r6, [pc, #764]	@ (0x438dd0e4)  ; =0x4ff0e92d (signed 1341188397)
438dcde6:	006c      	lsls	r4, r5, #1
438dcde8:	73fc      	strb	r4, [r7, #15]
438dcdea:	0000      	movs	r0, r0
438dcdec:	3030      	adds	r0, #48	@ 0x30
438dcdee:	0000      	movs	r0, r0
438dcdf0:	e781      	b.n	0x438dccf6
438dcdf2:	003e      	movs	r6, r7
438dcdf4:	4e12      	ldr	r6, [pc, #72]	@ (0x438dce40)  ; =0x384bc7 (signed 3689415)
438dcdf6:	006c      	lsls	r4, r5, #1
438dcdf8:	4e81      	ldr	r6, [pc, #516]	@ (0x438dd000)  ; =0x44500000 (signed 1146093568)
438dcdfa:	006c      	lsls	r4, r5, #1
438dcdfc:	2976      	cmp	r1, #118	@ 0x76
438dcdfe:	0062      	lsls	r2, r4, #1
438dce00:	e75c      	b.n	0x438dccbc
438dce02:	003e      	movs	r6, r7
438dce04:	4e55      	ldr	r6, [pc, #340]	@ (0x438dcf5c)  ; =0xbebc1 (signed 781249)
438dce06:	006c      	lsls	r4, r5, #1
438dce08:	0dc4      	lsrs	r4, r0, #23
438dce0a:	006a      	lsls	r2, r5, #1
438dce0c:	e516      	b.n	0x438dc83c
438dce0e:	003e      	movs	r6, r7
438dce10:	4c8b      	ldr	r4, [pc, #556]	@ (0x438dd040)  ; =0xb211b238 (signed -1307463112)
438dce12:	0038      	movs	r0, r7
438dce14:	4e0f      	ldr	r6, [pc, #60]	@ (0x438dce54)  ; =0x6c4c7d (signed 7097469)
438dce16:	006c      	lsls	r4, r5, #1
438dce18:	e4d4      	b.n	0x438dc7c4
438dce1a:	003e      	movs	r6, r7
438dce1c:	0d58      	lsrs	r0, r3, #21
438dce1e:	006a      	lsls	r2, r5, #1
438dce20:	4c4b      	ldr	r4, [pc, #300]	@ (0x438dcf50)  ; =0x6b30f44f (signed 1798370383)
438dce22:	0038      	movs	r0, r7
438dce24:	4dcd      	ldr	r5, [pc, #820]	@ (0x438dd15c)  ; =0xf8b10145 (signed -122617531)
438dce26:	006c      	lsls	r4, r5, #1
438dce28:	e492      	b.n	0x438dc750
438dce2a:	003e      	movs	r6, r7
438dce2c:	0d16      	lsrs	r6, r2, #20
438dce2e:	006a      	lsls	r2, r5, #1
438dce30:	4c09      	ldr	r4, [pc, #36]	@ (0x438dce58)  ; =0x341fd6 (signed 3416022)
438dce32:	0038      	movs	r0, r7
438dce34:	4d8b      	ldr	r5, [pc, #556]	@ (0x438dd064)  ; =0x4281b200 (signed 1115795968)
438dce36:	006c      	lsls	r4, r5, #1
438dce38:	e450      	b.n	0x438dc6dc
438dce3a:	003e      	movs	r6, r7
438dce3c:	0cd4      	lsrs	r4, r2, #19
438dce3e:	006a      	lsls	r2, r5, #1
438dce40:	4bc7      	ldr	r3, [pc, #796]	@ (0x438dd160)  ; =0x455110a4 (signed 1162940580)
438dce42:	0038      	movs	r0, r7
438dce44:	4d49      	ldr	r5, [pc, #292]	@ (0x438dcf6c)  ; =0x2100b289 (signed 553693833)
438dce46:	006c      	lsls	r4, r5, #1
438dce48:	e40e      	b.n	0x438dc668
438dce4a:	003e      	movs	r6, r7
438dce4c:	281a      	cmp	r0, #26
438dce4e:	0062      	lsls	r2, r4, #1
438dce50:	4b89      	ldr	r3, [pc, #548]	@ (0x438dd078)  ; =0x20a3f895 (signed 547616917)
438dce52:	0038      	movs	r0, r7
438dce54:	4c7d      	ldr	r4, [pc, #500]	@ (0x438dd04c)  ; =0xfa1f0a0a (signed -98629110)
438dce56:	006c      	lsls	r4, r5, #1
438dce58:	1fd6      	subs	r6, r2, #7
438dce5a:	0034      	movs	r4, r6
438dce5c:	4c5a      	ldr	r4, [pc, #360]	@ (0x438dcfc8)  ; =0x9e014644 (signed -1644083644)
438dce5e:	006c      	lsls	r4, r5, #1
438dce60:	27ca      	movs	r7, #202	@ 0xca
438dce62:	0062      	lsls	r2, r4, #1
438dce64:	4c47      	ldr	r4, [pc, #284]	@ (0x438dcf84)  ; =0xe004460b (signed -536590837)
438dce66:	006c      	lsls	r4, r5, #1
438dce68:	4c34      	ldr	r4, [pc, #208]	@ (0x438dcf3c)  ; =0xebc1448b (signed -339655541)
438dce6a:	006c      	lsls	r4, r5, #1
438dce6c:	4c2e      	ldr	r4, [pc, #184]	@ (0x438dcf28)  ; =0xb2a410a3 (signed -1297870685)
438dce6e:	006c      	lsls	r4, r5, #1
438dce70:	4c1d      	ldr	r4, [pc, #116]	@ (0x438dcee8)  ; =0x4651ff3f (signed 1179778879)
438dce72:	006c      	lsls	r4, r5, #1
438dce74:	dbc6      	blt.n	0x438dce04
438dce76:	002e      	movs	r6, r5
438dce78:	4be3      	ldr	r3, [pc, #908]	@ (0x438dd208)  ; =0x347eb04 (signed 55044868)
438dce7a:	006c      	lsls	r4, r5, #1
438dce7c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
