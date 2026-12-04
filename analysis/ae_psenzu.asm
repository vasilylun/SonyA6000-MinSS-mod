
firmware/unpacked/a6000_321/firmware.tar_unpacked/0700_part_image/dev/nflasha3_unpacked_unpacked/av-cam.bin:     file format binary


Disassembly of section .data:

438d9000 <.data+0x398000>:
438d9000:	f8a4 028a 	strh.w	r0, [r4, #650]	@ 0x28a
438d9004:	f24c f9e4 	bl	0x43b253d0
438d9008:	f8d6 32b4 	ldr.w	r3, [r6, #692]	@ 0x2b4
438d900c:	f8b4 1068 	ldrh.w	r1, [r4, #104]	@ 0x68
438d9010:	2b10      	cmp	r3, #16
438d9012:	f8a4 028a 	strh.w	r0, [r4, #650]	@ 0x28a
438d9016:	d001      	beq.n	0x438d901c
438d9018:	2b0e      	cmp	r3, #14
438d901a:	d10a      	bne.n	0x438d9032
438d901c:	f8b5 012c 	ldrh.w	r0, [r5, #300]	@ 0x12c
438d9020:	f8b4 206a 	ldrh.w	r2, [r4, #106]	@ 0x6a
438d9024:	f24c f9d4 	bl	0x43b253d0
438d9028:	f8a4 028c 	strh.w	r0, [r4, #652]	@ 0x28c
438d902c:	f8b5 012c 	ldrh.w	r0, [r5, #300]	@ 0x12c
438d9030:	e009      	b.n	0x438d9046
438d9032:	f8b5 0130 	ldrh.w	r0, [r5, #304]	@ 0x130
438d9036:	f8b4 206a 	ldrh.w	r2, [r4, #106]	@ 0x6a
438d903a:	f24c f9c9 	bl	0x43b253d0
438d903e:	f8a4 028c 	strh.w	r0, [r4, #652]	@ 0x28c
438d9042:	f8b5 012e 	ldrh.w	r0, [r5, #302]	@ 0x12e
438d9046:	f8b4 1064 	ldrh.w	r1, [r4, #100]	@ 0x64
438d904a:	f8b4 2066 	ldrh.w	r2, [r4, #102]	@ 0x66
438d904e:	f24c f9bf 	bl	0x43b253d0
438d9052:	4910      	ldr	r1, [pc, #64]	@ (0x438d9094)
438d9054:	4622      	mov	r2, r4
438d9056:	4479      	add	r1, pc
438d9058:	4605      	mov	r5, r0
438d905a:	4630      	mov	r0, r6
438d905c:	f24c fba8 	bl	0x43b257b0
438d9060:	490d      	ldr	r1, [pc, #52]	@ (0x438d9098)
438d9062:	4628      	mov	r0, r5
438d9064:	4622      	mov	r2, r4
438d9066:	4479      	add	r1, pc
438d9068:	f24c fa4b 	bl	0x43b25502
438d906c:	490b      	ldr	r1, [pc, #44]	@ (0x438d909c)
438d906e:	4630      	mov	r0, r6
438d9070:	4622      	mov	r2, r4
438d9072:	4479      	add	r1, pc
438d9074:	f24c fa63 	bl	0x43b2553e
438d9078:	4909      	ldr	r1, [pc, #36]	@ (0x438d90a0)
438d907a:	4630      	mov	r0, r6
438d907c:	4622      	mov	r2, r4
438d907e:	4479      	add	r1, pc
438d9080:	b005      	add	sp, #20
438d9082:	e8bd 40f0 	ldmia.w	sp!, {r4, r5, r6, r7, lr}
438d9086:	f24c ba9c 	b.w	0x43b255c2
438d908a:	bf00      	nop
438d908c:	5fac      	ldrsh	r4, [r5, r6]
438d908e:	0074      	lsls	r4, r6, #1
438d9090:	0414      	lsls	r4, r2, #16
438d9092:	0000      	movs	r0, r0
438d9094:	45f6      	cmp	lr, lr
438d9096:	006a      	lsls	r2, r5, #1
438d9098:	477c      	bxns	pc
438d909a:	006a      	lsls	r2, r5, #1
438d909c:	46a6      	mov	lr, r4
438d909e:	006a      	lsls	r2, r5, #1
438d90a0:	482e      	ldr	r0, [pc, #184]	@ (0x438d915c)
438d90a2:	006a      	lsls	r2, r5, #1
438d90a4:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
438d90a8:	f5ad 6dda 	sub.w	sp, sp, #1744	@ 0x6d0
438d90ac:	b083      	sub	sp, #12
438d90ae:	4690      	mov	r8, r2
438d90b0:	4606      	mov	r6, r0
438d90b2:	f240 22be 	movw	r2, #702	@ 0x2be
438d90b6:	a8b4      	add	r0, sp, #720	@ 0x2d0
438d90b8:	4699      	mov	r9, r3
438d90ba:	460f      	mov	r7, r1
438d90bc:	f8dd 56f8 	ldr.w	r5, [sp, #1784]	@ 0x6f8
438d90c0:	f8dd 46fc 	ldr.w	r4, [sp, #1788]	@ 0x6fc
438d90c4:	f0ec e92c 	blx	0x439c5320
438d90c8:	4641      	mov	r1, r8
438d90ca:	f44f 7234 	mov.w	r2, #720	@ 0x2d0
438d90ce:	4668      	mov	r0, sp
438d90d0:	f0ec e926 	blx	0x439c5320
438d90d4:	f50d 60b2 	add.w	r0, sp, #1424	@ 0x590
438d90d8:	4649      	mov	r1, r9
438d90da:	f44f 72a4 	mov.w	r2, #328	@ 0x148
438d90de:	f0ec e920 	blx	0x439c5320
438d90e2:	2300      	movs	r3, #0
438d90e4:	f04f 31ff 	mov.w	r1, #4294967295	@ 0xffffffff
438d90e8:	18e2      	adds	r2, r4, r3
438d90ea:	52e1      	strh	r1, [r4, r3]
438d90ec:	3304      	adds	r3, #4
438d90ee:	2100      	movs	r1, #0
438d90f0:	2b14      	cmp	r3, #20
438d90f2:	8051      	strh	r1, [r2, #2]
438d90f4:	d1f6      	bne.n	0x438d90e4
438d90f6:	f8b7 205c 	ldrh.w	r2, [r7, #92]	@ 0x5c
438d90fa:	abb4      	add	r3, sp, #720	@ 0x2d0
438d90fc:	4630      	mov	r0, r6
438d90fe:	4669      	mov	r1, sp
438d9100:	f8ad 212c 	strh.w	r2, [sp, #300]	@ 0x12c
438d9104:	f50d 62b2 	add.w	r2, sp, #1424	@ 0x590
438d9108:	f7ff ff0e 	bl	0x438d8f28
438d910c:	4b53      	ldr	r3, [pc, #332]	@ (0x438d925c)
438d910e:	447b      	add	r3, pc
438d9110:	429d      	cmp	r5, r3
438d9112:	d10b      	bne.n	0x438d912c
438d9114:	f8bd 344e 	ldrh.w	r3, [sp, #1102]	@ 0x44e
438d9118:	8023      	strh	r3, [r4, #0]
438d911a:	f8bd 1450 	ldrh.w	r1, [sp, #1104]	@ 0x450
438d911e:	80a1      	strh	r1, [r4, #4]
438d9120:	f8bd 2452 	ldrh.w	r2, [sp, #1106]	@ 0x452
438d9124:	8122      	strh	r2, [r4, #8]
438d9126:	f8bd 3454 	ldrh.w	r3, [sp, #1108]	@ 0x454
438d912a:	e036      	b.n	0x438d919a
438d912c:	4b4c      	ldr	r3, [pc, #304]	@ (0x438d9260)
438d912e:	447b      	add	r3, pc
438d9130:	429d      	cmp	r5, r3
438d9132:	d10f      	bne.n	0x438d9154
438d9134:	f8bd 2456 	ldrh.w	r2, [sp, #1110]	@ 0x456
438d9138:	8022      	strh	r2, [r4, #0]
438d913a:	f8bd 3458 	ldrh.w	r3, [sp, #1112]	@ 0x458
438d913e:	80a3      	strh	r3, [r4, #4]
438d9140:	f8bd 145a 	ldrh.w	r1, [sp, #1114]	@ 0x45a
438d9144:	8121      	strh	r1, [r4, #8]
438d9146:	f8bd 245c 	ldrh.w	r2, [sp, #1116]	@ 0x45c
438d914a:	81a2      	strh	r2, [r4, #12]
438d914c:	f8bd 312c 	ldrh.w	r3, [sp, #300]	@ 0x12c
438d9150:	8223      	strh	r3, [r4, #16]
438d9152:	e026      	b.n	0x438d91a2
438d9154:	4b43      	ldr	r3, [pc, #268]	@ (0x438d9264)
438d9156:	447b      	add	r3, pc
438d9158:	429d      	cmp	r5, r3
438d915a:	d10f      	bne.n	0x438d917c
438d915c:	f8bd 145e 	ldrh.w	r1, [sp, #1118]	@ 0x45e
438d9160:	8021      	strh	r1, [r4, #0]
438d9162:	f8bd 2460 	ldrh.w	r2, [sp, #1120]	@ 0x460
438d9166:	80a2      	strh	r2, [r4, #4]
438d9168:	f8bd 3462 	ldrh.w	r3, [sp, #1122]	@ 0x462
438d916c:	8123      	strh	r3, [r4, #8]
438d916e:	f8bd 1464 	ldrh.w	r1, [sp, #1124]	@ 0x464
438d9172:	81a1      	strh	r1, [r4, #12]
438d9174:	f8bd 212c 	ldrh.w	r2, [sp, #300]	@ 0x12c
438d9178:	8222      	strh	r2, [r4, #16]
438d917a:	e012      	b.n	0x438d91a2
438d917c:	4b3a      	ldr	r3, [pc, #232]	@ (0x438d9268)
438d917e:	447b      	add	r3, pc
438d9180:	429d      	cmp	r5, r3
438d9182:	d10e      	bne.n	0x438d91a2
438d9184:	f8bd 3406 	ldrh.w	r3, [sp, #1030]	@ 0x406
438d9188:	8023      	strh	r3, [r4, #0]
438d918a:	f8bd 1408 	ldrh.w	r1, [sp, #1032]	@ 0x408
438d918e:	80a1      	strh	r1, [r4, #4]
438d9190:	f8bd 240a 	ldrh.w	r2, [sp, #1034]	@ 0x40a
438d9194:	8122      	strh	r2, [r4, #8]
438d9196:	f8bd 340c 	ldrh.w	r3, [sp, #1036]	@ 0x40c
438d919a:	81a3      	strh	r3, [r4, #12]
438d919c:	f8bd 112c 	ldrh.w	r1, [sp, #300]	@ 0x12c
438d91a0:	8221      	strh	r1, [r4, #16]
438d91a2:	f8b7 705e 	ldrh.w	r7, [r7, #94]	@ 0x5e
438d91a6:	abb4      	add	r3, sp, #720	@ 0x2d0
438d91a8:	4630      	mov	r0, r6
438d91aa:	4669      	mov	r1, sp
438d91ac:	f50d 62b2 	add.w	r2, sp, #1424	@ 0x590
438d91b0:	f8ad 712c 	strh.w	r7, [sp, #300]	@ 0x12c
438d91b4:	f7ff feb8 	bl	0x438d8f28
438d91b8:	4b2c      	ldr	r3, [pc, #176]	@ (0x438d926c)
438d91ba:	447b      	add	r3, pc
438d91bc:	429d      	cmp	r5, r3
438d91be:	d10b      	bne.n	0x438d91d8
438d91c0:	f8bd 244e 	ldrh.w	r2, [sp, #1102]	@ 0x44e
438d91c4:	8062      	strh	r2, [r4, #2]
438d91c6:	f8bd 3450 	ldrh.w	r3, [sp, #1104]	@ 0x450
438d91ca:	80e3      	strh	r3, [r4, #6]
438d91cc:	f8bd 1452 	ldrh.w	r1, [sp, #1106]	@ 0x452
438d91d0:	8161      	strh	r1, [r4, #10]
438d91d2:	f8bd 2454 	ldrh.w	r2, [sp, #1108]	@ 0x454
438d91d6:	e036      	b.n	0x438d9246
438d91d8:	4b25      	ldr	r3, [pc, #148]	@ (0x438d9270)
438d91da:	447b      	add	r3, pc
438d91dc:	429d      	cmp	r5, r3
438d91de:	d10f      	bne.n	0x438d9200
438d91e0:	f8bd 1456 	ldrh.w	r1, [sp, #1110]	@ 0x456
438d91e4:	8061      	strh	r1, [r4, #2]
438d91e6:	f8bd 2458 	ldrh.w	r2, [sp, #1112]	@ 0x458
438d91ea:	80e2      	strh	r2, [r4, #6]
438d91ec:	f8bd 345a 	ldrh.w	r3, [sp, #1114]	@ 0x45a
438d91f0:	8163      	strh	r3, [r4, #10]
438d91f2:	f8bd 145c 	ldrh.w	r1, [sp, #1116]	@ 0x45c
438d91f6:	81e1      	strh	r1, [r4, #14]
438d91f8:	f8bd 212c 	ldrh.w	r2, [sp, #300]	@ 0x12c
438d91fc:	8262      	strh	r2, [r4, #18]
438d91fe:	e026      	b.n	0x438d924e
438d9200:	4b1c      	ldr	r3, [pc, #112]	@ (0x438d9274)
438d9202:	447b      	add	r3, pc
438d9204:	429d      	cmp	r5, r3
438d9206:	d10f      	bne.n	0x438d9228
438d9208:	f8bd 345e 	ldrh.w	r3, [sp, #1118]	@ 0x45e
438d920c:	8063      	strh	r3, [r4, #2]
438d920e:	f8bd 1460 	ldrh.w	r1, [sp, #1120]	@ 0x460
438d9212:	80e1      	strh	r1, [r4, #6]
438d9214:	f8bd 2462 	ldrh.w	r2, [sp, #1122]	@ 0x462
438d9218:	8162      	strh	r2, [r4, #10]
438d921a:	f8bd 3464 	ldrh.w	r3, [sp, #1124]	@ 0x464
438d921e:	81e3      	strh	r3, [r4, #14]
438d9220:	f8bd 112c 	ldrh.w	r1, [sp, #300]	@ 0x12c
438d9224:	8261      	strh	r1, [r4, #18]
438d9226:	e012      	b.n	0x438d924e
438d9228:	4b13      	ldr	r3, [pc, #76]	@ (0x438d9278)
438d922a:	447b      	add	r3, pc
438d922c:	429d      	cmp	r5, r3
438d922e:	d10e      	bne.n	0x438d924e
438d9230:	f8bd 2406 	ldrh.w	r2, [sp, #1030]	@ 0x406
438d9234:	8062      	strh	r2, [r4, #2]
438d9236:	f8bd 3408 	ldrh.w	r3, [sp, #1032]	@ 0x408
438d923a:	80e3      	strh	r3, [r4, #6]
438d923c:	f8bd 140a 	ldrh.w	r1, [sp, #1034]	@ 0x40a
438d9240:	8161      	strh	r1, [r4, #10]
438d9242:	f8bd 240c 	ldrh.w	r2, [sp, #1036]	@ 0x40c
438d9246:	81e2      	strh	r2, [r4, #14]
438d9248:	f8bd 312c 	ldrh.w	r3, [sp, #300]	@ 0x12c
438d924c:	8263      	strh	r3, [r4, #18]
438d924e:	f50d 7d37 	add.w	sp, sp, #732	@ 0x2dc
438d9252:	f50d 6d80 	add.w	sp, sp, #1024	@ 0x400
438d9256:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
438d925a:	bf00      	nop
438d925c:	453e      	cmp	r6, r7
438d925e:	006a      	lsls	r2, r5, #1
438d9260:	46b4      	mov	ip, r6
438d9262:	006a      	lsls	r2, r5, #1
438d9264:	45c2      	cmp	sl, r8
438d9266:	006a      	lsls	r2, r5, #1
438d9268:	472e      	bx	r5
438d926a:	006a      	lsls	r2, r5, #1
438d926c:	4492      	add	sl, r2
438d926e:	006a      	lsls	r2, r5, #1
438d9270:	4608      	mov	r0, r1
438d9272:	006a      	lsls	r2, r5, #1
438d9274:	4516      	cmp	r6, r2
438d9276:	006a      	lsls	r2, r5, #1
438d9278:	4682      	mov	sl, r0
438d927a:	006a      	lsls	r2, r5, #1
438d927c:	4b01      	ldr	r3, [pc, #4]	@ (0x438d9284)
438d927e:	f840 3c04 	str.w	r3, [r0, #-4]
438d9282:	4770      	bx	lr
438d9284:	013a      	lsls	r2, r7, #4
438d9286:	008f      	lsls	r7, r1, #2
438d9288:	e92d 47f3 	stmdb	sp!, {r0, r1, r4, r5, r6, r7, r8, r9, sl, lr}
438d928c:	2400      	movs	r4, #0
438d928e:	1f56      	subs	r6, r2, #5
438d9290:	4682      	mov	sl, r0
438d9292:	bf18      	it	ne
438d9294:	2601      	movne	r6, #1
438d9296:	460d      	mov	r5, r1
438d9298:	4617      	mov	r7, r2
438d929a:	9401      	str	r4, [sp, #4]
438d929c:	b14e      	cbz	r6, 0x438d92b2
438d929e:	b369      	cbz	r1, 0x438d92fc
438d92a0:	5d2b      	ldrb	r3, [r5, r4]
438d92a2:	b11b      	cbz	r3, 0x438d92ac
438d92a4:	2c80      	cmp	r4, #128	@ 0x80
438d92a6:	d001      	beq.n	0x438d92ac
438d92a8:	3401      	adds	r4, #1
438d92aa:	e7f9      	b.n	0x438d92a0
438d92ac:	f104 020d 	add.w	r2, r4, #13
438d92b0:	e001      	b.n	0x438d92b6
438d92b2:	4634      	mov	r4, r6
438d92b4:	220c      	movs	r2, #12
438d92b6:	4816      	ldr	r0, [pc, #88]	@ (0x438d9310)
438d92b8:	a901      	add	r1, sp, #4
438d92ba:	2301      	movs	r3, #1
438d92bc:	f488 f808 	bl	0x435612d0
438d92c0:	4680      	mov	r8, r0
438d92c2:	b9e8      	cbnz	r0, 0x438d9300
438d92c4:	f8dd 9004 	ldr.w	r9, [sp, #4]
438d92c8:	f8a9 7000 	strh.w	r7, [r9]
438d92cc:	f8a9 a002 	strh.w	sl, [r9, #2]
438d92d0:	b146      	cbz	r6, 0x438d92e4
438d92d2:	1c62      	adds	r2, r4, #1
438d92d4:	444c      	add	r4, r9
438d92d6:	f109 0008 	add.w	r0, r9, #8
438d92da:	4629      	mov	r1, r5
438d92dc:	f0ec fd36 	bl	0x439c5d4c
438d92e0:	f884 8008 	strb.w	r8, [r4, #8]
438d92e4:	9801      	ldr	r0, [sp, #4]
438d92e6:	f7ff ffc9 	bl	0x438d927c
438d92ea:	4809      	ldr	r0, [pc, #36]	@ (0x438d9310)
438d92ec:	9901      	ldr	r1, [sp, #4]
438d92ee:	f487 ff9b 	bl	0x43561228
438d92f2:	4680      	mov	r8, r0
438d92f4:	b920      	cbnz	r0, 0x438d9300
438d92f6:	f8d9 8004 	ldr.w	r8, [r9, #4]
438d92fa:	e001      	b.n	0x438d9300
438d92fc:	f8df 8014 	ldr.w	r8, [pc, #20]	@ 0x438d9314
438d9300:	9901      	ldr	r1, [sp, #4]
438d9302:	b111      	cbz	r1, 0x438d930a
438d9304:	4802      	ldr	r0, [pc, #8]	@ (0x438d9310)
438d9306:	f487 fff1 	bl	0x435612ec
438d930a:	4640      	mov	r0, r8
438d930c:	e8bd 87fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, r9, sl, pc}
438d9310:	013a      	lsls	r2, r7, #4
438d9312:	008f      	lsls	r7, r1, #2
438d9314:	fc00 ffff 	stc2	15, cr15, [r0], {255}	@ 0xff
438d9318:	4a0f      	ldr	r2, [pc, #60]	@ (0x438d9358)
438d931a:	b510      	push	{r4, lr}
438d931c:	447a      	add	r2, pc
438d931e:	b0c0      	sub	sp, #256	@ 0x100
438d9320:	4c0e      	ldr	r4, [pc, #56]	@ (0x438d935c)
438d9322:	8813      	ldrh	r3, [r2, #0]
438d9324:	4668      	mov	r0, sp
438d9326:	447c      	add	r4, pc
438d9328:	1c59      	adds	r1, r3, #1
438d932a:	8011      	strh	r1, [r2, #0]
438d932c:	4a0c      	ldr	r2, [pc, #48]	@ (0x438d9360)
438d932e:	f44f 7180 	mov.w	r1, #256	@ 0x100
438d9332:	447a      	add	r2, pc
438d9334:	f0e8 fc7a 	bl	0x439c1c2c
438d9338:	4b0a      	ldr	r3, [pc, #40]	@ (0x438d9364)
438d933a:	4669      	mov	r1, sp
438d933c:	2204      	movs	r2, #4
438d933e:	58e3      	ldr	r3, [r4, r3]
438d9340:	8b98      	ldrh	r0, [r3, #28]
438d9342:	2800      	cmp	r0, #0
438d9344:	bf08      	it	eq
438d9346:	2003      	moveq	r0, #3
438d9348:	f7ff ff9e 	bl	0x438d9288
438d934c:	4b06      	ldr	r3, [pc, #24]	@ (0x438d9368)
438d934e:	58e3      	ldr	r3, [r4, r3]
438d9350:	8018      	strh	r0, [r3, #0]
438d9352:	b040      	add	sp, #256	@ 0x100
438d9354:	bd10      	pop	{r4, pc}
438d9356:	bf00      	nop
438d9358:	43fa      	mvns	r2, r7
438d935a:	006a      	lsls	r2, r5, #1
438d935c:	5bba      	ldrh	r2, [r7, r6]
438d935e:	0074      	lsls	r4, r6, #1
438d9360:	c4c2      	stmia	r4!, {r1, r6, r7}
438d9362:	003d      	movs	r5, r7
438d9364:	0aac      	lsrs	r4, r5, #10
438d9366:	0000      	movs	r0, r0
438d9368:	08cc      	lsrs	r4, r1, #3
438d936a:	0000      	movs	r0, r0
438d936c:	b510      	push	{r4, lr}
438d936e:	2100      	movs	r1, #0
438d9370:	4c07      	ldr	r4, [pc, #28]	@ (0x438d9390)
438d9372:	2205      	movs	r2, #5
438d9374:	4b07      	ldr	r3, [pc, #28]	@ (0x438d9394)
438d9376:	447c      	add	r4, pc
438d9378:	58e3      	ldr	r3, [r4, r3]
438d937a:	8b98      	ldrh	r0, [r3, #28]
438d937c:	2800      	cmp	r0, #0
438d937e:	bf08      	it	eq
438d9380:	2003      	moveq	r0, #3
438d9382:	f7ff ff81 	bl	0x438d9288
438d9386:	4b04      	ldr	r3, [pc, #16]	@ (0x438d9398)
438d9388:	58e3      	ldr	r3, [r4, r3]
438d938a:	8018      	strh	r0, [r3, #0]
438d938c:	bd10      	pop	{r4, pc}
438d938e:	bf00      	nop
438d9390:	5b6a      	ldrh	r2, [r5, r5]
438d9392:	0074      	lsls	r4, r6, #1
438d9394:	0aac      	lsrs	r4, r5, #10
438d9396:	0000      	movs	r0, r0
438d9398:	31bc      	adds	r1, #188	@ 0xbc
438d939a:	0000      	movs	r0, r0
438d939c:	e92d 41f3 	stmdb	sp!, {r0, r1, r4, r5, r6, r7, r8, lr}
438d93a0:	4606      	mov	r6, r0
438d93a2:	4c35      	ldr	r4, [pc, #212]	@ (0x438d9478)
438d93a4:	4b35      	ldr	r3, [pc, #212]	@ (0x438d947c)
438d93a6:	447c      	add	r4, pc
438d93a8:	58e3      	ldr	r3, [r4, r3]
438d93aa:	8b9f      	ldrh	r7, [r3, #28]
438d93ac:	f893 801e 	ldrb.w	r8, [r3, #30]
438d93b0:	2f00      	cmp	r7, #0
438d93b2:	bf08      	it	eq
438d93b4:	2703      	moveq	r7, #3
438d93b6:	f1b8 0f00 	cmp.w	r8, #0
438d93ba:	bf08      	it	eq
438d93bc:	f04f 0804 	moveq.w	r8, #4
438d93c0:	2800      	cmp	r0, #0
438d93c2:	d041      	beq.n	0x438d9448
438d93c4:	4829      	ldr	r0, [pc, #164]	@ (0x438d946c)
438d93c6:	a901      	add	r1, sp, #4
438d93c8:	f106 0220 	add.w	r2, r6, #32
438d93cc:	2300      	movs	r3, #0
438d93ce:	f487 ff7f 	bl	0x435612d0
438d93d2:	4605      	mov	r5, r0
438d93d4:	b9d0      	cbnz	r0, 0x438d940c
438d93d6:	9d01      	ldr	r5, [sp, #4]
438d93d8:	2202      	movs	r2, #2
438d93da:	f105 0010 	add.w	r0, r5, #16
438d93de:	802a      	strh	r2, [r5, #0]
438d93e0:	806f      	strh	r7, [r5, #2]
438d93e2:	f8c5 8004 	str.w	r8, [r5, #4]
438d93e6:	60ae      	str	r6, [r5, #8]
438d93e8:	f7ff fd7c 	bl	0x438d8ee4
438d93ec:	4924      	ldr	r1, [pc, #144]	@ (0x438d9480)
438d93ee:	4632      	mov	r2, r6
438d93f0:	f105 0018 	add.w	r0, r5, #24
438d93f4:	4479      	add	r1, pc
438d93f6:	f0eb ef94 	blx	0x439c5320
438d93fa:	9801      	ldr	r0, [sp, #4]
438d93fc:	f7ff ff3e 	bl	0x438d927c
438d9400:	481a      	ldr	r0, [pc, #104]	@ (0x438d946c)
438d9402:	9901      	ldr	r1, [sp, #4]
438d9404:	f487 ff02 	bl	0x4356120c
438d9408:	4605      	mov	r5, r0
438d940a:	b1f0      	cbz	r0, 0x438d944a
438d940c:	4818      	ldr	r0, [pc, #96]	@ (0x438d9470)
438d940e:	a901      	add	r1, sp, #4
438d9410:	2220      	movs	r2, #32
438d9412:	2300      	movs	r3, #0
438d9414:	f487 ff5c 	bl	0x435612d0
438d9418:	b9b8      	cbnz	r0, 0x438d944a
438d941a:	9b01      	ldr	r3, [sp, #4]
438d941c:	220f      	movs	r2, #15
438d941e:	6098      	str	r0, [r3, #8]
438d9420:	f103 0010 	add.w	r0, r3, #16
438d9424:	801a      	strh	r2, [r3, #0]
438d9426:	805f      	strh	r7, [r3, #2]
438d9428:	f8c3 8004 	str.w	r8, [r3, #4]
438d942c:	f7ff fd5a 	bl	0x438d8ee4
438d9430:	9801      	ldr	r0, [sp, #4]
438d9432:	f7ff ff23 	bl	0x438d927c
438d9436:	9901      	ldr	r1, [sp, #4]
438d9438:	480d      	ldr	r0, [pc, #52]	@ (0x438d9470)
438d943a:	f487 fef5 	bl	0x43561228
438d943e:	9901      	ldr	r1, [sp, #4]
438d9440:	480b      	ldr	r0, [pc, #44]	@ (0x438d9470)
438d9442:	f487 ff53 	bl	0x435612ec
438d9446:	e000      	b.n	0x438d944a
438d9448:	4d0a      	ldr	r5, [pc, #40]	@ (0x438d9474)
438d944a:	4b0e      	ldr	r3, [pc, #56]	@ (0x438d9484)
438d944c:	b2ad      	uxth	r5, r5
438d944e:	58e3      	ldr	r3, [r4, r3]
438d9450:	801d      	strh	r5, [r3, #0]
438d9452:	b125      	cbz	r5, 0x438d945e
438d9454:	4b0c      	ldr	r3, [pc, #48]	@ (0x438d9488)
438d9456:	58e3      	ldr	r3, [r4, r3]
438d9458:	881a      	ldrh	r2, [r3, #0]
438d945a:	3201      	adds	r2, #1
438d945c:	801a      	strh	r2, [r3, #0]
438d945e:	4b0b      	ldr	r3, [pc, #44]	@ (0x438d948c)
438d9460:	447b      	add	r3, pc
438d9462:	681a      	ldr	r2, [r3, #0]
438d9464:	3201      	adds	r2, #1
438d9466:	601a      	str	r2, [r3, #0]
438d9468:	e8bd 81fc 	ldmia.w	sp!, {r2, r3, r4, r5, r6, r7, r8, pc}
438d946c:	013a      	lsls	r2, r7, #4
438d946e:	008f      	lsls	r7, r1, #2
438d9470:	0313      	lsls	r3, r2, #12
438d9472:	008f      	lsls	r7, r1, #2
438d9474:	fc00 ffff 	stc2	15, cr15, [r0], {255}	@ 0xff
438d9478:	5b3a      	ldrh	r2, [r7, r4]
438d947a:	0074      	lsls	r4, r6, #1
438d947c:	0aac      	lsrs	r4, r5, #10
438d947e:	0000      	movs	r0, r0
438d9480:	8545      	strh	r5, [r0, #42]	@ 0x2a
438d9482:	006c      	lsls	r4, r5, #1
438d9484:	2c00      	cmp	r4, #0
438d9486:	0000      	movs	r0, r0
438d9488:	0688      	lsls	r0, r1, #26
438d948a:	0000      	movs	r0, r0
438d948c:	5fd8      	ldrsh	r0, [r3, r7]
438d948e:	0062      	lsls	r2, r4, #1
438d9490:	b570      	push	{r4, r5, r6, lr}
438d9492:	f44f 6500 	mov.w	r5, #2048	@ 0x800
438d9496:	4c0a      	ldr	r4, [pc, #40]	@ (0x438d94c0)
438d9498:	2100      	movs	r1, #0
438d949a:	462a      	mov	r2, r5
438d949c:	447c      	add	r4, pc
438d949e:	4620      	mov	r0, r4
438d94a0:	f0ec eab0 	blx	0x439c5a04
438d94a4:	4a07      	ldr	r2, [pc, #28]	@ (0x438d94c4)
438d94a6:	4629      	mov	r1, r5
438d94a8:	4620      	mov	r0, r4
438d94aa:	447a      	add	r2, pc
438d94ac:	f0e8 fbbe 	bl	0x439c1c2c
438d94b0:	4620      	mov	r0, r4
438d94b2:	f0ec eb34 	blx	0x439c5b1c
438d94b6:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
438d94ba:	f7ff bf6f 	b.w	0x438d939c
438d94be:	bf00      	nop
438d94c0:	849d      	strh	r5, [r3, #36]	@ 0x24
438d94c2:	006c      	lsls	r4, r5, #1
438d94c4:	1a65      	subs	r5, r4, r1
438d94c6:	003f      	movs	r7, r7
438d94c8:	4b01      	ldr	r3, [pc, #4]	@ (0x438d94d0)
438d94ca:	447b      	add	r3, pc
438d94cc:	7818      	ldrb	r0, [r3, #0]
438d94ce:	4770      	bx	lr
438d94d0:	8c6f      	ldrh	r7, [r5, #34]	@ 0x22
438d94d2:	006c      	lsls	r4, r5, #1
438d94d4:	b570      	push	{r4, r5, r6, lr}
438d94d6:	461d      	mov	r5, r3
438d94d8:	2300      	movs	r3, #0
438d94da:	4614      	mov	r4, r2
438d94dc:	461a      	mov	r2, r3
438d94de:	4e12      	ldr	r6, [pc, #72]	@ (0x438d9528)
438d94e0:	447e      	add	r6, pc
438d94e2:	5af6      	ldrh	r6, [r6, r3]
438d94e4:	4286      	cmp	r6, r0
438d94e6:	d204      	bcs.n	0x438d94f2
438d94e8:	3201      	adds	r2, #1
438d94ea:	3304      	adds	r3, #4
438d94ec:	b2d2      	uxtb	r2, r2
438d94ee:	2a1b      	cmp	r2, #27
438d94f0:	d1f5      	bne.n	0x438d94de
438d94f2:	1852      	adds	r2, r2, r1
438d94f4:	201a      	movs	r0, #26
438d94f6:	2100      	movs	r1, #0
438d94f8:	b2d2      	uxtb	r2, r2
438d94fa:	f212 ffe1 	bl	0x43aec4c0
438d94fe:	4b0b      	ldr	r3, [pc, #44]	@ (0x438d952c)
438d9500:	447b      	add	r3, pc
438d9502:	b240      	sxtb	r0, r0
438d9504:	eb03 0380 	add.w	r3, r3, r0, lsl #2
438d9508:	885a      	ldrh	r2, [r3, #2]
438d950a:	b114      	cbz	r4, 0x438d9512
438d950c:	42a5      	cmp	r5, r4
438d950e:	d808      	bhi.n	0x438d9522
438d9510:	e001      	b.n	0x438d9516
438d9512:	f64f 74ff 	movw	r4, #65535	@ 0xffff
438d9516:	4620      	mov	r0, r4
438d9518:	4629      	mov	r1, r5
438d951a:	e8bd 4070 	ldmia.w	sp!, {r4, r5, r6, lr}
438d951e:	f201 bdd8 	b.w	0x43adb0d2
438d9522:	4610      	mov	r0, r2
438d9524:	bd70      	pop	{r4, r5, r6, pc}
438d9526:	bf00      	nop
438d9528:	5746      	ldrsb	r6, [r0, r5]
438d952a:	0034      	movs	r4, r6
438d952c:	5726      	ldrsb	r6, [r4, r4]
438d952e:	0034      	movs	r4, r6
438d9530:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438d9534:	b08d      	sub	sp, #52	@ 0x34
438d9536:	4604      	mov	r4, r0
438d9538:	20ff      	movs	r0, #255	@ 0xff
438d953a:	460d      	mov	r5, r1
438d953c:	461f      	mov	r7, r3
438d953e:	9201      	str	r2, [sp, #4]
438d9540:	f8bd 9058 	ldrh.w	r9, [sp, #88]	@ 0x58
438d9544:	f22d ffb2 	bl	0x43b074ac
438d9548:	f8df 672c 	ldr.w	r6, [pc, #1836]	@ 0x438d9c78
438d954c:	f894 b62a 	ldrb.w	fp, [r4, #1578]	@ 0x62a
438d9550:	447e      	add	r6, pc
438d9552:	4680      	mov	r8, r0
438d9554:	4620      	mov	r0, r4
438d9556:	f7ff fc65 	bl	0x438d8e24
438d955a:	2300      	movs	r3, #0
438d955c:	f885 329e 	strb.w	r3, [r5, #670]	@ 0x29e
438d9560:	f8a5 32a0 	strh.w	r3, [r5, #672]	@ 0x2a0
438d9564:	f8df 3714 	ldr.w	r3, [pc, #1812]	@ 0x438d9c7c
438d9568:	9a01      	ldr	r2, [sp, #4]
438d956a:	9002      	str	r0, [sp, #8]
438d956c:	58f3      	ldr	r3, [r6, r3]
438d956e:	469a      	mov	sl, r3
438d9570:	f893 1050 	ldrb.w	r1, [r3, #80]	@ 0x50
438d9574:	b1c1      	cbz	r1, 0x438d95a8
438d9576:	7813      	ldrb	r3, [r2, #0]
438d9578:	2b01      	cmp	r3, #1
438d957a:	d115      	bne.n	0x438d95a8
438d957c:	f8d4 3348 	ldr.w	r3, [r4, #840]	@ 0x348
438d9580:	3b03      	subs	r3, #3
438d9582:	2b01      	cmp	r3, #1
438d9584:	d810      	bhi.n	0x438d95a8
438d9586:	f8d4 32b4 	ldr.w	r3, [r4, #692]	@ 0x2b4
438d958a:	3b02      	subs	r3, #2
438d958c:	2b01      	cmp	r3, #1
438d958e:	d90b      	bls.n	0x438d95a8
438d9590:	7dab      	ldrb	r3, [r5, #22]
438d9592:	b94b      	cbnz	r3, 0x438d95a8
438d9594:	f8d4 3330 	ldr.w	r3, [r4, #816]	@ 0x330
438d9598:	2b00      	cmp	r3, #0
438d959a:	f000 8368 	beq.w	0x438d9c6e
438d959e:	f8d4 232c 	ldr.w	r2, [r4, #812]	@ 0x32c
438d95a2:	4293      	cmp	r3, r2
438d95a4:	f040 8363 	bne.w	0x438d9c6e
438d95a8:	f8df 36d4 	ldr.w	r3, [pc, #1748]	@ 0x438d9c80
438d95ac:	58f3      	ldr	r3, [r6, r3]
438d95ae:	7e9a      	ldrb	r2, [r3, #26]
438d95b0:	9303      	str	r3, [sp, #12]
438d95b2:	3a01      	subs	r2, #1
438d95b4:	b2d2      	uxtb	r2, r2
438d95b6:	2a01      	cmp	r2, #1
438d95b8:	f240 8355 	bls.w	0x438d9c66
438d95bc:	f8d4 33e4 	ldr.w	r3, [r4, #996]	@ 0x3e4
438d95c0:	2b01      	cmp	r3, #1
438d95c2:	d110      	bne.n	0x438d95e6
438d95c4:	f8d4 249c 	ldr.w	r2, [r4, #1180]	@ 0x49c
438d95c8:	f5c8 53e0 	rsb	r3, r8, #7168	@ 0x1c00
438d95cc:	b912      	cbnz	r2, 0x438d95d4
438d95ce:	b29a      	uxth	r2, r3
438d95d0:	4613      	mov	r3, r2
438d95d2:	e004      	b.n	0x438d95de
438d95d4:	f5c8 58e8 	rsb	r8, r8, #7424	@ 0x1d00
438d95d8:	b29b      	uxth	r3, r3
438d95da:	fa1f f288 	uxth.w	r2, r8
438d95de:	f241 40e8 	movw	r0, #5352	@ 0x14e8
438d95e2:	4683      	mov	fp, r0
438d95e4:	e12b      	b.n	0x438d983e
438d95e6:	2105      	movs	r1, #5
438d95e8:	f00b 000f 	and.w	r0, fp, #15
438d95ec:	f486 fbbc 	bl	0x4355fd68
438d95f0:	9a03      	ldr	r2, [sp, #12]
438d95f2:	ea4f 1b1b 	mov.w	fp, fp, lsr #4
438d95f6:	7b53      	ldrb	r3, [r2, #13]
438d95f8:	eb0b 0b4b 	add.w	fp, fp, fp, lsl #1
438d95fc:	2b01      	cmp	r3, #1
438d95fe:	4483      	add	fp, r0
438d9600:	fa5f f18b 	uxtb.w	r1, fp
438d9604:	d16d      	bne.n	0x438d96e2
438d9606:	9b02      	ldr	r3, [sp, #8]
438d9608:	2b2a      	cmp	r3, #42	@ 0x2a
438d960a:	f200 80e4 	bhi.w	0x438d97d6
438d960e:	e8df f013 	tbh	[pc, r3, lsl #1]
438d9612:	005b      	lsls	r3, r3, #1
438d9614:	005b      	lsls	r3, r3, #1
438d9616:	0056      	lsls	r6, r2, #1
438d9618:	00e2      	lsls	r2, r4, #3
438d961a:	00e2      	lsls	r2, r4, #3
438d961c:	0032      	movs	r2, r6
438d961e:	0032      	movs	r2, r6
438d9620:	00e2      	lsls	r2, r4, #3
438d9622:	0032      	movs	r2, r6
438d9624:	0032      	movs	r2, r6
438d9626:	00e2      	lsls	r2, r4, #3
438d9628:	00e2      	lsls	r2, r4, #3
438d962a:	0032      	movs	r2, r6
438d962c:	00e2      	lsls	r2, r4, #3
438d962e:	00e2      	lsls	r2, r4, #3
438d9630:	00e2      	lsls	r2, r4, #3
438d9632:	00e2      	lsls	r2, r4, #3
438d9634:	003b      	movs	r3, r7
438d9636:	004a      	lsls	r2, r1, #1
438d9638:	004d      	lsls	r5, r1, #1
438d963a:	00e2      	lsls	r2, r4, #3
438d963c:	0032      	movs	r2, r6
438d963e:	0032      	movs	r2, r6
438d9640:	00e2      	lsls	r2, r4, #3
438d9642:	00e2      	lsls	r2, r4, #3
438d9644:	00e2      	lsls	r2, r4, #3
438d9646:	00e2      	lsls	r2, r4, #3
438d9648:	0032      	movs	r2, r6
438d964a:	0032      	movs	r2, r6
438d964c:	0032      	movs	r2, r6
438d964e:	002b      	movs	r3, r5
438d9650:	00e2      	lsls	r2, r4, #3
438d9652:	00e2      	lsls	r2, r4, #3
438d9654:	00e2      	lsls	r2, r4, #3
438d9656:	00e2      	lsls	r2, r4, #3
438d9658:	00e2      	lsls	r2, r4, #3
438d965a:	0032      	movs	r2, r6
438d965c:	0032      	movs	r2, r6
438d965e:	00e2      	lsls	r2, r4, #3
438d9660:	00e2      	lsls	r2, r4, #3
438d9662:	00e2      	lsls	r2, r4, #3
438d9664:	00e2      	lsls	r2, r4, #3
438d9666:	0032      	movs	r2, r6
438d9668:	4648      	mov	r0, r9
438d966a:	f5c8 58d0 	rsb	r8, r8, #6656	@ 0x1a00
438d966e:	f248 f99d 	bl	0x43b219ac
438d9672:	4683      	mov	fp, r0
438d9674:	e0aa      	b.n	0x438d97cc
438d9676:	4648      	mov	r0, r9
438d9678:	f248 f998 	bl	0x43b219ac
438d967c:	f5c8 52e0 	rsb	r2, r8, #7168	@ 0x1c00
438d9680:	f5c8 58e8 	rsb	r8, r8, #7424	@ 0x1d00
438d9684:	b292      	uxth	r2, r2
438d9686:	e027      	b.n	0x438d96d8
438d9688:	4648      	mov	r0, r9
438d968a:	f248 f987 	bl	0x43b2199c
438d968e:	4683      	mov	fp, r0
438d9690:	4648      	mov	r0, r9
438d9692:	f248 f98b 	bl	0x43b219ac
438d9696:	f5c8 52d8 	rsb	r2, r8, #6912	@ 0x1b00
438d969a:	f5c8 58e8 	rsb	r8, r8, #7424	@ 0x1d00
438d969e:	b292      	uxth	r2, r2
438d96a0:	fa1f f388 	uxth.w	r3, r8
438d96a4:	e09b      	b.n	0x438d97de
438d96a6:	f5c8 58d0 	rsb	r8, r8, #6656	@ 0x1a00
438d96aa:	e001      	b.n	0x438d96b0
438d96ac:	f5c8 58d8 	rsb	r8, r8, #6912	@ 0x1b00
438d96b0:	fa1f f288 	uxth.w	r2, r8
438d96b4:	f241 70f8 	movw	r0, #6136	@ 0x17f8
438d96b8:	4613      	mov	r3, r2
438d96ba:	4683      	mov	fp, r0
438d96bc:	e08f      	b.n	0x438d97de
438d96be:	f8d4 3448 	ldr.w	r3, [r4, #1096]	@ 0x448
438d96c2:	2b01      	cmp	r3, #1
438d96c4:	f040 8087 	bne.w	0x438d97d6
438d96c8:	4648      	mov	r0, r9
438d96ca:	f248 f96f 	bl	0x43b219ac
438d96ce:	f5c8 52c0 	rsb	r2, r8, #6144	@ 0x1800
438d96d2:	f5c8 58d0 	rsb	r8, r8, #6656	@ 0x1a00
438d96d6:	b292      	uxth	r2, r2
438d96d8:	fa1f f388 	uxth.w	r3, r8
438d96dc:	f44f 5b98 	mov.w	fp, #4864	@ 0x1300
438d96e0:	e07d      	b.n	0x438d97de
438d96e2:	f8dd c008 	ldr.w	ip, [sp, #8]
438d96e6:	f1bc 0f2a 	cmp.w	ip, #42	@ 0x2a
438d96ea:	d85c      	bhi.n	0x438d97a6
438d96ec:	e8df f00c 	tbb	[pc, ip]
438d96f0:	4252      	negs	r2, r2
438d96f2:	5b4e      	ldrh	r6, [r1, r5]
438d96f4:	525b      	strh	r3, [r3, r1]
438d96f6:	5b52      	ldrh	r2, [r2, r5]
438d96f8:	5252      	strh	r2, [r2, r1]
438d96fa:	5b5b      	ldrh	r3, [r3, r5]
438d96fc:	5b52      	ldrh	r2, [r2, r5]
438d96fe:	5b5b      	ldrh	r3, [r3, r5]
438d9700:	165b      	asrs	r3, r3, #25
438d9702:	2724      	movs	r7, #36	@ 0x24
438d9704:	525b      	strh	r3, [r3, r1]
438d9706:	5b52      	ldrh	r2, [r2, r5]
438d9708:	5b5b      	ldrh	r3, [r3, r5]
438d970a:	5235      	strh	r5, [r6, r0]
438d970c:	5252      	strh	r2, [r2, r1]
438d970e:	5b52      	ldrh	r2, [r2, r5]
438d9710:	5b5b      	ldrh	r3, [r3, r5]
438d9712:	5b5b      	ldrh	r3, [r3, r5]
438d9714:	5252      	strh	r2, [r2, r1]
438d9716:	5b5b      	ldrh	r3, [r3, r5]
438d9718:	5b5b      	ldrh	r3, [r3, r5]
438d971a:	0052      	lsls	r2, r2, #1
438d971c:	4648      	mov	r0, r9
438d971e:	f248 f93d 	bl	0x43b2199c
438d9722:	4683      	mov	fp, r0
438d9724:	4648      	mov	r0, r9
438d9726:	f248 f941 	bl	0x43b219ac
438d972a:	f5c8 52d8 	rsb	r2, r8, #6912	@ 0x1b00
438d972e:	f5c8 53e8 	rsb	r3, r8, #7424	@ 0x1d00
438d9732:	b292      	uxth	r2, r2
438d9734:	b29b      	uxth	r3, r3
438d9736:	e03a      	b.n	0x438d97ae
438d9738:	f5c8 52d8 	rsb	r2, r8, #6912	@ 0x1b00
438d973c:	e004      	b.n	0x438d9748
438d973e:	f8d4 349c 	ldr.w	r3, [r4, #1180]	@ 0x49c
438d9742:	b93b      	cbnz	r3, 0x438d9754
438d9744:	f5c8 52e0 	rsb	r2, r8, #7168	@ 0x1c00
438d9748:	b292      	uxth	r2, r2
438d974a:	f241 70f8 	movw	r0, #6136	@ 0x17f8
438d974e:	4613      	mov	r3, r2
438d9750:	4683      	mov	fp, r0
438d9752:	e02c      	b.n	0x438d97ae
438d9754:	f5c8 52e8 	rsb	r2, r8, #7424	@ 0x1d00
438d9758:	e7f6      	b.n	0x438d9748
438d975a:	4648      	mov	r0, r9
438d975c:	f248 f926 	bl	0x43b219ac
438d9760:	f5c8 52e0 	rsb	r2, r8, #7168	@ 0x1c00
438d9764:	f5c8 53e8 	rsb	r3, r8, #7424	@ 0x1d00
438d9768:	b292      	uxth	r2, r2
438d976a:	b29b      	uxth	r3, r3
438d976c:	4683      	mov	fp, r0
438d976e:	f241 60a5 	movw	r0, #5797	@ 0x16a5
438d9772:	e01c      	b.n	0x438d97ae
438d9774:	4648      	mov	r0, r9
438d9776:	f44f 5b80 	mov.w	fp, #4096	@ 0x1000
438d977a:	f248 f917 	bl	0x43b219ac
438d977e:	f5c8 52e0 	rsb	r2, r8, #7168	@ 0x1c00
438d9782:	f5c8 53e8 	rsb	r3, r8, #7424	@ 0x1d00
438d9786:	b292      	uxth	r2, r2
438d9788:	b29b      	uxth	r3, r3
438d978a:	e010      	b.n	0x438d97ae
438d978c:	f8d4 3448 	ldr.w	r3, [r4, #1096]	@ 0x448
438d9790:	2b01      	cmp	r3, #1
438d9792:	d108      	bne.n	0x438d97a6
438d9794:	4648      	mov	r0, r9
438d9796:	f248 f909 	bl	0x43b219ac
438d979a:	f5c8 52e8 	rsb	r2, r8, #7424	@ 0x1d00
438d979e:	b292      	uxth	r2, r2
438d97a0:	4613      	mov	r3, r2
438d97a2:	4683      	mov	fp, r0
438d97a4:	e003      	b.n	0x438d97ae
438d97a6:	2300      	movs	r3, #0
438d97a8:	461a      	mov	r2, r3
438d97aa:	4618      	mov	r0, r3
438d97ac:	469b      	mov	fp, r3
438d97ae:	f8d4 1328 	ldr.w	r1, [r4, #808]	@ 0x328
438d97b2:	b9a1      	cbnz	r1, 0x438d97de
438d97b4:	f8d4 1330 	ldr.w	r1, [r4, #816]	@ 0x330
438d97b8:	b189      	cbz	r1, 0x438d97de
438d97ba:	9902      	ldr	r1, [sp, #8]
438d97bc:	2901      	cmp	r1, #1
438d97be:	d80e      	bhi.n	0x438d97de
438d97c0:	4648      	mov	r0, r9
438d97c2:	f5c8 58c0 	rsb	r8, r8, #6144	@ 0x1800
438d97c6:	f248 f8f1 	bl	0x43b219ac
438d97ca:	4683      	mov	fp, r0
438d97cc:	fa1f f288 	uxth.w	r2, r8
438d97d0:	4658      	mov	r0, fp
438d97d2:	4613      	mov	r3, r2
438d97d4:	e003      	b.n	0x438d97de
438d97d6:	2300      	movs	r3, #0
438d97d8:	461a      	mov	r2, r3
438d97da:	4618      	mov	r0, r3
438d97dc:	469b      	mov	fp, r3
438d97de:	f895 129e 	ldrb.w	r1, [r5, #670]	@ 0x29e
438d97e2:	b361      	cbz	r1, 0x438d983e
438d97e4:	4648      	mov	r0, r9
438d97e6:	f8ba b056 	ldrh.w	fp, [sl, #86]	@ 0x56
438d97ea:	f248 f8df 	bl	0x43b219ac
438d97ee:	f8ba 3052 	ldrh.w	r3, [sl, #82]	@ 0x52
438d97f2:	b92b      	cbnz	r3, 0x438d9800
438d97f4:	f8df 348c 	ldr.w	r3, [pc, #1164]	@ 0x438d9c84
438d97f8:	58f3      	ldr	r3, [r6, r3]
438d97fa:	681b      	ldr	r3, [r3, #0]
438d97fc:	f8b3 3186 	ldrh.w	r3, [r3, #390]	@ 0x186
438d9800:	f8a5 32a0 	strh.w	r3, [r5, #672]	@ 0x2a0
438d9804:	f8ba 4054 	ldrh.w	r4, [sl, #84]	@ 0x54
438d9808:	f8b5 12a0 	ldrh.w	r1, [r5, #672]	@ 0x2a0
438d980c:	f8b5 205a 	ldrh.w	r2, [r5, #90]	@ 0x5a
438d9810:	1b0e      	subs	r6, r1, r4
438d9812:	f8b5 5058 	ldrh.w	r5, [r5, #88]	@ 0x58
438d9816:	42b2      	cmp	r2, r6
438d9818:	b2b3      	uxth	r3, r6
438d981a:	dd01      	ble.n	0x438d9820
438d981c:	428d      	cmp	r5, r1
438d981e:	d302      	bcc.n	0x438d9826
438d9820:	f8ba 2058 	ldrh.w	r2, [sl, #88]	@ 0x58
438d9824:	e00b      	b.n	0x438d983e
438d9826:	428a      	cmp	r2, r1
438d9828:	d805      	bhi.n	0x438d9836
438d982a:	1a8a      	subs	r2, r1, r2
438d982c:	f8ba 5058 	ldrh.w	r5, [sl, #88]	@ 0x58
438d9830:	1b12      	subs	r2, r2, r4
438d9832:	1952      	adds	r2, r2, r5
438d9834:	e002      	b.n	0x438d983c
438d9836:	f8ba 2058 	ldrh.w	r2, [sl, #88]	@ 0x58
438d983a:	1b12      	subs	r2, r2, r4
438d983c:	b292      	uxth	r2, r2
438d983e:	2100      	movs	r1, #0
438d9840:	ac07      	add	r4, sp, #28
438d9842:	2500      	movs	r5, #0
438d9844:	5465      	strb	r5, [r4, r1]
438d9846:	3101      	adds	r1, #1
438d9848:	2914      	cmp	r1, #20
438d984a:	d1f9      	bne.n	0x438d9840
438d984c:	783e      	ldrb	r6, [r7, #0]
438d984e:	463c      	mov	r4, r7
438d9850:	3913      	subs	r1, #19
438d9852:	e033      	b.n	0x438d98bc
438d9854:	f8b4 c002 	ldrh.w	ip, [r4, #2]
438d9858:	88a5      	ldrh	r5, [r4, #4]
438d985a:	45ac      	cmp	ip, r5
438d985c:	d006      	beq.n	0x438d986c
438d985e:	ad07      	add	r5, sp, #28
438d9860:	f815 c001 	ldrb.w	ip, [r5, r1]
438d9864:	f04c 0c01 	orr.w	ip, ip, #1
438d9868:	f805 c001 	strb.w	ip, [r5, r1]
438d986c:	f8b4 c02a 	ldrh.w	ip, [r4, #42]	@ 0x2a
438d9870:	8da5      	ldrh	r5, [r4, #44]	@ 0x2c
438d9872:	45ac      	cmp	ip, r5
438d9874:	d006      	beq.n	0x438d9884
438d9876:	ad07      	add	r5, sp, #28
438d9878:	f815 c001 	ldrb.w	ip, [r5, r1]
438d987c:	f04c 0c02 	orr.w	ip, ip, #2
438d9880:	f805 c001 	strb.w	ip, [r5, r1]
438d9884:	f8b4 c052 	ldrh.w	ip, [r4, #82]	@ 0x52
438d9888:	f8b4 5054 	ldrh.w	r5, [r4, #84]	@ 0x54
438d988c:	45ac      	cmp	ip, r5
438d988e:	d006      	beq.n	0x438d989e
438d9890:	ad07      	add	r5, sp, #28
438d9892:	f815 c001 	ldrb.w	ip, [r5, r1]
438d9896:	f04c 0c04 	orr.w	ip, ip, #4
438d989a:	f805 c001 	strb.w	ip, [r5, r1]
438d989e:	f8b4 c07a 	ldrh.w	ip, [r4, #122]	@ 0x7a
438d98a2:	f8b4 507c 	ldrh.w	r5, [r4, #124]	@ 0x7c
438d98a6:	45ac      	cmp	ip, r5
438d98a8:	d006      	beq.n	0x438d98b8
438d98aa:	ad07      	add	r5, sp, #28
438d98ac:	f815 c001 	ldrb.w	ip, [r5, r1]
438d98b0:	f04c 0c08 	orr.w	ip, ip, #8
438d98b4:	f805 c001 	strb.w	ip, [r5, r1]
438d98b8:	3101      	adds	r1, #1
438d98ba:	3402      	adds	r4, #2
438d98bc:	42b1      	cmp	r1, r6
438d98be:	dbc9      	blt.n	0x438d9854
438d98c0:	f89d 101d 	ldrb.w	r1, [sp, #29]
438d98c4:	2908      	cmp	r1, #8
438d98c6:	f040 81ce 	bne.w	0x438d9c66
438d98ca:	f89d 101e 	ldrb.w	r1, [sp, #30]
438d98ce:	2904      	cmp	r1, #4
438d98d0:	f040 81c9 	bne.w	0x438d9c66
438d98d4:	f89d 101f 	ldrb.w	r1, [sp, #31]
438d98d8:	f011 0f03 	tst.w	r1, #3
438d98dc:	f000 81c3 	beq.w	0x438d9c66
438d98e0:	f89d 1020 	ldrb.w	r1, [sp, #32]
438d98e4:	f8b7 4056 	ldrh.w	r4, [r7, #86]	@ 0x56
438d98e8:	2901      	cmp	r1, #1
438d98ea:	f8b7 607e 	ldrh.w	r6, [r7, #126]	@ 0x7e
438d98ee:	9402      	str	r4, [sp, #8]
438d98f0:	d108      	bne.n	0x438d9904
438d98f2:	f8b7 40a8 	ldrh.w	r4, [r7, #168]	@ 0xa8
438d98f6:	f8b7 10aa 	ldrh.w	r1, [r7, #170]	@ 0xaa
438d98fa:	1a61      	subs	r1, r4, r1
438d98fc:	bf18      	it	ne
438d98fe:	2101      	movne	r1, #1
438d9900:	9104      	str	r1, [sp, #16]
438d9902:	e001      	b.n	0x438d9908
438d9904:	2500      	movs	r5, #0
438d9906:	9504      	str	r5, [sp, #16]
438d9908:	4cdf      	ldr	r4, [pc, #892]	@ (0x438d9c88)
438d990a:	2100      	movs	r1, #0
438d990c:	447c      	add	r4, pc
438d990e:	7021      	strb	r1, [r4, #0]
438d9910:	e00e      	b.n	0x438d9930
438d9912:	4cde      	ldr	r4, [pc, #888]	@ (0x438d9c8c)
438d9914:	f04f 38ff 	mov.w	r8, #4294967295	@ 0xffffffff
438d9918:	447c      	add	r4, pc
438d991a:	eb01 0c04 	add.w	ip, r1, r4
438d991e:	44ac      	add	ip, r5
438d9920:	3502      	adds	r5, #2
438d9922:	2d28      	cmp	r5, #40	@ 0x28
438d9924:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9928:	d1f3      	bne.n	0x438d9912
438d992a:	3128      	adds	r1, #40	@ 0x28
438d992c:	29c8      	cmp	r1, #200	@ 0xc8
438d992e:	d001      	beq.n	0x438d9934
438d9930:	2500      	movs	r5, #0
438d9932:	e7ee      	b.n	0x438d9912
438d9934:	f8dd 9008 	ldr.w	r9, [sp, #8]
438d9938:	f8b7 107a 	ldrh.w	r1, [r7, #122]	@ 0x7a
438d993c:	45cb      	cmp	fp, r9
438d993e:	bf28      	it	cs
438d9940:	46cb      	movcs	fp, r9
438d9942:	4548      	cmp	r0, r9
438d9944:	bf28      	it	cs
438d9946:	4648      	movcs	r0, r9
438d9948:	428a      	cmp	r2, r1
438d994a:	bf38      	it	cc
438d994c:	460a      	movcc	r2, r1
438d994e:	fa1f fb8b 	uxth.w	fp, fp
438d9952:	b280      	uxth	r0, r0
438d9954:	42b2      	cmp	r2, r6
438d9956:	bf28      	it	cs
438d9958:	4632      	movcs	r2, r6
438d995a:	4583      	cmp	fp, r0
438d995c:	d207      	bcs.n	0x438d996e
438d995e:	428b      	cmp	r3, r1
438d9960:	bf38      	it	cc
438d9962:	460b      	movcc	r3, r1
438d9964:	42b3      	cmp	r3, r6
438d9966:	bf28      	it	cs
438d9968:	4633      	movcs	r3, r6
438d996a:	429a      	cmp	r2, r3
438d996c:	d301      	bcc.n	0x438d9972
438d996e:	4613      	mov	r3, r2
438d9970:	4658      	mov	r0, fp
438d9972:	9903      	ldr	r1, [sp, #12]
438d9974:	2500      	movs	r5, #0
438d9976:	9405      	str	r4, [sp, #20]
438d9978:	f891 1081 	ldrb.w	r1, [r1, #129]	@ 0x81
438d997c:	9103      	str	r1, [sp, #12]
438d997e:	4629      	mov	r1, r5
438d9980:	e155      	b.n	0x438d9c2e
438d9982:	2d0a      	cmp	r5, #10
438d9984:	f200 8152 	bhi.w	0x438d9c2c
438d9988:	e8df f015 	tbh	[pc, r5, lsl #1]
438d998c:	000b      	movs	r3, r1
438d998e:	004d      	lsls	r5, r1, #1
438d9990:	006a      	lsls	r2, r5, #1
438d9992:	0150      	lsls	r0, r2, #5
438d9994:	0150      	lsls	r0, r2, #5
438d9996:	0150      	lsls	r0, r2, #5
438d9998:	0150      	lsls	r0, r2, #5
438d999a:	0150      	lsls	r0, r2, #5
438d999c:	0150      	lsls	r0, r2, #5
438d999e:	0150      	lsls	r0, r2, #5
438d99a0:	0125      	lsls	r5, r4, #4
438d99a2:	eb07 0441 	add.w	r4, r7, r1, lsl #1
438d99a6:	f8b4 c052 	ldrh.w	ip, [r4, #82]	@ 0x52
438d99aa:	45e3      	cmp	fp, ip
438d99ac:	d81a      	bhi.n	0x438d99e4
438d99ae:	4cb8      	ldr	r4, [pc, #736]	@ (0x438d9c90)
438d99b0:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d99b4:	447c      	add	r4, pc
438d99b6:	f8b9 9002 	ldrh.w	r9, [r9, #2]
438d99ba:	7825      	ldrb	r5, [r4, #0]
438d99bc:	eb04 0845 	add.w	r8, r4, r5, lsl #1
438d99c0:	f8a8 9002 	strh.w	r9, [r8, #2]
438d99c4:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d99c8:	f8b9 902a 	ldrh.w	r9, [r9, #42]	@ 0x2a
438d99cc:	f8a8 c052 	strh.w	ip, [r8, #82]	@ 0x52
438d99d0:	46c4      	mov	ip, r8
438d99d2:	f8a8 902a 	strh.w	r9, [r8, #42]	@ 0x2a
438d99d6:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d99da:	f8b8 807a 	ldrh.w	r8, [r8, #122]	@ 0x7a
438d99de:	f8ac 807a 	strh.w	r8, [ip, #122]	@ 0x7a
438d99e2:	e0f5      	b.n	0x438d9bd0
438d99e4:	eb07 0441 	add.w	r4, r7, r1, lsl #1
438d99e8:	f8b4 807a 	ldrh.w	r8, [r4, #122]	@ 0x7a
438d99ec:	4590      	cmp	r8, r2
438d99ee:	f080 811a 	bcs.w	0x438d9c26
438d99f2:	4ca8      	ldr	r4, [pc, #672]	@ (0x438d9c94)
438d99f4:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d99f8:	447c      	add	r4, pc
438d99fa:	f8b9 9002 	ldrh.w	r9, [r9, #2]
438d99fe:	7825      	ldrb	r5, [r4, #0]
438d9a00:	eb04 0a45 	add.w	sl, r4, r5, lsl #1
438d9a04:	3501      	adds	r5, #1
438d9a06:	7025      	strb	r5, [r4, #0]
438d9a08:	f8aa 9002 	strh.w	r9, [sl, #2]
438d9a0c:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d9a10:	f8b9 902a 	ldrh.w	r9, [r9, #42]	@ 0x2a
438d9a14:	f8aa 902a 	strh.w	r9, [sl, #42]	@ 0x2a
438d9a18:	46d1      	mov	r9, sl
438d9a1a:	f8a9 c052 	strh.w	ip, [r9, #82]	@ 0x52
438d9a1e:	46d4      	mov	ip, sl
438d9a20:	f8ac 807a 	strh.w	r8, [ip, #122]	@ 0x7a
438d9a24:	e0ff      	b.n	0x438d9c26
438d9a26:	4c9c      	ldr	r4, [pc, #624]	@ (0x438d9c98)
438d9a28:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9a2c:	447c      	add	r4, pc
438d9a2e:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9a32:	7825      	ldrb	r5, [r4, #0]
438d9a34:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9a38:	3501      	adds	r5, #1
438d9a3a:	7025      	strb	r5, [r4, #0]
438d9a3c:	2502      	movs	r5, #2
438d9a3e:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9a42:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9a46:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9a4a:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9a4e:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9a52:	f8b8 8052 	ldrh.w	r8, [r8, #82]	@ 0x52
438d9a56:	f8ac 207a 	strh.w	r2, [ip, #122]	@ 0x7a
438d9a5a:	f8ac 8052 	strh.w	r8, [ip, #82]	@ 0x52
438d9a5e:	e0e5      	b.n	0x438d9c2c
438d9a60:	4c8e      	ldr	r4, [pc, #568]	@ (0x438d9c9c)
438d9a62:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9a66:	447c      	add	r4, pc
438d9a68:	f8b8 9002 	ldrh.w	r9, [r8, #2]
438d9a6c:	7825      	ldrb	r5, [r4, #0]
438d9a6e:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9a72:	3501      	adds	r5, #1
438d9a74:	429a      	cmp	r2, r3
438d9a76:	f8ac 9002 	strh.w	r9, [ip, #2]
438d9a7a:	46e1      	mov	r9, ip
438d9a7c:	f101 0c14 	add.w	ip, r1, #20
438d9a80:	b2ed      	uxtb	r5, r5
438d9a82:	7025      	strb	r5, [r4, #0]
438d9a84:	eb07 0c4c 	add.w	ip, r7, ip, lsl #1
438d9a88:	f8bc a002 	ldrh.w	sl, [ip, #2]
438d9a8c:	f8a9 b052 	strh.w	fp, [r9, #82]	@ 0x52
438d9a90:	f8a9 207a 	strh.w	r2, [r9, #122]	@ 0x7a
438d9a94:	f8a9 a02a 	strh.w	sl, [r9, #42]	@ 0x2a
438d9a98:	d211      	bcs.n	0x438d9abe
438d9a9a:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9a9e:	eb04 0945 	add.w	r9, r4, r5, lsl #1
438d9aa2:	3501      	adds	r5, #1
438d9aa4:	7025      	strb	r5, [r4, #0]
438d9aa6:	f8a9 8002 	strh.w	r8, [r9, #2]
438d9aaa:	46c8      	mov	r8, r9
438d9aac:	f8bc c002 	ldrh.w	ip, [ip, #2]
438d9ab0:	f8a8 c02a 	strh.w	ip, [r8, #42]	@ 0x2a
438d9ab4:	46cc      	mov	ip, r9
438d9ab6:	f8ac b052 	strh.w	fp, [ip, #82]	@ 0x52
438d9aba:	f8ac 307a 	strh.w	r3, [ip, #122]	@ 0x7a
438d9abe:	4583      	cmp	fp, r0
438d9ac0:	d216      	bcs.n	0x438d9af0
438d9ac2:	4c77      	ldr	r4, [pc, #476]	@ (0x438d9ca0)
438d9ac4:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9ac8:	447c      	add	r4, pc
438d9aca:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9ace:	7825      	ldrb	r5, [r4, #0]
438d9ad0:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9ad4:	3501      	adds	r5, #1
438d9ad6:	7025      	strb	r5, [r4, #0]
438d9ad8:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9adc:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9ae0:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9ae4:	f8ac 0052 	strh.w	r0, [ip, #82]	@ 0x52
438d9ae8:	f8ac 307a 	strh.w	r3, [ip, #122]	@ 0x7a
438d9aec:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9af0:	9c04      	ldr	r4, [sp, #16]
438d9af2:	b1d4      	cbz	r4, 0x438d9b2a
438d9af4:	9d03      	ldr	r5, [sp, #12]
438d9af6:	2d01      	cmp	r5, #1
438d9af8:	d117      	bne.n	0x438d9b2a
438d9afa:	4c6a      	ldr	r4, [pc, #424]	@ (0x438d9ca4)
438d9afc:	3101      	adds	r1, #1
438d9afe:	447c      	add	r4, pc
438d9b00:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b04:	7825      	ldrb	r5, [r4, #0]
438d9b06:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9b0a:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9b0e:	3501      	adds	r5, #1
438d9b10:	7025      	strb	r5, [r4, #0]
438d9b12:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9b16:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b1a:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9b1e:	f8ac 0052 	strh.w	r0, [ip, #82]	@ 0x52
438d9b22:	f8ac 307a 	strh.w	r3, [ip, #122]	@ 0x7a
438d9b26:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9b2a:	42b3      	cmp	r3, r6
438d9b2c:	d016      	beq.n	0x438d9b5c
438d9b2e:	4c5e      	ldr	r4, [pc, #376]	@ (0x438d9ca8)
438d9b30:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b34:	447c      	add	r4, pc
438d9b36:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9b3a:	7825      	ldrb	r5, [r4, #0]
438d9b3c:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9b40:	3501      	adds	r5, #1
438d9b42:	7025      	strb	r5, [r4, #0]
438d9b44:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9b48:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b4c:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9b50:	f8ac 0052 	strh.w	r0, [ip, #82]	@ 0x52
438d9b54:	f8ac 607a 	strh.w	r6, [ip, #122]	@ 0x7a
438d9b58:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9b5c:	9c04      	ldr	r4, [sp, #16]
438d9b5e:	b1d4      	cbz	r4, 0x438d9b96
438d9b60:	9d03      	ldr	r5, [sp, #12]
438d9b62:	2d02      	cmp	r5, #2
438d9b64:	d117      	bne.n	0x438d9b96
438d9b66:	4c51      	ldr	r4, [pc, #324]	@ (0x438d9cac)
438d9b68:	3101      	adds	r1, #1
438d9b6a:	447c      	add	r4, pc
438d9b6c:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b70:	7825      	ldrb	r5, [r4, #0]
438d9b72:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9b76:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9b7a:	3501      	adds	r5, #1
438d9b7c:	7025      	strb	r5, [r4, #0]
438d9b7e:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9b82:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9b86:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9b8a:	f8ac 0052 	strh.w	r0, [ip, #82]	@ 0x52
438d9b8e:	f8ac 607a 	strh.w	r6, [ip, #122]	@ 0x7a
438d9b92:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9b96:	f8dd 8008 	ldr.w	r8, [sp, #8]
438d9b9a:	4540      	cmp	r0, r8
438d9b9c:	d045      	beq.n	0x438d9c2a
438d9b9e:	4c44      	ldr	r4, [pc, #272]	@ (0x438d9cb0)
438d9ba0:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9ba4:	447c      	add	r4, pc
438d9ba6:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438d9baa:	7825      	ldrb	r5, [r4, #0]
438d9bac:	eb04 0c45 	add.w	ip, r4, r5, lsl #1
438d9bb0:	f8ac 8002 	strh.w	r8, [ip, #2]
438d9bb4:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9bb8:	f8b8 802a 	ldrh.w	r8, [r8, #42]	@ 0x2a
438d9bbc:	f8ac 802a 	strh.w	r8, [ip, #42]	@ 0x2a
438d9bc0:	eb07 0841 	add.w	r8, r7, r1, lsl #1
438d9bc4:	f8b8 8052 	ldrh.w	r8, [r8, #82]	@ 0x52
438d9bc8:	f8ac 607a 	strh.w	r6, [ip, #122]	@ 0x7a
438d9bcc:	f8ac 8052 	strh.w	r8, [ip, #82]	@ 0x52
438d9bd0:	3501      	adds	r5, #1
438d9bd2:	7025      	strb	r5, [r4, #0]
438d9bd4:	e029      	b.n	0x438d9c2a
438d9bd6:	4c37      	ldr	r4, [pc, #220]	@ (0x438d9cb4)
438d9bd8:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d9bdc:	447c      	add	r4, pc
438d9bde:	f8b9 9002 	ldrh.w	r9, [r9, #2]
438d9be2:	f894 c000 	ldrb.w	ip, [r4]
438d9be6:	eb04 084c 	add.w	r8, r4, ip, lsl #1
438d9bea:	f10c 0c01 	add.w	ip, ip, #1
438d9bee:	f884 c000 	strb.w	ip, [r4]
438d9bf2:	f8a8 9002 	strh.w	r9, [r8, #2]
438d9bf6:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d9bfa:	783c      	ldrb	r4, [r7, #0]
438d9bfc:	f8b9 902a 	ldrh.w	r9, [r9, #42]	@ 0x2a
438d9c00:	3c01      	subs	r4, #1
438d9c02:	42a1      	cmp	r1, r4
438d9c04:	bf08      	it	eq
438d9c06:	250b      	moveq	r5, #11
438d9c08:	f8a8 902a 	strh.w	r9, [r8, #42]	@ 0x2a
438d9c0c:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d9c10:	f8b9 9052 	ldrh.w	r9, [r9, #82]	@ 0x52
438d9c14:	f8a8 9052 	strh.w	r9, [r8, #82]	@ 0x52
438d9c18:	eb07 0941 	add.w	r9, r7, r1, lsl #1
438d9c1c:	f8b9 907a 	ldrh.w	r9, [r9, #122]	@ 0x7a
438d9c20:	f8a8 907a 	strh.w	r9, [r8, #122]	@ 0x7a
438d9c24:	e002      	b.n	0x438d9c2c
438d9c26:	2501      	movs	r5, #1
438d9c28:	e000      	b.n	0x438d9c2c
438d9c2a:	250a      	movs	r5, #10
438d9c2c:	3101      	adds	r1, #1
438d9c2e:	783c      	ldrb	r4, [r7, #0]
438d9c30:	42a1      	cmp	r1, r4
438d9c32:	f6ff aea6 	blt.w	0x438d9982
438d9c36:	4b20      	ldr	r3, [pc, #128]	@ (0x438d9cb8)
438d9c38:	9c05      	ldr	r4, [sp, #20]
438d9c3a:	447b      	add	r3, pc
438d9c3c:	781a      	ldrb	r2, [r3, #0]
438d9c3e:	2300      	movs	r3, #0
438d9c40:	e00c      	b.n	0x438d9c5c
438d9c42:	8820      	ldrh	r0, [r4, #0]
438d9c44:	3301      	adds	r3, #1
438d9c46:	f8b4 1078 	ldrh.w	r1, [r4, #120]	@ 0x78
438d9c4a:	b2db      	uxtb	r3, r3
438d9c4c:	1841      	adds	r1, r0, r1
438d9c4e:	8d20      	ldrh	r0, [r4, #40]	@ 0x28
438d9c50:	1809      	adds	r1, r1, r0
438d9c52:	f8b4 0050 	ldrh.w	r0, [r4, #80]	@ 0x50
438d9c56:	1809      	adds	r1, r1, r0
438d9c58:	f8a4 10a0 	strh.w	r1, [r4, #160]	@ 0xa0
438d9c5c:	3402      	adds	r4, #2
438d9c5e:	4293      	cmp	r3, r2
438d9c60:	d1ef      	bne.n	0x438d9c42
438d9c62:	4f16      	ldr	r7, [pc, #88]	@ (0x438d9cbc)
438d9c64:	447f      	add	r7, pc
438d9c66:	4638      	mov	r0, r7
438d9c68:	b00d      	add	sp, #52	@ 0x34
438d9c6a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
438d9c6e:	2301      	movs	r3, #1
438d9c70:	f885 329e 	strb.w	r3, [r5, #670]	@ 0x29e
438d9c74:	e498      	b.n	0x438d95a8
438d9c76:	bf00      	nop
438d9c78:	5990      	ldr	r0, [r2, r6]
438d9c7a:	0074      	lsls	r4, r6, #1
438d9c7c:	19b8      	adds	r0, r7, r6
438d9c7e:	0000      	movs	r0, r0
438d9c80:	0414      	lsls	r4, r2, #16
438d9c82:	0000      	movs	r0, r0
438d9c84:	619c      	str	r4, [r3, #24]
438d9c86:	0000      	movs	r0, r0
438d9c88:	3c76      	subs	r4, #118	@ 0x76
438d9c8a:	006a      	lsls	r2, r5, #1
438d9c8c:	3c6a      	subs	r4, #106	@ 0x6a
438d9c8e:	006a      	lsls	r2, r5, #1
438d9c90:	3bce      	subs	r3, #206	@ 0xce
438d9c92:	006a      	lsls	r2, r5, #1
438d9c94:	3b8a      	subs	r3, #138	@ 0x8a
438d9c96:	006a      	lsls	r2, r5, #1
438d9c98:	3b56      	subs	r3, #86	@ 0x56
438d9c9a:	006a      	lsls	r2, r5, #1
438d9c9c:	3b1c      	subs	r3, #28
438d9c9e:	006a      	lsls	r2, r5, #1
438d9ca0:	3aba      	subs	r2, #186	@ 0xba
438d9ca2:	006a      	lsls	r2, r5, #1
438d9ca4:	3a84      	subs	r2, #132	@ 0x84
438d9ca6:	006a      	lsls	r2, r5, #1
438d9ca8:	3a4e      	subs	r2, #78	@ 0x4e
438d9caa:	006a      	lsls	r2, r5, #1
438d9cac:	3a18      	subs	r2, #24
438d9cae:	006a      	lsls	r2, r5, #1
438d9cb0:	39de      	subs	r1, #222	@ 0xde
438d9cb2:	006a      	lsls	r2, r5, #1
438d9cb4:	39a6      	subs	r1, #166	@ 0xa6
438d9cb6:	006a      	lsls	r2, r5, #1
438d9cb8:	3948      	subs	r1, #72	@ 0x48
438d9cba:	006a      	lsls	r2, r5, #1
438d9cbc:	391e      	subs	r1, #30
438d9cbe:	006a      	lsls	r2, r5, #1
438d9cc0:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438d9cc4:	b091      	sub	sp, #68	@ 0x44
438d9cc6:	f8df 49e4 	ldr.w	r4, [pc, #2532]	@ 0x438da6ac
438d9cca:	4605      	mov	r5, r0
438d9ccc:	9108      	str	r1, [sp, #32]
438d9cce:	447c      	add	r4, pc
438d9cd0:	9207      	str	r2, [sp, #28]
438d9cd2:	9405      	str	r4, [sp, #20]
438d9cd4:	461c      	mov	r4, r3
438d9cd6:	f8d1 62bc 	ldr.w	r6, [r1, #700]	@ 0x2bc
438d9cda:	f890 822a 	ldrb.w	r8, [r0, #554]	@ 0x22a
438d9cde:	f8d0 7250 	ldr.w	r7, [r0, #592]	@ 0x250
438d9ce2:	f7ff f89f 	bl	0x438d8e24
438d9ce6:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438d9cea:	2b05      	cmp	r3, #5
438d9cec:	bf14      	ite	ne
438d9cee:	f04f 0a00 	movne.w	sl, #0
438d9cf2:	f895 a639 	ldrbeq.w	sl, [r5, #1593]	@ 0x639
438d9cf6:	4681      	mov	r9, r0
438d9cf8:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438d9cfc:	f247 fcbe 	bl	0x43b2167c
438d9d00:	2800      	cmp	r0, #0
438d9d02:	f000 8085 	beq.w	0x438d9e10
438d9d06:	f1b8 0f00 	cmp.w	r8, #0
438d9d0a:	d02e      	beq.n	0x438d9d6a
438d9d0c:	3f02      	subs	r7, #2
438d9d0e:	2f01      	cmp	r7, #1
438d9d10:	d812      	bhi.n	0x438d9d38
438d9d12:	f1b9 0f17 	cmp.w	r9, #23
438d9d16:	d00a      	beq.n	0x438d9d2e
438d9d18:	f1b9 0f13 	cmp.w	r9, #19
438d9d1c:	f894 3282 	ldrb.w	r3, [r4, #642]	@ 0x282
438d9d20:	d012      	beq.n	0x438d9d48
438d9d22:	b123      	cbz	r3, 0x438d9d2e
438d9d24:	2e01      	cmp	r6, #1
438d9d26:	bf14      	ite	ne
438d9d28:	2711      	movne	r7, #17
438d9d2a:	2710      	moveq	r7, #16
438d9d2c:	e066      	b.n	0x438d9dfc
438d9d2e:	2e01      	cmp	r6, #1
438d9d30:	bf14      	ite	ne
438d9d32:	2707      	movne	r7, #7
438d9d34:	2706      	moveq	r7, #6
438d9d36:	e061      	b.n	0x438d9dfc
438d9d38:	f1b9 0f17 	cmp.w	r9, #23
438d9d3c:	d010      	beq.n	0x438d9d60
438d9d3e:	f1b9 0f13 	cmp.w	r9, #19
438d9d42:	f894 3282 	ldrb.w	r3, [r4, #642]	@ 0x282
438d9d46:	d105      	bne.n	0x438d9d54
438d9d48:	b153      	cbz	r3, 0x438d9d60
438d9d4a:	2e01      	cmp	r6, #1
438d9d4c:	bf14      	ite	ne
438d9d4e:	271b      	movne	r7, #27
438d9d50:	271a      	moveq	r7, #26
438d9d52:	e053      	b.n	0x438d9dfc
438d9d54:	b123      	cbz	r3, 0x438d9d60
438d9d56:	2e01      	cmp	r6, #1
438d9d58:	bf14      	ite	ne
438d9d5a:	2715      	movne	r7, #21
438d9d5c:	2714      	moveq	r7, #20
438d9d5e:	e04d      	b.n	0x438d9dfc
438d9d60:	2e01      	cmp	r6, #1
438d9d62:	bf14      	ite	ne
438d9d64:	270b      	movne	r7, #11
438d9d66:	270a      	moveq	r7, #10
438d9d68:	e048      	b.n	0x438d9dfc
438d9d6a:	2f02      	cmp	r7, #2
438d9d6c:	d002      	beq.n	0x438d9d74
438d9d6e:	2f03      	cmp	r7, #3
438d9d70:	d12c      	bne.n	0x438d9dcc
438d9d72:	e012      	b.n	0x438d9d9a
438d9d74:	f1b9 0f17 	cmp.w	r9, #23
438d9d78:	d00a      	beq.n	0x438d9d90
438d9d7a:	f1b9 0f13 	cmp.w	r9, #19
438d9d7e:	f894 3282 	ldrb.w	r3, [r4, #642]	@ 0x282
438d9d82:	d02b      	beq.n	0x438d9ddc
438d9d84:	b123      	cbz	r3, 0x438d9d90
438d9d86:	2e01      	cmp	r6, #1
438d9d88:	bf14      	ite	ne
438d9d8a:	270f      	movne	r7, #15
438d9d8c:	270e      	moveq	r7, #14
438d9d8e:	e035      	b.n	0x438d9dfc
438d9d90:	2e01      	cmp	r6, #1
438d9d92:	bf14      	ite	ne
438d9d94:	2705      	movne	r7, #5
438d9d96:	2704      	moveq	r7, #4
438d9d98:	e030      	b.n	0x438d9dfc
438d9d9a:	f1b9 0f17 	cmp.w	r9, #23
438d9d9e:	d010      	beq.n	0x438d9dc2
438d9da0:	f1b9 0f13 	cmp.w	r9, #19
438d9da4:	f894 3282 	ldrb.w	r3, [r4, #642]	@ 0x282
438d9da8:	d105      	bne.n	0x438d9db6
438d9daa:	b153      	cbz	r3, 0x438d9dc2
438d9dac:	2e01      	cmp	r6, #1
438d9dae:	bf14      	ite	ne
438d9db0:	271d      	movne	r7, #29
438d9db2:	271c      	moveq	r7, #28
438d9db4:	e022      	b.n	0x438d9dfc
438d9db6:	b123      	cbz	r3, 0x438d9dc2
438d9db8:	2e01      	cmp	r6, #1
438d9dba:	bf14      	ite	ne
438d9dbc:	2717      	movne	r7, #23
438d9dbe:	2716      	moveq	r7, #22
438d9dc0:	e01c      	b.n	0x438d9dfc
438d9dc2:	2e01      	cmp	r6, #1
438d9dc4:	bf14      	ite	ne
438d9dc6:	270d      	movne	r7, #13
438d9dc8:	270c      	moveq	r7, #12
438d9dca:	e017      	b.n	0x438d9dfc
438d9dcc:	f1b9 0f17 	cmp.w	r9, #23
438d9dd0:	d010      	beq.n	0x438d9df4
438d9dd2:	f1b9 0f13 	cmp.w	r9, #19
438d9dd6:	f894 3282 	ldrb.w	r3, [r4, #642]	@ 0x282
438d9dda:	d105      	bne.n	0x438d9de8
438d9ddc:	b153      	cbz	r3, 0x438d9df4
438d9dde:	2e01      	cmp	r6, #1
438d9de0:	bf14      	ite	ne
438d9de2:	2719      	movne	r7, #25
438d9de4:	2718      	moveq	r7, #24
438d9de6:	e009      	b.n	0x438d9dfc
438d9de8:	b123      	cbz	r3, 0x438d9df4
438d9dea:	2e01      	cmp	r6, #1
438d9dec:	bf14      	ite	ne
438d9dee:	2713      	movne	r7, #19
438d9df0:	2712      	moveq	r7, #18
438d9df2:	e003      	b.n	0x438d9dfc
438d9df4:	2e01      	cmp	r6, #1
438d9df6:	bf14      	ite	ne
438d9df8:	2709      	movne	r7, #9
438d9dfa:	2708      	moveq	r7, #8
438d9dfc:	2000      	movs	r0, #0
438d9dfe:	4639      	mov	r1, r7
438d9e00:	f615 fe8a 	bl	0x436efb18
438d9e04:	f8df a8a8 	ldr.w	sl, [pc, #2216]	@ 0x438da6b0
438d9e08:	46bb      	mov	fp, r7
438d9e0a:	44fa      	add	sl, pc
438d9e0c:	9004      	str	r0, [sp, #16]
438d9e0e:	e0b9      	b.n	0x438d9f84
438d9e10:	f1b8 0f00 	cmp.w	r8, #0
438d9e14:	d00b      	beq.n	0x438d9e2e
438d9e16:	2e01      	cmp	r6, #1
438d9e18:	bf14      	ite	ne
438d9e1a:	2103      	movne	r1, #3
438d9e1c:	2102      	moveq	r1, #2
438d9e1e:	2e01      	cmp	r6, #1
438d9e20:	bf14      	ite	ne
438d9e22:	2703      	movne	r7, #3
438d9e24:	2702      	moveq	r7, #2
438d9e26:	f615 fe77 	bl	0x436efb18
438d9e2a:	9004      	str	r0, [sp, #16]
438d9e2c:	e006      	b.n	0x438d9e3c
438d9e2e:	1e77      	subs	r7, r6, #1
438d9e30:	bf18      	it	ne
438d9e32:	2701      	movne	r7, #1
438d9e34:	4639      	mov	r1, r7
438d9e36:	f615 fe6f 	bl	0x436efb18
438d9e3a:	9004      	str	r0, [sp, #16]
438d9e3c:	f8d5 03e4 	ldr.w	r0, [r5, #996]	@ 0x3e4
438d9e40:	2801      	cmp	r0, #1
438d9e42:	d111      	bne.n	0x438d9e68
438d9e44:	212b      	movs	r1, #43	@ 0x2b
438d9e46:	f04f 0b2b 	mov.w	fp, #43	@ 0x2b
438d9e4a:	f615 fe65 	bl	0x436efb18
438d9e4e:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9e52:	9b07      	ldr	r3, [sp, #28]
438d9e54:	4621      	mov	r1, r4
438d9e56:	9200      	str	r2, [sp, #0]
438d9e58:	1c9a      	adds	r2, r3, #2
438d9e5a:	4686      	mov	lr, r0
438d9e5c:	4628      	mov	r0, r5
438d9e5e:	4673      	mov	r3, lr
438d9e60:	f7ff fb66 	bl	0x438d9530
438d9e64:	4682      	mov	sl, r0
438d9e66:	e08d      	b.n	0x438d9f84
438d9e68:	f1b9 0f21 	cmp.w	r9, #33	@ 0x21
438d9e6c:	d137      	bne.n	0x438d9ede
438d9e6e:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438d9e72:	2b0f      	cmp	r3, #15
438d9e74:	d119      	bne.n	0x438d9eaa
438d9e76:	2e01      	cmp	r6, #1
438d9e78:	bf14      	ite	ne
438d9e7a:	212a      	movne	r1, #42	@ 0x2a
438d9e7c:	2129      	moveq	r1, #41	@ 0x29
438d9e7e:	2000      	movs	r0, #0
438d9e80:	f615 fe4a 	bl	0x436efb18
438d9e84:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9e88:	9b07      	ldr	r3, [sp, #28]
438d9e8a:	4621      	mov	r1, r4
438d9e8c:	2e01      	cmp	r6, #1
438d9e8e:	bf14      	ite	ne
438d9e90:	f04f 0b2a 	movne.w	fp, #42	@ 0x2a
438d9e94:	f04f 0b29 	moveq.w	fp, #41	@ 0x29
438d9e98:	9200      	str	r2, [sp, #0]
438d9e9a:	1c9a      	adds	r2, r3, #2
438d9e9c:	4686      	mov	lr, r0
438d9e9e:	4628      	mov	r0, r5
438d9ea0:	4673      	mov	r3, lr
438d9ea2:	f7ff fb45 	bl	0x438d9530
438d9ea6:	4682      	mov	sl, r0
438d9ea8:	e075      	b.n	0x438d9f96
438d9eaa:	2e01      	cmp	r6, #1
438d9eac:	bf14      	ite	ne
438d9eae:	2128      	movne	r1, #40	@ 0x28
438d9eb0:	2127      	moveq	r1, #39	@ 0x27
438d9eb2:	2000      	movs	r0, #0
438d9eb4:	f615 fe30 	bl	0x436efb18
438d9eb8:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9ebc:	9b07      	ldr	r3, [sp, #28]
438d9ebe:	4621      	mov	r1, r4
438d9ec0:	2e01      	cmp	r6, #1
438d9ec2:	bf14      	ite	ne
438d9ec4:	f04f 0b28 	movne.w	fp, #40	@ 0x28
438d9ec8:	f04f 0b27 	moveq.w	fp, #39	@ 0x27
438d9ecc:	9200      	str	r2, [sp, #0]
438d9ece:	1c9a      	adds	r2, r3, #2
438d9ed0:	4686      	mov	lr, r0
438d9ed2:	4628      	mov	r0, r5
438d9ed4:	4673      	mov	r3, lr
438d9ed6:	f7ff fb2b 	bl	0x438d9530
438d9eda:	4682      	mov	sl, r0
438d9edc:	e05b      	b.n	0x438d9f96
438d9ede:	f8df 37d4 	ldr.w	r3, [pc, #2004]	@ 0x438da6b4
438d9ee2:	f8dd e014 	ldr.w	lr, [sp, #20]
438d9ee6:	f85e 3003 	ldr.w	r3, [lr, r3]
438d9eea:	f893 0041 	ldrb.w	r0, [r3, #65]	@ 0x41
438d9eee:	2801      	cmp	r0, #1
438d9ef0:	d117      	bne.n	0x438d9f22
438d9ef2:	f1ba 0f00 	cmp.w	sl, #0
438d9ef6:	d014      	beq.n	0x438d9f22
438d9ef8:	9907      	ldr	r1, [sp, #28]
438d9efa:	788b      	ldrb	r3, [r1, #2]
438d9efc:	b18b      	cbz	r3, 0x438d9f22
438d9efe:	212c      	movs	r1, #44	@ 0x2c
438d9f00:	f04f 0b2c 	mov.w	fp, #44	@ 0x2c
438d9f04:	f615 fe08 	bl	0x436efb18
438d9f08:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9f0c:	9b07      	ldr	r3, [sp, #28]
438d9f0e:	4621      	mov	r1, r4
438d9f10:	9200      	str	r2, [sp, #0]
438d9f12:	1c9a      	adds	r2, r3, #2
438d9f14:	4686      	mov	lr, r0
438d9f16:	4628      	mov	r0, r5
438d9f18:	4673      	mov	r3, lr
438d9f1a:	f7ff fb09 	bl	0x438d9530
438d9f1e:	4682      	mov	sl, r0
438d9f20:	e030      	b.n	0x438d9f84
438d9f22:	f8d5 0448 	ldr.w	r0, [r5, #1096]	@ 0x448
438d9f26:	2801      	cmp	r0, #1
438d9f28:	d115      	bne.n	0x438d9f56
438d9f2a:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438d9f2e:	2b02      	cmp	r3, #2
438d9f30:	d111      	bne.n	0x438d9f56
438d9f32:	2100      	movs	r1, #0
438d9f34:	f04f 0b00 	mov.w	fp, #0
438d9f38:	f615 fdee 	bl	0x436efb18
438d9f3c:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9f40:	9b07      	ldr	r3, [sp, #28]
438d9f42:	4621      	mov	r1, r4
438d9f44:	9200      	str	r2, [sp, #0]
438d9f46:	1c9a      	adds	r2, r3, #2
438d9f48:	4686      	mov	lr, r0
438d9f4a:	4628      	mov	r0, r5
438d9f4c:	4673      	mov	r3, lr
438d9f4e:	f7ff faef 	bl	0x438d9530
438d9f52:	4682      	mov	sl, r0
438d9f54:	e016      	b.n	0x438d9f84
438d9f56:	4648      	mov	r0, r9
438d9f58:	f7fe ff50 	bl	0x438d8dfc
438d9f5c:	4683      	mov	fp, r0
438d9f5e:	2001      	movs	r0, #1
438d9f60:	fa1f f18b 	uxth.w	r1, fp
438d9f64:	fa5f fb8b 	uxtb.w	fp, fp
438d9f68:	f615 fdd6 	bl	0x436efb18
438d9f6c:	f8b5 251c 	ldrh.w	r2, [r5, #1308]	@ 0x51c
438d9f70:	9b07      	ldr	r3, [sp, #28]
438d9f72:	4621      	mov	r1, r4
438d9f74:	9200      	str	r2, [sp, #0]
438d9f76:	1c9a      	adds	r2, r3, #2
438d9f78:	4686      	mov	lr, r0
438d9f7a:	4628      	mov	r0, r5
438d9f7c:	4673      	mov	r3, lr
438d9f7e:	f7ff fad7 	bl	0x438d9530
438d9f82:	4682      	mov	sl, r0
438d9f84:	f1b9 0f17 	cmp.w	r9, #23
438d9f88:	d069      	beq.n	0x438da05e
438d9f8a:	f1b9 0f10 	cmp.w	r9, #16
438d9f8e:	d06c      	beq.n	0x438da06a
438d9f90:	f1b9 0f0e 	cmp.w	r9, #14
438d9f94:	d051      	beq.n	0x438da03a
438d9f96:	f895 0623 	ldrb.w	r0, [r5, #1571]	@ 0x623
438d9f9a:	b190      	cbz	r0, 0x438d9fc2
438d9f9c:	f1b8 0f00 	cmp.w	r8, #0
438d9fa0:	d007      	beq.n	0x438d9fb2
438d9fa2:	2000      	movs	r0, #0
438d9fa4:	2123      	movs	r1, #35	@ 0x23
438d9fa6:	f615 fdb7 	bl	0x436efb18
438d9faa:	2623      	movs	r6, #35	@ 0x23
438d9fac:	9006      	str	r0, [sp, #24]
438d9fae:	f001 bc3a 	b.w	0x438db826
438d9fb2:	4640      	mov	r0, r8
438d9fb4:	2120      	movs	r1, #32
438d9fb6:	f615 fdaf 	bl	0x436efb18
438d9fba:	2620      	movs	r6, #32
438d9fbc:	9006      	str	r0, [sp, #24]
438d9fbe:	f001 bc32 	b.w	0x438db826
438d9fc2:	f895 3624 	ldrb.w	r3, [r5, #1572]	@ 0x624
438d9fc6:	b18b      	cbz	r3, 0x438d9fec
438d9fc8:	f1b8 0f00 	cmp.w	r8, #0
438d9fcc:	d006      	beq.n	0x438d9fdc
438d9fce:	2122      	movs	r1, #34	@ 0x22
438d9fd0:	2622      	movs	r6, #34	@ 0x22
438d9fd2:	f615 fda1 	bl	0x436efb18
438d9fd6:	9006      	str	r0, [sp, #24]
438d9fd8:	f001 bc25 	b.w	0x438db826
438d9fdc:	4640      	mov	r0, r8
438d9fde:	2121      	movs	r1, #33	@ 0x21
438d9fe0:	f615 fd9a 	bl	0x436efb18
438d9fe4:	2621      	movs	r6, #33	@ 0x21
438d9fe6:	9006      	str	r0, [sp, #24]
438d9fe8:	f001 bc1d 	b.w	0x438db826
438d9fec:	f1b8 0f00 	cmp.w	r8, #0
438d9ff0:	d00d      	beq.n	0x438da00e
438d9ff2:	2e01      	cmp	r6, #1
438d9ff4:	bf14      	ite	ne
438d9ff6:	2123      	movne	r1, #35	@ 0x23
438d9ff8:	2122      	moveq	r1, #34	@ 0x22
438d9ffa:	4618      	mov	r0, r3
438d9ffc:	f615 fd8c 	bl	0x436efb18
438da000:	2e01      	cmp	r6, #1
438da002:	bf14      	ite	ne
438da004:	2623      	movne	r6, #35	@ 0x23
438da006:	2622      	moveq	r6, #34	@ 0x22
438da008:	9006      	str	r0, [sp, #24]
438da00a:	f001 bc0c 	b.w	0x438db826
438da00e:	2e01      	cmp	r6, #1
438da010:	bf14      	ite	ne
438da012:	2121      	movne	r1, #33	@ 0x21
438da014:	2120      	moveq	r1, #32
438da016:	4640      	mov	r0, r8
438da018:	f615 fd7e 	bl	0x436efb18
438da01c:	2e01      	cmp	r6, #1
438da01e:	bf14      	ite	ne
438da020:	2621      	movne	r6, #33	@ 0x21
438da022:	2620      	moveq	r6, #32
438da024:	9006      	str	r0, [sp, #24]
438da026:	f001 bbfe 	b.w	0x438db826
438da02a:	f895 3286 	ldrb.w	r3, [r5, #646]	@ 0x286
438da02e:	b323      	cbz	r3, 0x438da07a
438da030:	f8df 8684 	ldr.w	r8, [pc, #1668]	@ 0x438da6b8
438da034:	463b      	mov	r3, r7
438da036:	44f8      	add	r8, pc
438da038:	e02d      	b.n	0x438da096
438da03a:	f8df e680 	ldr.w	lr, [pc, #1664]	@ 0x438da6bc
438da03e:	465e      	mov	r6, fp
438da040:	44fe      	add	lr, pc
438da042:	f8cd e018 	str.w	lr, [sp, #24]
438da046:	e005      	b.n	0x438da054
438da048:	f1b9 0f10 	cmp.w	r9, #16
438da04c:	d01a      	beq.n	0x438da084
438da04e:	f1b9 0f0e 	cmp.w	r9, #14
438da052:	d11c      	bne.n	0x438da08e
438da054:	f8df 8668 	ldr.w	r8, [pc, #1640]	@ 0x438da6c0
438da058:	465b      	mov	r3, fp
438da05a:	44f8      	add	r8, pc
438da05c:	e01b      	b.n	0x438da096
438da05e:	f8df 8664 	ldr.w	r8, [pc, #1636]	@ 0x438da6c4
438da062:	463e      	mov	r6, r7
438da064:	463b      	mov	r3, r7
438da066:	44f8      	add	r8, pc
438da068:	e004      	b.n	0x438da074
438da06a:	f8df 865c 	ldr.w	r8, [pc, #1628]	@ 0x438da6c8
438da06e:	465e      	mov	r6, fp
438da070:	465b      	mov	r3, fp
438da072:	44f8      	add	r8, pc
438da074:	f8cd 8018 	str.w	r8, [sp, #24]
438da078:	e00d      	b.n	0x438da096
438da07a:	f8df 8650 	ldr.w	r8, [pc, #1616]	@ 0x438da6cc
438da07e:	465b      	mov	r3, fp
438da080:	44f8      	add	r8, pc
438da082:	e008      	b.n	0x438da096
438da084:	f8df 8648 	ldr.w	r8, [pc, #1608]	@ 0x438da6d0
438da088:	465b      	mov	r3, fp
438da08a:	44f8      	add	r8, pc
438da08c:	e003      	b.n	0x438da096
438da08e:	f8df 8644 	ldr.w	r8, [pc, #1604]	@ 0x438da6d4
438da092:	463b      	mov	r3, r7
438da094:	44f8      	add	r8, pc
438da096:	f884 727e 	strb.w	r7, [r4, #638]	@ 0x27e
438da09a:	f884 b281 	strb.w	fp, [r4, #641]	@ 0x281
438da09e:	f884 627f 	strb.w	r6, [r4, #639]	@ 0x27f
438da0a2:	f884 3280 	strb.w	r3, [r4, #640]	@ 0x280
438da0a6:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438da0aa:	f247 fae7 	bl	0x43b2167c
438da0ae:	2800      	cmp	r0, #0
438da0b0:	d162      	bne.n	0x438da178
438da0b2:	8b23      	ldrh	r3, [r4, #24]
438da0b4:	2b00      	cmp	r3, #0
438da0b6:	d05f      	beq.n	0x438da178
438da0b8:	f1b9 0f01 	cmp.w	r9, #1
438da0bc:	d05c      	beq.n	0x438da178
438da0be:	7e23      	ldrb	r3, [r4, #24]
438da0c0:	b1a3      	cbz	r3, 0x438da0ec
438da0c2:	7ca3      	ldrb	r3, [r4, #18]
438da0c4:	b133      	cbz	r3, 0x438da0d4
438da0c6:	3001      	adds	r0, #1
438da0c8:	4601      	mov	r1, r0
438da0ca:	f615 fd25 	bl	0x436efb18
438da0ce:	2301      	movs	r3, #1
438da0d0:	4682      	mov	sl, r0
438da0d2:	e008      	b.n	0x438da0e6
438da0d4:	7d23      	ldrb	r3, [r4, #20]
438da0d6:	2b00      	cmp	r3, #0
438da0d8:	d04e      	beq.n	0x438da178
438da0da:	2001      	movs	r0, #1
438da0dc:	2102      	movs	r1, #2
438da0de:	f615 fd1b 	bl	0x436efb18
438da0e2:	2302      	movs	r3, #2
438da0e4:	4682      	mov	sl, r0
438da0e6:	f884 3281 	strb.w	r3, [r4, #641]	@ 0x281
438da0ea:	e045      	b.n	0x438da178
438da0ec:	7e63      	ldrb	r3, [r4, #25]
438da0ee:	2b00      	cmp	r3, #0
438da0f0:	d042      	beq.n	0x438da178
438da0f2:	7ce3      	ldrb	r3, [r4, #19]
438da0f4:	b1b3      	cbz	r3, 0x438da124
438da0f6:	2124      	movs	r1, #36	@ 0x24
438da0f8:	f615 fd0e 	bl	0x436efb18
438da0fc:	9004      	str	r0, [sp, #16]
438da0fe:	2001      	movs	r0, #1
438da100:	4601      	mov	r1, r0
438da102:	f615 fd09 	bl	0x436efb18
438da106:	2324      	movs	r3, #36	@ 0x24
438da108:	2201      	movs	r2, #1
438da10a:	f884 327e 	strb.w	r3, [r4, #638]	@ 0x27e
438da10e:	f884 2281 	strb.w	r2, [r4, #641]	@ 0x281
438da112:	f884 327f 	strb.w	r3, [r4, #639]	@ 0x27f
438da116:	f884 3280 	strb.w	r3, [r4, #640]	@ 0x280
438da11a:	f8dd 8010 	ldr.w	r8, [sp, #16]
438da11e:	4682      	mov	sl, r0
438da120:	4640      	mov	r0, r8
438da122:	e028      	b.n	0x438da176
438da124:	7d63      	ldrb	r3, [r4, #21]
438da126:	b1bb      	cbz	r3, 0x438da158
438da128:	2125      	movs	r1, #37	@ 0x25
438da12a:	f615 fcf5 	bl	0x436efb18
438da12e:	2102      	movs	r1, #2
438da130:	9004      	str	r0, [sp, #16]
438da132:	2001      	movs	r0, #1
438da134:	f615 fcf0 	bl	0x436efb18
438da138:	2325      	movs	r3, #37	@ 0x25
438da13a:	2202      	movs	r2, #2
438da13c:	f884 327e 	strb.w	r3, [r4, #638]	@ 0x27e
438da140:	f884 2281 	strb.w	r2, [r4, #641]	@ 0x281
438da144:	f884 327f 	strb.w	r3, [r4, #639]	@ 0x27f
438da148:	f884 3280 	strb.w	r3, [r4, #640]	@ 0x280
438da14c:	f8dd 8010 	ldr.w	r8, [sp, #16]
438da150:	f8cd 8018 	str.w	r8, [sp, #24]
438da154:	4682      	mov	sl, r0
438da156:	e00f      	b.n	0x438da178
438da158:	7de3      	ldrb	r3, [r4, #23]
438da15a:	b16b      	cbz	r3, 0x438da178
438da15c:	2126      	movs	r1, #38	@ 0x26
438da15e:	f615 fcdb 	bl	0x436efb18
438da162:	2326      	movs	r3, #38	@ 0x26
438da164:	f884 327e 	strb.w	r3, [r4, #638]	@ 0x27e
438da168:	f884 327f 	strb.w	r3, [r4, #639]	@ 0x27f
438da16c:	f884 3280 	strb.w	r3, [r4, #640]	@ 0x280
438da170:	9004      	str	r0, [sp, #16]
438da172:	f8dd 8010 	ldr.w	r8, [sp, #16]
438da176:	9006      	str	r0, [sp, #24]
438da178:	4628      	mov	r0, r5
438da17a:	f8df 655c 	ldr.w	r6, [pc, #1372]	@ 0x438da6d8
438da17e:	f7fe fe51 	bl	0x438d8e24
438da182:	9a08      	ldr	r2, [sp, #32]
438da184:	9b08      	ldr	r3, [sp, #32]
438da186:	447e      	add	r6, pc
438da188:	f8d2 22bc 	ldr.w	r2, [r2, #700]	@ 0x2bc
438da18c:	f8d3 32c4 	ldr.w	r3, [r3, #708]	@ 0x2c4
438da190:	920d      	str	r2, [sp, #52]	@ 0x34
438da192:	930e      	str	r3, [sp, #56]	@ 0x38
438da194:	9009      	str	r0, [sp, #36]	@ 0x24
438da196:	9804      	ldr	r0, [sp, #16]
438da198:	f810 7b52 	ldrb.w	r7, [r0], #82
438da19c:	f806 7b52 	strb.w	r7, [r6], #82
438da1a0:	4631      	mov	r1, r6
438da1a2:	f247 faa2 	bl	0x43b216ea
438da1a6:	9b08      	ldr	r3, [sp, #32]
438da1a8:	f895 126b 	ldrb.w	r1, [r5, #619]	@ 0x26b
438da1ac:	f895 022a 	ldrb.w	r0, [r5, #554]	@ 0x22a
438da1b0:	f8d3 22bc 	ldr.w	r2, [r3, #700]	@ 0x2bc
438da1b4:	f247 fa7e 	bl	0x43b216b4
438da1b8:	4632      	mov	r2, r6
438da1ba:	2302      	movs	r3, #2
438da1bc:	f895 9008 	ldrb.w	r9, [r5, #8]
438da1c0:	4601      	mov	r1, r0
438da1c2:	4638      	mov	r0, r7
438da1c4:	f247 fabe 	bl	0x43b21744
438da1c8:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438da1cc:	f247 fa56 	bl	0x43b2167c
438da1d0:	2800      	cmp	r0, #0
438da1d2:	d040      	beq.n	0x438da256
438da1d4:	f8d5 3424 	ldr.w	r3, [r5, #1060]	@ 0x424
438da1d8:	2b01      	cmp	r3, #1
438da1da:	d002      	beq.n	0x438da1e2
438da1dc:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438da1e0:	b1fb      	cbz	r3, 0x438da222
438da1e2:	f8d5 2250 	ldr.w	r2, [r5, #592]	@ 0x250
438da1e6:	9e08      	ldr	r6, [sp, #32]
438da1e8:	2a04      	cmp	r2, #4
438da1ea:	f8d6 02bc 	ldr.w	r0, [r6, #700]	@ 0x2bc
438da1ee:	d804      	bhi.n	0x438da1fa
438da1f0:	f8df 34e8 	ldr.w	r3, [pc, #1256]	@ 0x438da6dc
438da1f4:	447b      	add	r3, pc
438da1f6:	5c9a      	ldrb	r2, [r3, r2]
438da1f8:	e000      	b.n	0x438da1fc
438da1fa:	2200      	movs	r2, #0
438da1fc:	f895 122a 	ldrb.w	r1, [r5, #554]	@ 0x22a
438da200:	f8df 34dc 	ldr.w	r3, [pc, #1244]	@ 0x438da6e0
438da204:	0049      	lsls	r1, r1, #1
438da206:	447b      	add	r3, pc
438da208:	2801      	cmp	r0, #1
438da20a:	bf18      	it	ne
438da20c:	3101      	addne	r1, #1
438da20e:	4638      	mov	r0, r7
438da210:	eb02 0181 	add.w	r1, r2, r1, lsl #2
438da214:	f8df 24cc 	ldr.w	r2, [pc, #1228]	@ 0x438da6e4
438da218:	447a      	add	r2, pc
438da21a:	f833 1011 	ldrh.w	r1, [r3, r1, lsl #1]
438da21e:	3252      	adds	r2, #82	@ 0x52
438da220:	e016      	b.n	0x438da250
438da222:	4628      	mov	r0, r5
438da224:	f7fe fdfe 	bl	0x438d8e24
438da228:	2813      	cmp	r0, #19
438da22a:	d114      	bne.n	0x438da256
438da22c:	f8d5 3250 	ldr.w	r3, [r5, #592]	@ 0x250
438da230:	2b01      	cmp	r3, #1
438da232:	d810      	bhi.n	0x438da256
438da234:	f894 227e 	ldrb.w	r2, [r4, #638]	@ 0x27e
438da238:	3a18      	subs	r2, #24
438da23a:	b2d2      	uxtb	r2, r2
438da23c:	2a03      	cmp	r2, #3
438da23e:	d80a      	bhi.n	0x438da256
438da240:	f8df 34a4 	ldr.w	r3, [pc, #1188]	@ 0x438da6e8
438da244:	447b      	add	r3, pc
438da246:	f833 1012 	ldrh.w	r1, [r3, r2, lsl #1]
438da24a:	b121      	cbz	r1, 0x438da256
438da24c:	4638      	mov	r0, r7
438da24e:	4632      	mov	r2, r6
438da250:	2302      	movs	r3, #2
438da252:	f247 fa77 	bl	0x43b21744
438da256:	f1b9 0f02 	cmp.w	r9, #2
438da25a:	d108      	bne.n	0x438da26e
438da25c:	f8d5 02b4 	ldr.w	r0, [r5, #692]	@ 0x2b4
438da260:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438da264:	f22d fa8c 	bl	0x43b07780
438da268:	2802      	cmp	r0, #2
438da26a:	f041 82e2 	bne.w	0x438db832
438da26e:	7d23      	ldrb	r3, [r4, #20]
438da270:	b94b      	cbnz	r3, 0x438da286
438da272:	7d62      	ldrb	r2, [r4, #21]
438da274:	b13a      	cbz	r2, 0x438da286
438da276:	f8df 2474 	ldr.w	r2, [pc, #1140]	@ 0x438da6ec
438da27a:	4638      	mov	r0, r7
438da27c:	89a1      	ldrh	r1, [r4, #12]
438da27e:	447a      	add	r2, pc
438da280:	3252      	adds	r2, #82	@ 0x52
438da282:	f247 fa5f 	bl	0x43b21744
438da286:	f895 622a 	ldrb.w	r6, [r5, #554]	@ 0x22a
438da28a:	f241 33a5 	movw	r3, #5029	@ 0x13a5
438da28e:	f241 32e8 	movw	r2, #5096	@ 0x13e8
438da292:	2e00      	cmp	r6, #0
438da294:	bf0c      	ite	eq
438da296:	4616      	moveq	r6, r2
438da298:	461e      	movne	r6, r3
438da29a:	f722 f9df 	bl	0x437fc65c
438da29e:	380c      	subs	r0, #12
438da2a0:	2802      	cmp	r0, #2
438da2a2:	d808      	bhi.n	0x438da2b6
438da2a4:	f8df 2448 	ldr.w	r2, [pc, #1096]	@ 0x438da6f0
438da2a8:	4638      	mov	r0, r7
438da2aa:	4631      	mov	r1, r6
438da2ac:	2302      	movs	r3, #2
438da2ae:	447a      	add	r2, pc
438da2b0:	3252      	adds	r2, #82	@ 0x52
438da2b2:	f247 fa47 	bl	0x43b21744
438da2b6:	f8df 643c 	ldr.w	r6, [pc, #1084]	@ 0x438da6f4
438da2ba:	f8dd e010 	ldr.w	lr, [sp, #16]
438da2be:	447e      	add	r6, pc
438da2c0:	f10e 007a 	add.w	r0, lr, #122	@ 0x7a
438da2c4:	f816 7b7a 	ldrb.w	r7, [r6], #122
438da2c8:	4631      	mov	r1, r6
438da2ca:	f247 fa0e 	bl	0x43b216ea
438da2ce:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438da2d2:	f247 f9d3 	bl	0x43b2167c
438da2d6:	2800      	cmp	r0, #0
438da2d8:	d049      	beq.n	0x438da36e
438da2da:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438da2de:	2b00      	cmp	r3, #0
438da2e0:	d13d      	bne.n	0x438da35e
438da2e2:	f8d5 032c 	ldr.w	r0, [r5, #812]	@ 0x32c
438da2e6:	b918      	cbnz	r0, 0x438da2f0
438da2e8:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438da2ec:	2b00      	cmp	r3, #0
438da2ee:	d036      	beq.n	0x438da35e
438da2f0:	f8df 3404 	ldr.w	r3, [pc, #1028]	@ 0x438da6f8
438da2f4:	f8b5 9198 	ldrh.w	r9, [r5, #408]	@ 0x198
438da2f8:	447b      	add	r3, pc
438da2fa:	eb03 0347 	add.w	r3, r3, r7, lsl #1
438da2fe:	f8b3 6078 	ldrh.w	r6, [r3, #120]	@ 0x78
438da302:	b110      	cbz	r0, 0x438da30a
438da304:	f755 fe20 	bl	0x4382ff48
438da308:	4606      	mov	r6, r0
438da30a:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438da30e:	b13b      	cbz	r3, 0x438da320
438da310:	4648      	mov	r0, r9
438da312:	4629      	mov	r1, r5
438da314:	f756 f9f6 	bl	0x43830704
438da318:	4649      	mov	r1, r9
438da31a:	f214 fc63 	bl	0x43aeebe4
438da31e:	4681      	mov	r9, r0
438da320:	45b1      	cmp	r9, r6
438da322:	bf28      	it	cs
438da324:	464e      	movcs	r6, r9
438da326:	4638      	mov	r0, r7
438da328:	230a      	movs	r3, #10
438da32a:	fa1f fb86 	uxth.w	fp, r6
438da32e:	4ef3      	ldr	r6, [pc, #972]	@ (0x438da6fc)
438da330:	4659      	mov	r1, fp
438da332:	447e      	add	r6, pc
438da334:	367a      	adds	r6, #122	@ 0x7a
438da336:	4632      	mov	r2, r6
438da338:	f247 fa04 	bl	0x43b21744
438da33c:	4638      	mov	r0, r7
438da33e:	4649      	mov	r1, r9
438da340:	4632      	mov	r2, r6
438da342:	230b      	movs	r3, #11
438da344:	f247 f9fe 	bl	0x43b21744
438da348:	4638      	mov	r0, r7
438da34a:	4649      	mov	r1, r9
438da34c:	4632      	mov	r2, r6
438da34e:	2302      	movs	r3, #2
438da350:	f247 f9f8 	bl	0x43b21744
438da354:	4638      	mov	r0, r7
438da356:	4659      	mov	r1, fp
438da358:	4632      	mov	r2, r6
438da35a:	2301      	movs	r3, #1
438da35c:	e00c      	b.n	0x438da378
438da35e:	4ae8      	ldr	r2, [pc, #928]	@ (0x438da700)
438da360:	4638      	mov	r0, r7
438da362:	f8b5 1198 	ldrh.w	r1, [r5, #408]	@ 0x198
438da366:	2308      	movs	r3, #8
438da368:	447a      	add	r2, pc
438da36a:	327a      	adds	r2, #122	@ 0x7a
438da36c:	e004      	b.n	0x438da378
438da36e:	f8b5 1198 	ldrh.w	r1, [r5, #408]	@ 0x198
438da372:	4638      	mov	r0, r7
438da374:	4632      	mov	r2, r6
438da376:	2309      	movs	r3, #9
438da378:	f247 f9e4 	bl	0x43b21744
438da37c:	7da3      	ldrb	r3, [r4, #22]
438da37e:	b943      	cbnz	r3, 0x438da392
438da380:	7de2      	ldrb	r2, [r4, #23]
438da382:	b132      	cbz	r2, 0x438da392
438da384:	4adf      	ldr	r2, [pc, #892]	@ (0x438da704)
438da386:	4638      	mov	r0, r7
438da388:	89e1      	ldrh	r1, [r4, #14]
438da38a:	447a      	add	r2, pc
438da38c:	327a      	adds	r2, #122	@ 0x7a
438da38e:	f247 f9d9 	bl	0x43b21744
438da392:	49dd      	ldr	r1, [pc, #884]	@ (0x438da708)
438da394:	9a04      	ldr	r2, [sp, #16]
438da396:	4479      	add	r1, pc
438da398:	1c90      	adds	r0, r2, #2
438da39a:	f811 7b02 	ldrb.w	r7, [r1], #2
438da39e:	f247 f9a4 	bl	0x43b216ea
438da3a2:	4628      	mov	r0, r5
438da3a4:	f7fe fd3e 	bl	0x438d8e24
438da3a8:	9b07      	ldr	r3, [sp, #28]
438da3aa:	f8dd e014 	ldr.w	lr, [sp, #20]
438da3ae:	f893 b002 	ldrb.w	fp, [r3, #2]
438da3b2:	4bd6      	ldr	r3, [pc, #856]	@ (0x438da70c)
438da3b4:	f85e 3003 	ldr.w	r3, [lr, r3]
438da3b8:	4699      	mov	r9, r3
438da3ba:	7b9a      	ldrb	r2, [r3, #14]
438da3bc:	2a01      	cmp	r2, #1
438da3be:	4606      	mov	r6, r0
438da3c0:	d11e      	bne.n	0x438da400
438da3c2:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438da3c6:	f247 f959 	bl	0x43b2167c
438da3ca:	b9c8      	cbnz	r0, 0x438da400
438da3cc:	f8d5 3618 	ldr.w	r3, [r5, #1560]	@ 0x618
438da3d0:	b9b3      	cbnz	r3, 0x438da400
438da3d2:	f9b4 00e6 	ldrsh.w	r0, [r4, #230]	@ 0xe6
438da3d6:	b128      	cbz	r0, 0x438da3e4
438da3d8:	f8b4 0146 	ldrh.w	r0, [r4, #326]	@ 0x146
438da3dc:	f8b4 3136 	ldrh.w	r3, [r4, #310]	@ 0x136
438da3e0:	1ac0      	subs	r0, r0, r3
438da3e2:	b280      	uxth	r0, r0
438da3e4:	f8b4 1176 	ldrh.w	r1, [r4, #374]	@ 0x176
438da3e8:	1808      	adds	r0, r1, r0
438da3ea:	b280      	uxth	r0, r0
438da3ec:	f211 fba3 	bl	0x43aebb36
438da3f0:	4ac7      	ldr	r2, [pc, #796]	@ (0x438da710)
438da3f2:	2301      	movs	r3, #1
438da3f4:	447a      	add	r2, pc
438da3f6:	3202      	adds	r2, #2
438da3f8:	4601      	mov	r1, r0
438da3fa:	4638      	mov	r0, r7
438da3fc:	f247 f9a2 	bl	0x43b21744
438da400:	7ca3      	ldrb	r3, [r4, #18]
438da402:	2b00      	cmp	r3, #0
438da404:	d02d      	beq.n	0x438da462
438da406:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438da40a:	2b01      	cmp	r3, #1
438da40c:	d10f      	bne.n	0x438da42e
438da40e:	f8d5 3300 	ldr.w	r3, [r5, #768]	@ 0x300
438da412:	2b01      	cmp	r3, #1
438da414:	d00b      	beq.n	0x438da42e
438da416:	f899 3048 	ldrb.w	r3, [r9, #72]	@ 0x48
438da41a:	2b01      	cmp	r3, #1
438da41c:	d12a      	bne.n	0x438da474
438da41e:	2e01      	cmp	r6, #1
438da420:	d005      	beq.n	0x438da42e
438da422:	4630      	mov	r0, r6
438da424:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438da428:	f22d f9aa 	bl	0x43b07780
438da42c:	b310      	cbz	r0, 0x438da474
438da42e:	4bb9      	ldr	r3, [pc, #740]	@ (0x438da714)
438da430:	9805      	ldr	r0, [sp, #20]
438da432:	58c3      	ldr	r3, [r0, r3]
438da434:	781b      	ldrb	r3, [r3, #0]
438da436:	b96b      	cbnz	r3, 0x438da454
438da438:	f1bb 0f00 	cmp.w	fp, #0
438da43c:	d00a      	beq.n	0x438da454
438da43e:	2e01      	cmp	r6, #1
438da440:	f001 8202 	beq.w	0x438db848
438da444:	4630      	mov	r0, r6
438da446:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438da44a:	f22d f999 	bl	0x43b07780
438da44e:	2800      	cmp	r0, #0
438da450:	f041 81fa 	bne.w	0x438db848
438da454:	4ab0      	ldr	r2, [pc, #704]	@ (0x438da718)
438da456:	4638      	mov	r0, r7
438da458:	8821      	ldrh	r1, [r4, #0]
438da45a:	2300      	movs	r3, #0
438da45c:	447a      	add	r2, pc
438da45e:	3202      	adds	r2, #2
438da460:	e006      	b.n	0x438da470
438da462:	7ce2      	ldrb	r2, [r4, #19]
438da464:	b132      	cbz	r2, 0x438da474
438da466:	4aad      	ldr	r2, [pc, #692]	@ (0x438da71c)
438da468:	4638      	mov	r0, r7
438da46a:	8921      	ldrh	r1, [r4, #8]
438da46c:	447a      	add	r2, pc
438da46e:	3202      	adds	r2, #2
438da470:	f247 f968 	bl	0x43b21744
438da474:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438da478:	f615 f9d2 	bl	0x436ef820
438da47c:	4ea8      	ldr	r6, [pc, #672]	@ (0x438da720)
438da47e:	2302      	movs	r3, #2
438da480:	447e      	add	r6, pc
438da482:	1cb2      	adds	r2, r6, #2
438da484:	4601      	mov	r1, r0
438da486:	4638      	mov	r0, r7
438da488:	f247 f95c 	bl	0x43b21744
438da48c:	9904      	ldr	r1, [sp, #16]
438da48e:	f816 7b2a 	ldrb.w	r7, [r6], #42
438da492:	f101 002a 	add.w	r0, r1, #42	@ 0x2a
438da496:	4631      	mov	r1, r6
438da498:	f247 f927 	bl	0x43b216ea
438da49c:	4628      	mov	r0, r5
438da49e:	f7fe fcc1 	bl	0x438d8e24
438da4a2:	9a07      	ldr	r2, [sp, #28]
438da4a4:	7892      	ldrb	r2, [r2, #2]
438da4a6:	9204      	str	r2, [sp, #16]
438da4a8:	4683      	mov	fp, r0
438da4aa:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438da4ae:	f247 f8e5 	bl	0x43b2167c
438da4b2:	4603      	mov	r3, r0
438da4b4:	b970      	cbnz	r0, 0x438da4d4
438da4b6:	f8d5 2500 	ldr.w	r2, [r5, #1280]	@ 0x500
438da4ba:	2a05      	cmp	r2, #5
438da4bc:	d10a      	bne.n	0x438da4d4
438da4be:	7aea      	ldrb	r2, [r5, #11]
438da4c0:	4638      	mov	r0, r7
438da4c2:	2a01      	cmp	r2, #1
438da4c4:	4632      	mov	r2, r6
438da4c6:	bf0c      	ite	eq
438da4c8:	f8b4 1138 	ldrheq.w	r1, [r4, #312]	@ 0x138
438da4cc:	f8b4 1180 	ldrhne.w	r1, [r4, #384]	@ 0x180
438da4d0:	f247 f938 	bl	0x43b21744
438da4d4:	7c23      	ldrb	r3, [r4, #16]
438da4d6:	2b00      	cmp	r3, #0
438da4d8:	d02e      	beq.n	0x438da538
438da4da:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438da4de:	2b01      	cmp	r3, #1
438da4e0:	d110      	bne.n	0x438da504
438da4e2:	f8d5 3300 	ldr.w	r3, [r5, #768]	@ 0x300
438da4e6:	2b01      	cmp	r3, #1
438da4e8:	d00c      	beq.n	0x438da504
438da4ea:	f899 3048 	ldrb.w	r3, [r9, #72]	@ 0x48
438da4ee:	2b01      	cmp	r3, #1
438da4f0:	d12b      	bne.n	0x438da54a
438da4f2:	f1bb 0f01 	cmp.w	fp, #1
438da4f6:	d005      	beq.n	0x438da504
438da4f8:	4658      	mov	r0, fp
438da4fa:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438da4fe:	f22d f93f 	bl	0x43b07780
438da502:	b310      	cbz	r0, 0x438da54a
438da504:	4b83      	ldr	r3, [pc, #524]	@ (0x438da714)
438da506:	9e05      	ldr	r6, [sp, #20]
438da508:	58f3      	ldr	r3, [r6, r3]
438da50a:	781b      	ldrb	r3, [r3, #0]
438da50c:	b96b      	cbnz	r3, 0x438da52a
438da50e:	9804      	ldr	r0, [sp, #16]
438da510:	b158      	cbz	r0, 0x438da52a
438da512:	f1bb 0f01 	cmp.w	fp, #1
438da516:	f001 819f 	beq.w	0x438db858
438da51a:	4658      	mov	r0, fp
438da51c:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438da520:	f22d f92e 	bl	0x43b07780
438da524:	2800      	cmp	r0, #0
438da526:	f041 8197 	bne.w	0x438db858
438da52a:	4a7e      	ldr	r2, [pc, #504]	@ (0x438da724)
438da52c:	4638      	mov	r0, r7
438da52e:	8861      	ldrh	r1, [r4, #2]
438da530:	2300      	movs	r3, #0
438da532:	447a      	add	r2, pc
438da534:	322a      	adds	r2, #42	@ 0x2a
438da536:	e006      	b.n	0x438da546
438da538:	7c62      	ldrb	r2, [r4, #17]
438da53a:	b132      	cbz	r2, 0x438da54a
438da53c:	4a7a      	ldr	r2, [pc, #488]	@ (0x438da728)
438da53e:	4638      	mov	r0, r7
438da540:	8961      	ldrh	r1, [r4, #10]
438da542:	447a      	add	r2, pc
438da544:	322a      	adds	r2, #42	@ 0x2a
438da546:	f247 f8fd 	bl	0x43b21744
438da54a:	4650      	mov	r0, sl
438da54c:	4b77      	ldr	r3, [pc, #476]	@ (0x438da72c)
438da54e:	f810 7b52 	ldrb.w	r7, [r0], #82
438da552:	447b      	add	r3, pc
438da554:	469b      	mov	fp, r3
438da556:	f80b 7b52 	strb.w	r7, [fp], #82
438da55a:	4659      	mov	r1, fp
438da55c:	9303      	str	r3, [sp, #12]
438da55e:	f247 f8c4 	bl	0x43b216ea
438da562:	7a2a      	ldrb	r2, [r5, #8]
438da564:	4628      	mov	r0, r5
438da566:	f8d5 62b4 	ldr.w	r6, [r5, #692]	@ 0x2b4
438da56a:	920b      	str	r2, [sp, #44]	@ 0x2c
438da56c:	960c      	str	r6, [sp, #48]	@ 0x30
438da56e:	f7fe fc59 	bl	0x438d8e24
438da572:	f8b5 e1a2 	ldrh.w	lr, [r5, #418]	@ 0x1a2
438da576:	f895 162a 	ldrb.w	r1, [r5, #1578]	@ 0x62a
438da57a:	9b03      	ldr	r3, [sp, #12]
438da57c:	f8cd e010 	str.w	lr, [sp, #16]
438da580:	910a      	str	r1, [sp, #40]	@ 0x28
438da582:	4606      	mov	r6, r0
438da584:	f8d5 068c 	ldr.w	r0, [r5, #1676]	@ 0x68c
438da588:	2e17      	cmp	r6, #23
438da58a:	900f      	str	r0, [sp, #60]	@ 0x3c
438da58c:	d109      	bne.n	0x438da5a2
438da58e:	f8b5 12f0 	ldrh.w	r1, [r5, #752]	@ 0x2f0
438da592:	465a      	mov	r2, fp
438da594:	337a      	adds	r3, #122	@ 0x7a
438da596:	8810      	ldrh	r0, [r2, #0]
438da598:	1840      	adds	r0, r0, r1
438da59a:	f822 0b02 	strh.w	r0, [r2], #2
438da59e:	429a      	cmp	r2, r3
438da5a0:	d1f9      	bne.n	0x438da596
438da5a2:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438da5a6:	2b01      	cmp	r3, #1
438da5a8:	d019      	beq.n	0x438da5de
438da5aa:	2b1a      	cmp	r3, #26
438da5ac:	d017      	beq.n	0x438da5de
438da5ae:	2b05      	cmp	r3, #5
438da5b0:	d015      	beq.n	0x438da5de
438da5b2:	2b13      	cmp	r3, #19
438da5b4:	d013      	beq.n	0x438da5de
438da5b6:	2b1f      	cmp	r3, #31
438da5b8:	d011      	beq.n	0x438da5de
438da5ba:	2b20      	cmp	r3, #32
438da5bc:	d00f      	beq.n	0x438da5de
438da5be:	2b18      	cmp	r3, #24
438da5c0:	d00d      	beq.n	0x438da5de
438da5c2:	2b02      	cmp	r3, #2
438da5c4:	d00b      	beq.n	0x438da5de
438da5c6:	2b03      	cmp	r3, #3
438da5c8:	d009      	beq.n	0x438da5de
438da5ca:	2b10      	cmp	r3, #16
438da5cc:	d007      	beq.n	0x438da5de
438da5ce:	2b0a      	cmp	r3, #10
438da5d0:	d005      	beq.n	0x438da5de
438da5d2:	2b09      	cmp	r3, #9
438da5d4:	d003      	beq.n	0x438da5de
438da5d6:	2e01      	cmp	r6, #1
438da5d8:	d110      	bne.n	0x438da5fc
438da5da:	2b1b      	cmp	r3, #27
438da5dc:	d10e      	bne.n	0x438da5fc
438da5de:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438da5e2:	2b01      	cmp	r3, #1
438da5e4:	d00a      	beq.n	0x438da5fc
438da5e6:	f899 302c 	ldrb.w	r3, [r9, #44]	@ 0x2c
438da5ea:	b93b      	cbnz	r3, 0x438da5fc
438da5ec:	4a50      	ldr	r2, [pc, #320]	@ (0x438da730)
438da5ee:	4638      	mov	r0, r7
438da5f0:	9904      	ldr	r1, [sp, #16]
438da5f2:	3302      	adds	r3, #2
438da5f4:	447a      	add	r2, pc
438da5f6:	3252      	adds	r2, #82	@ 0x52
438da5f8:	f247 f8a4 	bl	0x43b21744
438da5fc:	f895 3086 	ldrb.w	r3, [r5, #134]	@ 0x86
438da600:	b1d3      	cbz	r3, 0x438da638
438da602:	f8b5 2096 	ldrh.w	r2, [r5, #150]	@ 0x96
438da606:	f8b9 3090 	ldrh.w	r3, [r9, #144]	@ 0x90
438da60a:	429a      	cmp	r2, r3
438da60c:	d906      	bls.n	0x438da61c
438da60e:	b12b      	cbz	r3, 0x438da61c
438da610:	4a48      	ldr	r2, [pc, #288]	@ (0x438da734)
438da612:	4638      	mov	r0, r7
438da614:	f8b9 1096 	ldrh.w	r1, [r9, #150]	@ 0x96
438da618:	447a      	add	r2, pc
438da61a:	e009      	b.n	0x438da630
438da61c:	f8b9 3092 	ldrh.w	r3, [r9, #146]	@ 0x92
438da620:	429a      	cmp	r2, r3
438da622:	d909      	bls.n	0x438da638
438da624:	b143      	cbz	r3, 0x438da638
438da626:	4a44      	ldr	r2, [pc, #272]	@ (0x438da738)
438da628:	4638      	mov	r0, r7
438da62a:	f8b9 1094 	ldrh.w	r1, [r9, #148]	@ 0x94
438da62e:	447a      	add	r2, pc
438da630:	3252      	adds	r2, #82	@ 0x52
438da632:	2301      	movs	r3, #1
438da634:	f247 f886 	bl	0x43b21744
438da638:	f8d5 b2b4 	ldr.w	fp, [r5, #692]	@ 0x2b4
438da63c:	f1bb 0f01 	cmp.w	fp, #1
438da640:	d10b      	bne.n	0x438da65a
438da642:	f8b5 0096 	ldrh.w	r0, [r5, #150]	@ 0x96
438da646:	f615 fa81 	bl	0x436efb4c
438da64a:	4a3c      	ldr	r2, [pc, #240]	@ (0x438da73c)
438da64c:	465b      	mov	r3, fp
438da64e:	447a      	add	r2, pc
438da650:	3252      	adds	r2, #82	@ 0x52
438da652:	4601      	mov	r1, r0
438da654:	4638      	mov	r0, r7
438da656:	f247 f875 	bl	0x43b21744
438da65a:	f8d5 340c 	ldr.w	r3, [r5, #1036]	@ 0x40c
438da65e:	3b0c      	subs	r3, #12
438da660:	2b01      	cmp	r3, #1
438da662:	d80d      	bhi.n	0x438da680
438da664:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438da668:	b953      	cbnz	r3, 0x438da680
438da66a:	f899 302c 	ldrb.w	r3, [r9, #44]	@ 0x2c
438da66e:	b93b      	cbnz	r3, 0x438da680
438da670:	4a33      	ldr	r2, [pc, #204]	@ (0x438da740)
438da672:	4638      	mov	r0, r7
438da674:	9904      	ldr	r1, [sp, #16]
438da676:	3302      	adds	r3, #2
438da678:	447a      	add	r2, pc
438da67a:	3252      	adds	r2, #82	@ 0x52
438da67c:	f247 f862 	bl	0x43b21744
438da680:	f899 301a 	ldrb.w	r3, [r9, #26]
438da684:	b113      	cbz	r3, 0x438da68c
438da686:	2b02      	cmp	r3, #2
438da688:	f040 80bc 	bne.w	0x438da804
438da68c:	9a0f      	ldr	r2, [sp, #60]	@ 0x3c
438da68e:	2a01      	cmp	r2, #1
438da690:	d15a      	bne.n	0x438da748
438da692:	f06f 0104 	mvn.w	r1, #4
438da696:	f241 32e8 	movw	r2, #5096	@ 0x13e8
438da69a:	f8b5 051c 	ldrh.w	r0, [r5, #1308]	@ 0x51c
438da69e:	2300      	movs	r3, #0
438da6a0:	f7fe ff18 	bl	0x438d94d4
438da6a4:	4a27      	ldr	r2, [pc, #156]	@ (0x438da744)
438da6a6:	447a      	add	r2, pc
438da6a8:	4601      	mov	r1, r0
438da6aa:	e096      	b.n	0x438da7da
438da6ac:	5212      	strh	r2, [r2, r0]
438da6ae:	0074      	lsls	r4, r6, #1
438da6b0:	3842      	subs	r0, #66	@ 0x42
438da6b2:	006a      	lsls	r2, r5, #1
438da6b4:	0aac      	lsrs	r4, r5, #10
438da6b6:	0000      	movs	r0, r0
438da6b8:	3616      	adds	r6, #22
438da6ba:	006a      	lsls	r2, r5, #1
438da6bc:	386c      	subs	r0, #108	@ 0x6c
438da6be:	006a      	lsls	r2, r5, #1
438da6c0:	3852      	subs	r0, #82	@ 0x52
438da6c2:	006a      	lsls	r2, r5, #1
438da6c4:	35e6      	adds	r5, #230	@ 0xe6
438da6c6:	006a      	lsls	r2, r5, #1
438da6c8:	383a      	subs	r0, #58	@ 0x3a
438da6ca:	006a      	lsls	r2, r5, #1
438da6cc:	382c      	subs	r0, #44	@ 0x2c
438da6ce:	006a      	lsls	r2, r5, #1
438da6d0:	3822      	subs	r0, #34	@ 0x22
438da6d2:	006a      	lsls	r2, r5, #1
438da6d4:	35b8      	adds	r5, #184	@ 0xb8
438da6d6:	006a      	lsls	r2, r5, #1
438da6d8:	34c6      	adds	r4, #198	@ 0xc6
438da6da:	006a      	lsls	r2, r5, #1
438da6dc:	104b      	asrs	r3, r1, #1
438da6de:	003f      	movs	r7, r7
438da6e0:	49f8      	ldr	r1, [pc, #992]	@ (0x438daac4)
438da6e2:	0034      	movs	r4, r6
438da6e4:	3434      	adds	r4, #52	@ 0x34
438da6e6:	006a      	lsls	r2, r5, #1
438da6e8:	49da      	ldr	r1, [pc, #872]	@ (0x438daa54)
438da6ea:	0034      	movs	r4, r6
438da6ec:	33ce      	adds	r3, #206	@ 0xce
438da6ee:	006a      	lsls	r2, r5, #1
438da6f0:	339e      	adds	r3, #158	@ 0x9e
438da6f2:	006a      	lsls	r2, r5, #1
438da6f4:	338e      	adds	r3, #142	@ 0x8e
438da6f6:	006a      	lsls	r2, r5, #1
438da6f8:	3354      	adds	r3, #84	@ 0x54
438da6fa:	006a      	lsls	r2, r5, #1
438da6fc:	331a      	adds	r3, #26
438da6fe:	006a      	lsls	r2, r5, #1
438da700:	32e4      	adds	r2, #228	@ 0xe4
438da702:	006a      	lsls	r2, r5, #1
438da704:	32c2      	adds	r2, #194	@ 0xc2
438da706:	006a      	lsls	r2, r5, #1
438da708:	32b6      	adds	r2, #182	@ 0xb6
438da70a:	006a      	lsls	r2, r5, #1
438da70c:	0414      	lsls	r4, r2, #16
438da70e:	0000      	movs	r0, r0
438da710:	3258      	adds	r2, #88	@ 0x58
438da712:	006a      	lsls	r2, r5, #1
438da714:	6418      	str	r0, [r3, #64]	@ 0x40
438da716:	0000      	movs	r0, r0
438da718:	31f0      	adds	r1, #240	@ 0xf0
438da71a:	006a      	lsls	r2, r5, #1
438da71c:	31e0      	adds	r1, #224	@ 0xe0
438da71e:	006a      	lsls	r2, r5, #1
438da720:	31cc      	adds	r1, #204	@ 0xcc
438da722:	006a      	lsls	r2, r5, #1
438da724:	311a      	adds	r1, #26
438da726:	006a      	lsls	r2, r5, #1
438da728:	310a      	adds	r1, #10
438da72a:	006a      	lsls	r2, r5, #1
438da72c:	335a      	adds	r3, #90	@ 0x5a
438da72e:	006a      	lsls	r2, r5, #1
438da730:	32b8      	adds	r2, #184	@ 0xb8
438da732:	006a      	lsls	r2, r5, #1
438da734:	3294      	adds	r2, #148	@ 0x94
438da736:	006a      	lsls	r2, r5, #1
438da738:	327e      	adds	r2, #126	@ 0x7e
438da73a:	006a      	lsls	r2, r5, #1
438da73c:	325e      	adds	r2, #94	@ 0x5e
438da73e:	006a      	lsls	r2, r5, #1
438da740:	3234      	adds	r2, #52	@ 0x34
438da742:	006a      	lsls	r2, r5, #1
438da744:	3206      	adds	r2, #6
438da746:	006a      	lsls	r2, r5, #1
438da748:	9b0a      	ldr	r3, [sp, #40]	@ 0x28
438da74a:	2105      	movs	r1, #5
438da74c:	f003 000f 	and.w	r0, r3, #15
438da750:	f485 fb0a 	bl	0x4355fd68
438da754:	f8dd e028 	ldr.w	lr, [sp, #40]	@ 0x28
438da758:	1f73      	subs	r3, r6, #5
438da75a:	2b01      	cmp	r3, #1
438da75c:	ea4f 111e 	mov.w	r1, lr, lsr #4
438da760:	eb01 0141 	add.w	r1, r1, r1, lsl #1
438da764:	4401      	add	r1, r0
438da766:	b2c9      	uxtb	r1, r1
438da768:	d91d      	bls.n	0x438da7a6
438da76a:	2e08      	cmp	r6, #8
438da76c:	d01b      	beq.n	0x438da7a6
438da76e:	2e15      	cmp	r6, #21
438da770:	d019      	beq.n	0x438da7a6
438da772:	2e16      	cmp	r6, #22
438da774:	d017      	beq.n	0x438da7a6
438da776:	2e09      	cmp	r6, #9
438da778:	d015      	beq.n	0x438da7a6
438da77a:	2e13      	cmp	r6, #19
438da77c:	d013      	beq.n	0x438da7a6
438da77e:	2e14      	cmp	r6, #20
438da780:	d011      	beq.n	0x438da7a6
438da782:	2e1a      	cmp	r6, #26
438da784:	d00f      	beq.n	0x438da7a6
438da786:	2e1b      	cmp	r6, #27
438da788:	d00d      	beq.n	0x438da7a6
438da78a:	2e1c      	cmp	r6, #28
438da78c:	d00b      	beq.n	0x438da7a6
438da78e:	2e1e      	cmp	r6, #30
438da790:	d009      	beq.n	0x438da7a6
438da792:	2e25      	cmp	r6, #37	@ 0x25
438da794:	d007      	beq.n	0x438da7a6
438da796:	2e24      	cmp	r6, #36	@ 0x24
438da798:	d005      	beq.n	0x438da7a6
438da79a:	2e2a      	cmp	r6, #42	@ 0x2a
438da79c:	d003      	beq.n	0x438da7a6
438da79e:	2e0c      	cmp	r6, #12
438da7a0:	d001      	beq.n	0x438da7a6
438da7a2:	2e1d      	cmp	r6, #29
438da7a4:	d11b      	bne.n	0x438da7de
438da7a6:	980c      	ldr	r0, [sp, #48]	@ 0x30
438da7a8:	2806      	cmp	r0, #6
438da7aa:	f8b5 051c 	ldrh.w	r0, [r5, #1308]	@ 0x51c
438da7ae:	d109      	bne.n	0x438da7c4
438da7b0:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438da7b4:	2b06      	cmp	r3, #6
438da7b6:	d105      	bne.n	0x438da7c4
438da7b8:	f247 f8f0 	bl	0x43b2199c
438da7bc:	f5a0 7180 	sub.w	r1, r0, #256	@ 0x100
438da7c0:	b289      	uxth	r1, r1
438da7c2:	e007      	b.n	0x438da7d4
438da7c4:	4249      	negs	r1, r1
438da7c6:	f44f 5298 	mov.w	r2, #4864	@ 0x1300
438da7ca:	2300      	movs	r3, #0
438da7cc:	b249      	sxtb	r1, r1
438da7ce:	f7fe fe81 	bl	0x438d94d4
438da7d2:	4601      	mov	r1, r0
438da7d4:	f8df 2a04 	ldr.w	r2, [pc, #2564]	@ 0x438db1dc
438da7d8:	447a      	add	r2, pc
438da7da:	4638      	mov	r0, r7
438da7dc:	e00e      	b.n	0x438da7fc
438da7de:	f1a6 0311 	sub.w	r3, r6, #17
438da7e2:	2b01      	cmp	r3, #1
438da7e4:	d80e      	bhi.n	0x438da804
438da7e6:	f8b5 051c 	ldrh.w	r0, [r5, #1308]	@ 0x51c
438da7ea:	f247 f8d7 	bl	0x43b2199c
438da7ee:	f8df 29f0 	ldr.w	r2, [pc, #2544]	@ 0x438db1e0
438da7f2:	447a      	add	r2, pc
438da7f4:	f5a0 7180 	sub.w	r1, r0, #256	@ 0x100
438da7f8:	4638      	mov	r0, r7
438da7fa:	b289      	uxth	r1, r1
438da7fc:	3252      	adds	r2, #82	@ 0x52
438da7fe:	2302      	movs	r3, #2
438da800:	f246 ffa0 	bl	0x43b21744
438da804:	f899 300e 	ldrb.w	r3, [r9, #14]
438da808:	2b01      	cmp	r3, #1
438da80a:	d03a      	beq.n	0x438da882
438da80c:	990b      	ldr	r1, [sp, #44]	@ 0x2c
438da80e:	1f0b      	subs	r3, r1, #4
438da810:	b2db      	uxtb	r3, r3
438da812:	2b02      	cmp	r3, #2
438da814:	d835      	bhi.n	0x438da882
438da816:	4628      	mov	r0, r5
438da818:	f7fe fb4c 	bl	0x438d8eb4
438da81c:	2800      	cmp	r0, #0
438da81e:	d030      	beq.n	0x438da882
438da820:	f8cd 9010 	str.w	r9, [sp, #16]
438da824:	f04f 0b01 	mov.w	fp, #1
438da828:	46a9      	mov	r9, r5
438da82a:	4625      	mov	r5, r4
438da82c:	e013      	b.n	0x438da856
438da82e:	4658      	mov	r0, fp
438da830:	f8b5 4136 	ldrh.w	r4, [r5, #310]	@ 0x136
438da834:	f246 ff74 	bl	0x43b21720
438da838:	4284      	cmp	r4, r0
438da83a:	d208      	bcs.n	0x438da84e
438da83c:	f10b 3bff 	add.w	fp, fp, #4294967295	@ 0xffffffff
438da840:	462c      	mov	r4, r5
438da842:	464d      	mov	r5, r9
438da844:	f8dd 9010 	ldr.w	r9, [sp, #16]
438da848:	fa5f fb8b 	uxtb.w	fp, fp
438da84c:	e00b      	b.n	0x438da866
438da84e:	f10b 0b01 	add.w	fp, fp, #1
438da852:	fa5f fb8b 	uxtb.w	fp, fp
438da856:	f246 fede 	bl	0x43b21616
438da85a:	4583      	cmp	fp, r0
438da85c:	d3e7      	bcc.n	0x438da82e
438da85e:	462c      	mov	r4, r5
438da860:	464d      	mov	r5, r9
438da862:	f8dd 9010 	ldr.w	r9, [sp, #16]
438da866:	4658      	mov	r0, fp
438da868:	f246 ff4c 	bl	0x43b21704
438da86c:	2e21      	cmp	r6, #33	@ 0x21
438da86e:	4601      	mov	r1, r0
438da870:	d007      	beq.n	0x438da882
438da872:	f8df 2970 	ldr.w	r2, [pc, #2416]	@ 0x438db1e4
438da876:	4638      	mov	r0, r7
438da878:	2301      	movs	r3, #1
438da87a:	447a      	add	r2, pc
438da87c:	3252      	adds	r2, #82	@ 0x52
438da87e:	f246 ff61 	bl	0x43b21744
438da882:	f8b5 1440 	ldrh.w	r1, [r5, #1088]	@ 0x440
438da886:	b139      	cbz	r1, 0x438da898
438da888:	f8df 295c 	ldr.w	r2, [pc, #2396]	@ 0x438db1e8
438da88c:	4638      	mov	r0, r7
438da88e:	2302      	movs	r3, #2
438da890:	447a      	add	r2, pc
438da892:	3252      	adds	r2, #82	@ 0x52
438da894:	f246 ff56 	bl	0x43b21744
438da898:	7d23      	ldrb	r3, [r4, #20]
438da89a:	b13b      	cbz	r3, 0x438da8ac
438da89c:	f8df 294c 	ldr.w	r2, [pc, #2380]	@ 0x438db1ec
438da8a0:	4638      	mov	r0, r7
438da8a2:	88a1      	ldrh	r1, [r4, #4]
438da8a4:	2300      	movs	r3, #0
438da8a6:	447a      	add	r2, pc
438da8a8:	3252      	adds	r2, #82	@ 0x52
438da8aa:	e007      	b.n	0x438da8bc
438da8ac:	7d62      	ldrb	r2, [r4, #21]
438da8ae:	b13a      	cbz	r2, 0x438da8c0
438da8b0:	f8df 293c 	ldr.w	r2, [pc, #2364]	@ 0x438db1f0
438da8b4:	4638      	mov	r0, r7
438da8b6:	89a1      	ldrh	r1, [r4, #12]
438da8b8:	447a      	add	r2, pc
438da8ba:	3252      	adds	r2, #82	@ 0x52
438da8bc:	f246 ff42 	bl	0x43b21744
438da8c0:	f895 622a 	ldrb.w	r6, [r5, #554]	@ 0x22a
438da8c4:	f241 33a5 	movw	r3, #5029	@ 0x13a5
438da8c8:	f241 32e8 	movw	r2, #5096	@ 0x13e8
438da8cc:	2e00      	cmp	r6, #0
438da8ce:	bf0c      	ite	eq
438da8d0:	4616      	moveq	r6, r2
438da8d2:	461e      	movne	r6, r3
438da8d4:	f899 3084 	ldrb.w	r3, [r9, #132]	@ 0x84
438da8d8:	2b01      	cmp	r3, #1
438da8da:	bf08      	it	eq
438da8dc:	f44f 5680 	moveq.w	r6, #4096	@ 0x1000
438da8e0:	f721 febc 	bl	0x437fc65c
438da8e4:	380c      	subs	r0, #12
438da8e6:	2802      	cmp	r0, #2
438da8e8:	d808      	bhi.n	0x438da8fc
438da8ea:	f8df 2908 	ldr.w	r2, [pc, #2312]	@ 0x438db1f4
438da8ee:	4638      	mov	r0, r7
438da8f0:	4631      	mov	r1, r6
438da8f2:	2302      	movs	r3, #2
438da8f4:	447a      	add	r2, pc
438da8f6:	3252      	adds	r2, #82	@ 0x52
438da8f8:	f246 ff24 	bl	0x43b21744
438da8fc:	f8df 78f8 	ldr.w	r7, [pc, #2296]	@ 0x438db1f8
438da900:	f10a 007a 	add.w	r0, sl, #122	@ 0x7a
438da904:	447f      	add	r7, pc
438da906:	4639      	mov	r1, r7
438da908:	f811 6b7a 	ldrb.w	r6, [r1], #122
438da90c:	f246 feed 	bl	0x43b216ea
438da910:	f8df 38e8 	ldr.w	r3, [pc, #2280]	@ 0x438db1fc
438da914:	9a05      	ldr	r2, [sp, #20]
438da916:	f8b5 1196 	ldrh.w	r1, [r5, #406]	@ 0x196
438da91a:	58d3      	ldr	r3, [r2, r3]
438da91c:	681b      	ldr	r3, [r3, #0]
438da91e:	f8b3 b01e 	ldrh.w	fp, [r3, #30]
438da922:	f8d5 3328 	ldr.w	r3, [r5, #808]	@ 0x328
438da926:	bb63      	cbnz	r3, 0x438da982
438da928:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438da92c:	b34b      	cbz	r3, 0x438da982
438da92e:	eb07 0746 	add.w	r7, r7, r6, lsl #1
438da932:	f8d5 032c 	ldr.w	r0, [r5, #812]	@ 0x32c
438da936:	468b      	mov	fp, r1
438da938:	f8b7 7078 	ldrh.w	r7, [r7, #120]	@ 0x78
438da93c:	9704      	str	r7, [sp, #16]
438da93e:	b120      	cbz	r0, 0x438da94a
438da940:	9103      	str	r1, [sp, #12]
438da942:	f755 fb01 	bl	0x4382ff48
438da946:	9903      	ldr	r1, [sp, #12]
438da948:	9004      	str	r0, [sp, #16]
438da94a:	f8d5 3330 	ldr.w	r3, [r5, #816]	@ 0x330
438da94e:	b123      	cbz	r3, 0x438da95a
438da950:	4608      	mov	r0, r1
438da952:	4629      	mov	r1, r5
438da954:	f755 fed6 	bl	0x43830704
438da958:	4683      	mov	fp, r0
438da95a:	f8df 78a4 	ldr.w	r7, [pc, #2212]	@ 0x438db200
438da95e:	4659      	mov	r1, fp
438da960:	4630      	mov	r0, r6
438da962:	2302      	movs	r3, #2
438da964:	447f      	add	r7, pc
438da966:	377a      	adds	r7, #122	@ 0x7a
438da968:	463a      	mov	r2, r7
438da96a:	f246 feeb 	bl	0x43b21744
438da96e:	9b04      	ldr	r3, [sp, #16]
438da970:	4630      	mov	r0, r6
438da972:	463a      	mov	r2, r7
438da974:	459b      	cmp	fp, r3
438da976:	bf38      	it	cc
438da978:	469b      	movcc	fp, r3
438da97a:	2301      	movs	r3, #1
438da97c:	fa1f f18b 	uxth.w	r1, fp
438da980:	e029      	b.n	0x438da9d6
438da982:	f8df 2880 	ldr.w	r2, [pc, #2176]	@ 0x438db204
438da986:	2302      	movs	r3, #2
438da988:	4630      	mov	r0, r6
438da98a:	447a      	add	r2, pc
438da98c:	327a      	adds	r2, #122	@ 0x7a
438da98e:	f246 fed9 	bl	0x43b21744
438da992:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438da996:	2b01      	cmp	r3, #1
438da998:	d00f      	beq.n	0x438da9ba
438da99a:	2b1a      	cmp	r3, #26
438da99c:	d00d      	beq.n	0x438da9ba
438da99e:	2b05      	cmp	r3, #5
438da9a0:	d00b      	beq.n	0x438da9ba
438da9a2:	2b13      	cmp	r3, #19
438da9a4:	d009      	beq.n	0x438da9ba
438da9a6:	2b1f      	cmp	r3, #31
438da9a8:	d007      	beq.n	0x438da9ba
438da9aa:	2b20      	cmp	r3, #32
438da9ac:	d005      	beq.n	0x438da9ba
438da9ae:	2b18      	cmp	r3, #24
438da9b0:	d003      	beq.n	0x438da9ba
438da9b2:	2b02      	cmp	r3, #2
438da9b4:	d001      	beq.n	0x438da9ba
438da9b6:	2b03      	cmp	r3, #3
438da9b8:	d10f      	bne.n	0x438da9da
438da9ba:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438da9be:	2b01      	cmp	r3, #1
438da9c0:	d00b      	beq.n	0x438da9da
438da9c2:	f1bb 0f00 	cmp.w	fp, #0
438da9c6:	d008      	beq.n	0x438da9da
438da9c8:	f8df 283c 	ldr.w	r2, [pc, #2108]	@ 0x438db208
438da9cc:	4630      	mov	r0, r6
438da9ce:	4659      	mov	r1, fp
438da9d0:	2302      	movs	r3, #2
438da9d2:	447a      	add	r2, pc
438da9d4:	327a      	adds	r2, #122	@ 0x7a
438da9d6:	f246 feb5 	bl	0x43b21744
438da9da:	7da3      	ldrb	r3, [r4, #22]
438da9dc:	b13b      	cbz	r3, 0x438da9ee
438da9de:	f8df 282c 	ldr.w	r2, [pc, #2092]	@ 0x438db20c
438da9e2:	4630      	mov	r0, r6
438da9e4:	88e1      	ldrh	r1, [r4, #6]
438da9e6:	2300      	movs	r3, #0
438da9e8:	447a      	add	r2, pc
438da9ea:	327a      	adds	r2, #122	@ 0x7a
438da9ec:	e007      	b.n	0x438da9fe
438da9ee:	7de2      	ldrb	r2, [r4, #23]
438da9f0:	b13a      	cbz	r2, 0x438daa02
438da9f2:	f8df 281c 	ldr.w	r2, [pc, #2076]	@ 0x438db210
438da9f6:	4630      	mov	r0, r6
438da9f8:	89e1      	ldrh	r1, [r4, #14]
438da9fa:	447a      	add	r2, pc
438da9fc:	327a      	adds	r2, #122	@ 0x7a
438da9fe:	f246 fea1 	bl	0x43b21744
438daa02:	f8df 7810 	ldr.w	r7, [pc, #2064]	@ 0x438db214
438daa06:	f10a 0002 	add.w	r0, sl, #2
438daa0a:	447f      	add	r7, pc
438daa0c:	f817 6b02 	ldrb.w	r6, [r7], #2
438daa10:	4639      	mov	r1, r7
438daa12:	f246 fe6a 	bl	0x43b216ea
438daa16:	4628      	mov	r0, r5
438daa18:	f7fe fa04 	bl	0x438d8e24
438daa1c:	f895 e008 	ldrb.w	lr, [r5, #8]
438daa20:	f895 3088 	ldrb.w	r3, [r5, #136]	@ 0x88
438daa24:	f8cd e030 	str.w	lr, [sp, #48]	@ 0x30
438daa28:	4683      	mov	fp, r0
438daa2a:	b1d3      	cbz	r3, 0x438daa62
438daa2c:	f8b5 3098 	ldrh.w	r3, [r5, #152]	@ 0x98
438daa30:	f8b9 2094 	ldrh.w	r2, [r9, #148]	@ 0x94
438daa34:	4293      	cmp	r3, r2
438daa36:	d905      	bls.n	0x438daa44
438daa38:	b122      	cbz	r2, 0x438daa44
438daa3a:	4630      	mov	r0, r6
438daa3c:	f8b9 1092 	ldrh.w	r1, [r9, #146]	@ 0x92
438daa40:	463a      	mov	r2, r7
438daa42:	e00b      	b.n	0x438daa5c
438daa44:	f8b9 2096 	ldrh.w	r2, [r9, #150]	@ 0x96
438daa48:	4293      	cmp	r3, r2
438daa4a:	d90a      	bls.n	0x438daa62
438daa4c:	b14a      	cbz	r2, 0x438daa62
438daa4e:	f8df 27c8 	ldr.w	r2, [pc, #1992]	@ 0x438db218
438daa52:	4630      	mov	r0, r6
438daa54:	f8b9 1090 	ldrh.w	r1, [r9, #144]	@ 0x90
438daa58:	447a      	add	r2, pc
438daa5a:	3202      	adds	r2, #2
438daa5c:	2301      	movs	r3, #1
438daa5e:	f246 fe71 	bl	0x43b21744
438daa62:	f1bb 0f02 	cmp.w	fp, #2
438daa66:	d170      	bne.n	0x438dab4a
438daa68:	f83a b016 	ldrh.w	fp, [sl, r6, lsl #1]
438daa6c:	f615 fb58 	bl	0x436f0120
438daa70:	b920      	cbnz	r0, 0x438daa7c
438daa72:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438daa76:	f614 ff93 	bl	0x436ef9a0
438daa7a:	e000      	b.n	0x438daa7e
438daa7c:	2000      	movs	r0, #0
438daa7e:	2300      	movs	r3, #0
438daa80:	f8cd 902c 	str.w	r9, [sp, #44]	@ 0x2c
438daa84:	9004      	str	r0, [sp, #16]
438daa86:	46c1      	mov	r9, r8
438daa88:	950a      	str	r5, [sp, #40]	@ 0x28
438daa8a:	46b0      	mov	r8, r6
438daa8c:	4626      	mov	r6, r4
438daa8e:	461c      	mov	r4, r3
438daa90:	e051      	b.n	0x438dab36
438daa92:	b2e7      	uxtb	r7, r4
438daa94:	88b5      	ldrh	r5, [r6, #4]
438daa96:	4638      	mov	r0, r7
438daa98:	f246 fe34 	bl	0x43b21704
438daa9c:	4285      	cmp	r5, r0
438daa9e:	d848      	bhi.n	0x438dab32
438daaa0:	4634      	mov	r4, r6
438daaa2:	9d0a      	ldr	r5, [sp, #40]	@ 0x28
438daaa4:	4646      	mov	r6, r8
438daaa6:	46c8      	mov	r8, r9
438daaa8:	f8dd 902c 	ldr.w	r9, [sp, #44]	@ 0x2c
438daaac:	2f00      	cmp	r7, #0
438daaae:	d04d      	beq.n	0x438dab4c
438daab0:	4628      	mov	r0, r5
438daab2:	f246 fd81 	bl	0x43b215b8
438daab6:	b9e0      	cbnz	r0, 0x438daaf2
438daab8:	4638      	mov	r0, r7
438daaba:	f246 fe31 	bl	0x43b21720
438daabe:	9904      	ldr	r1, [sp, #16]
438daac0:	fa00 f081 	sxtah	r0, r0, r1
438daac4:	4558      	cmp	r0, fp
438daac6:	dd05      	ble.n	0x438daad4
438daac8:	f8df 2750 	ldr.w	r2, [pc, #1872]	@ 0x438db21c
438daacc:	4630      	mov	r0, r6
438daace:	4659      	mov	r1, fp
438daad0:	447a      	add	r2, pc
438daad2:	e009      	b.n	0x438daae8
438daad4:	4638      	mov	r0, r7
438daad6:	f246 fe23 	bl	0x43b21720
438daada:	9a04      	ldr	r2, [sp, #16]
438daadc:	1881      	adds	r1, r0, r2
438daade:	f8df 2740 	ldr.w	r2, [pc, #1856]	@ 0x438db220
438daae2:	4630      	mov	r0, r6
438daae4:	447a      	add	r2, pc
438daae6:	b289      	uxth	r1, r1
438daae8:	3202      	adds	r2, #2
438daaea:	2302      	movs	r3, #2
438daaec:	f246 fe2a 	bl	0x43b21744
438daaf0:	e02c      	b.n	0x438dab4c
438daaf2:	4638      	mov	r0, r7
438daaf4:	f246 fe14 	bl	0x43b21720
438daaf8:	f8ba 3002 	ldrh.w	r3, [sl, #2]
438daafc:	f8dd e010 	ldr.w	lr, [sp, #16]
438dab00:	2200      	movs	r2, #0
438dab02:	ebc3 030e 	rsb	r3, r3, lr
438dab06:	18c3      	adds	r3, r0, r3
438dab08:	b29b      	uxth	r3, r3
438dab0a:	e00e      	b.n	0x438dab2a
438dab0c:	f8df 1714 	ldr.w	r1, [pc, #1812]	@ 0x438db224
438dab10:	4479      	add	r1, pc
438dab12:	3102      	adds	r1, #2
438dab14:	f831 0012 	ldrh.w	r0, [r1, r2, lsl #1]
438dab18:	18c0      	adds	r0, r0, r3
438dab1a:	4558      	cmp	r0, fp
438dab1c:	bfd4      	ite	le
438dab1e:	f821 0012 	strhle.w	r0, [r1, r2, lsl #1]
438dab22:	f821 b012 	strhgt.w	fp, [r1, r2, lsl #1]
438dab26:	3201      	adds	r2, #1
438dab28:	b292      	uxth	r2, r2
438dab2a:	1e71      	subs	r1, r6, #1
438dab2c:	428a      	cmp	r2, r1
438dab2e:	dbed      	blt.n	0x438dab0c
438dab30:	e00c      	b.n	0x438dab4c
438dab32:	3401      	adds	r4, #1
438dab34:	b2a4      	uxth	r4, r4
438dab36:	f246 fd6e 	bl	0x43b21616
438dab3a:	4284      	cmp	r4, r0
438dab3c:	d3a9      	bcc.n	0x438daa92
438dab3e:	4634      	mov	r4, r6
438dab40:	9d0a      	ldr	r5, [sp, #40]	@ 0x28
438dab42:	4646      	mov	r6, r8
438dab44:	46c8      	mov	r8, r9
438dab46:	f8dd 902c 	ldr.w	r9, [sp, #44]	@ 0x2c
438dab4a:	2700      	movs	r7, #0
438dab4c:	f899 300e 	ldrb.w	r3, [r9, #14]
438dab50:	2b01      	cmp	r3, #1
438dab52:	d129      	bne.n	0x438daba8
438dab54:	f8d5 3618 	ldr.w	r3, [r5, #1560]	@ 0x618
438dab58:	b1db      	cbz	r3, 0x438dab92
438dab5a:	f895 361f 	ldrb.w	r3, [r5, #1567]	@ 0x61f
438dab5e:	2b01      	cmp	r3, #1
438dab60:	d109      	bne.n	0x438dab76
438dab62:	f8df 26c4 	ldr.w	r2, [pc, #1732]	@ 0x438db228
438dab66:	4630      	mov	r0, r6
438dab68:	f8b4 12aa 	ldrh.w	r1, [r4, #682]	@ 0x2aa
438dab6c:	3301      	adds	r3, #1
438dab6e:	447a      	add	r2, pc
438dab70:	3202      	adds	r2, #2
438dab72:	f246 fde7 	bl	0x43b21744
438dab76:	f895 3620 	ldrb.w	r3, [r5, #1568]	@ 0x620
438dab7a:	2b01      	cmp	r3, #1
438dab7c:	d109      	bne.n	0x438dab92
438dab7e:	f8df 26ac 	ldr.w	r2, [pc, #1708]	@ 0x438db22c
438dab82:	4630      	mov	r0, r6
438dab84:	f8b4 12b0 	ldrh.w	r1, [r4, #688]	@ 0x2b0
438dab88:	3b01      	subs	r3, #1
438dab8a:	447a      	add	r2, pc
438dab8c:	3202      	adds	r2, #2
438dab8e:	f246 fdd9 	bl	0x43b21744
438dab92:	f64d fce7 	bl	0x43728564
438dab96:	b340      	cbz	r0, 0x438dabea
438dab98:	f8d5 0294 	ldr.w	r0, [r5, #660]	@ 0x294
438dab9c:	f764 ffb0 	bl	0x4383fb00
438daba0:	2800      	cmp	r0, #0
438daba2:	f040 8661 	bne.w	0x438db868
438daba6:	e020      	b.n	0x438dabea
438daba8:	980c      	ldr	r0, [sp, #48]	@ 0x30
438dabaa:	1f03      	subs	r3, r0, #4
438dabac:	b2db      	uxtb	r3, r3
438dabae:	2b02      	cmp	r3, #2
438dabb0:	d80d      	bhi.n	0x438dabce
438dabb2:	4628      	mov	r0, r5
438dabb4:	f7fe f97e 	bl	0x438d8eb4
438dabb8:	b148      	cbz	r0, 0x438dabce
438dabba:	f8df 2674 	ldr.w	r2, [pc, #1652]	@ 0x438db230
438dabbe:	4630      	mov	r0, r6
438dabc0:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438dabc4:	2300      	movs	r3, #0
438dabc6:	447a      	add	r2, pc
438dabc8:	3202      	adds	r2, #2
438dabca:	f246 fdbb 	bl	0x43b21744
438dabce:	f895 361f 	ldrb.w	r3, [r5, #1567]	@ 0x61f
438dabd2:	2b01      	cmp	r3, #1
438dabd4:	d109      	bne.n	0x438dabea
438dabd6:	f8df 265c 	ldr.w	r2, [pc, #1628]	@ 0x438db234
438dabda:	4630      	mov	r0, r6
438dabdc:	f8b4 12aa 	ldrh.w	r1, [r4, #682]	@ 0x2aa
438dabe0:	3301      	adds	r3, #1
438dabe2:	447a      	add	r2, pc
438dabe4:	3202      	adds	r2, #2
438dabe6:	f246 fdad 	bl	0x43b21744
438dabea:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438dabee:	2b02      	cmp	r3, #2
438dabf0:	d10f      	bne.n	0x438dac12
438dabf2:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438dabf6:	2b01      	cmp	r3, #1
438dabf8:	d00b      	beq.n	0x438dac12
438dabfa:	f8d5 32ac 	ldr.w	r3, [r5, #684]	@ 0x2ac
438dabfe:	2b01      	cmp	r3, #1
438dac00:	d107      	bne.n	0x438dac12
438dac02:	9303      	str	r3, [sp, #12]
438dac04:	f64d fc56 	bl	0x437284b4
438dac08:	9b03      	ldr	r3, [sp, #12]
438dac0a:	4683      	mov	fp, r0
438dac0c:	2800      	cmp	r0, #0
438dac0e:	f000 8634 	beq.w	0x438db87a
438dac12:	f8df 3624 	ldr.w	r3, [pc, #1572]	@ 0x438db238
438dac16:	2200      	movs	r2, #0
438dac18:	447b      	add	r3, pc
438dac1a:	701a      	strb	r2, [r3, #0]
438dac1c:	e00b      	b.n	0x438dac36
438dac1e:	f8df 261c 	ldr.w	r2, [pc, #1564]	@ 0x438db23c
438dac22:	4630      	mov	r0, r6
438dac24:	f8b4 116e 	ldrh.w	r1, [r4, #366]	@ 0x16e
438dac28:	465b      	mov	r3, fp
438dac2a:	447a      	add	r2, pc
438dac2c:	3202      	adds	r2, #2
438dac2e:	f246 fd89 	bl	0x43b21744
438dac32:	f889 b000 	strb.w	fp, [r9]
438dac36:	7ca3      	ldrb	r3, [r4, #18]
438dac38:	b13b      	cbz	r3, 0x438dac4a
438dac3a:	f8df 2604 	ldr.w	r2, [pc, #1540]	@ 0x438db240
438dac3e:	4630      	mov	r0, r6
438dac40:	8821      	ldrh	r1, [r4, #0]
438dac42:	2300      	movs	r3, #0
438dac44:	447a      	add	r2, pc
438dac46:	3202      	adds	r2, #2
438dac48:	e007      	b.n	0x438dac5a
438dac4a:	7ce2      	ldrb	r2, [r4, #19]
438dac4c:	b13a      	cbz	r2, 0x438dac5e
438dac4e:	f8df 25f4 	ldr.w	r2, [pc, #1524]	@ 0x438db244
438dac52:	4630      	mov	r0, r6
438dac54:	8921      	ldrh	r1, [r4, #8]
438dac56:	447a      	add	r2, pc
438dac58:	3202      	adds	r2, #2
438dac5a:	f246 fd73 	bl	0x43b21744
438dac5e:	b967      	cbnz	r7, 0x438dac7a
438dac60:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438dac64:	f614 fddc 	bl	0x436ef820
438dac68:	f8df 25dc 	ldr.w	r2, [pc, #1500]	@ 0x438db248
438dac6c:	2302      	movs	r3, #2
438dac6e:	447a      	add	r2, pc
438dac70:	3202      	adds	r2, #2
438dac72:	4601      	mov	r1, r0
438dac74:	4630      	mov	r0, r6
438dac76:	f246 fd65 	bl	0x43b21744
438dac7a:	f8df 15d0 	ldr.w	r1, [pc, #1488]	@ 0x438db24c
438dac7e:	f10a 002a 	add.w	r0, sl, #42	@ 0x2a
438dac82:	4479      	add	r1, pc
438dac84:	f811 6b2a 	ldrb.w	r6, [r1], #42
438dac88:	f246 fd2f 	bl	0x43b216ea
438dac8c:	7a2b      	ldrb	r3, [r5, #8]
438dac8e:	3b04      	subs	r3, #4
438dac90:	b2db      	uxtb	r3, r3
438dac92:	2b02      	cmp	r3, #2
438dac94:	d903      	bls.n	0x438dac9e
438dac96:	f895 361f 	ldrb.w	r3, [r5, #1567]	@ 0x61f
438dac9a:	2b01      	cmp	r3, #1
438dac9c:	d109      	bne.n	0x438dacb2
438dac9e:	f8df 25b0 	ldr.w	r2, [pc, #1456]	@ 0x438db250
438daca2:	4630      	mov	r0, r6
438daca4:	f8b4 1138 	ldrh.w	r1, [r4, #312]	@ 0x138
438daca8:	2300      	movs	r3, #0
438dacaa:	447a      	add	r2, pc
438dacac:	322a      	adds	r2, #42	@ 0x2a
438dacae:	f246 fd49 	bl	0x43b21744
438dacb2:	7c23      	ldrb	r3, [r4, #16]
438dacb4:	b13b      	cbz	r3, 0x438dacc6
438dacb6:	f8df 259c 	ldr.w	r2, [pc, #1436]	@ 0x438db254
438dacba:	4630      	mov	r0, r6
438dacbc:	8861      	ldrh	r1, [r4, #2]
438dacbe:	2300      	movs	r3, #0
438dacc0:	447a      	add	r2, pc
438dacc2:	322a      	adds	r2, #42	@ 0x2a
438dacc4:	e007      	b.n	0x438dacd6
438dacc6:	7c62      	ldrb	r2, [r4, #17]
438dacc8:	b13a      	cbz	r2, 0x438dacda
438dacca:	f8df 258c 	ldr.w	r2, [pc, #1420]	@ 0x438db258
438dacce:	4630      	mov	r0, r6
438dacd0:	8961      	ldrh	r1, [r4, #10]
438dacd2:	447a      	add	r2, pc
438dacd4:	322a      	adds	r2, #42	@ 0x2a
438dacd6:	f246 fd35 	bl	0x43b21744
438dacda:	f8d5 64fc 	ldr.w	r6, [r5, #1276]	@ 0x4fc
438dacde:	2e00      	cmp	r6, #0
438dace0:	d14c      	bne.n	0x438dad7c
438dace2:	f8d5 3504 	ldr.w	r3, [r5, #1284]	@ 0x504
438dace6:	2b01      	cmp	r3, #1
438dace8:	d148      	bne.n	0x438dad7c
438dacea:	e041      	b.n	0x438dad70
438dacec:	eb07 0346 	add.w	r3, r7, r6, lsl #1
438dacf0:	f8b5 150e 	ldrh.w	r1, [r5, #1294]	@ 0x50e
438dacf4:	8858      	ldrh	r0, [r3, #2]
438dacf6:	f200 f8d1 	bl	0x43adae9c
438dacfa:	f106 0328 	add.w	r3, r6, #40	@ 0x28
438dacfe:	eb07 0743 	add.w	r7, r7, r3, lsl #1
438dad02:	f8b7 9002 	ldrh.w	r9, [r7, #2]
438dad06:	4581      	cmp	r9, r0
438dad08:	bf88      	it	hi
438dad0a:	8078      	strhhi	r0, [r7, #2]
438dad0c:	4628      	mov	r0, r5
438dad0e:	f7fe f889 	bl	0x438d8e24
438dad12:	2821      	cmp	r0, #33	@ 0x21
438dad14:	d103      	bne.n	0x438dad1e
438dad16:	f895 3286 	ldrb.w	r3, [r5, #646]	@ 0x286
438dad1a:	2b01      	cmp	r3, #1
438dad1c:	d126      	bne.n	0x438dad6c
438dad1e:	f8df 353c 	ldr.w	r3, [pc, #1340]	@ 0x438db25c
438dad22:	1c72      	adds	r2, r6, #1
438dad24:	447b      	add	r3, pc
438dad26:	eb03 0046 	add.w	r0, r3, r6, lsl #1
438dad2a:	eb03 0142 	add.w	r1, r3, r2, lsl #1
438dad2e:	8840      	ldrh	r0, [r0, #2]
438dad30:	8849      	ldrh	r1, [r1, #2]
438dad32:	4288      	cmp	r0, r1
438dad34:	d108      	bne.n	0x438dad48
438dad36:	eb03 0146 	add.w	r1, r3, r6, lsl #1
438dad3a:	460b      	mov	r3, r1
438dad3c:	f8b1 107a 	ldrh.w	r1, [r1, #122]	@ 0x7a
438dad40:	f8b3 307c 	ldrh.w	r3, [r3, #124]	@ 0x7c
438dad44:	4299      	cmp	r1, r3
438dad46:	d011      	beq.n	0x438dad6c
438dad48:	f8df 3514 	ldr.w	r3, [pc, #1300]	@ 0x438db260
438dad4c:	3228      	adds	r2, #40	@ 0x28
438dad4e:	f64f 70ff 	movw	r0, #65535	@ 0xffff
438dad52:	447b      	add	r3, pc
438dad54:	eb03 0242 	add.w	r2, r3, r2, lsl #1
438dad58:	8851      	ldrh	r1, [r2, #2]
438dad5a:	4281      	cmp	r1, r0
438dad5c:	d006      	beq.n	0x438dad6c
438dad5e:	4589      	cmp	r9, r1
438dad60:	d804      	bhi.n	0x438dad6c
438dad62:	eb03 0346 	add.w	r3, r3, r6, lsl #1
438dad66:	f8b3 3052 	ldrh.w	r3, [r3, #82]	@ 0x52
438dad6a:	8053      	strh	r3, [r2, #2]
438dad6c:	3601      	adds	r6, #1
438dad6e:	b2f6      	uxtb	r6, r6
438dad70:	f8df 74f0 	ldr.w	r7, [pc, #1264]	@ 0x438db264
438dad74:	447f      	add	r7, pc
438dad76:	783b      	ldrb	r3, [r7, #0]
438dad78:	42b3      	cmp	r3, r6
438dad7a:	d8b7      	bhi.n	0x438dacec
438dad7c:	f8d5 32b4 	ldr.w	r3, [r5, #692]	@ 0x2b4
438dad80:	2b02      	cmp	r3, #2
438dad82:	d13a      	bne.n	0x438dadfa
438dad84:	4628      	mov	r0, r5
438dad86:	f246 fc17 	bl	0x43b215b8
438dad8a:	2800      	cmp	r0, #0
438dad8c:	d035      	beq.n	0x438dadfa
438dad8e:	f8df 34d8 	ldr.w	r3, [pc, #1240]	@ 0x438db268
438dad92:	447b      	add	r3, pc
438dad94:	7818      	ldrb	r0, [r3, #0]
438dad96:	2300      	movs	r3, #0
438dad98:	1e41      	subs	r1, r0, #1
438dad9a:	e00f      	b.n	0x438dadbc
438dad9c:	f8df 24cc 	ldr.w	r2, [pc, #1228]	@ 0x438db26c
438dada0:	447a      	add	r2, pc
438dada2:	eb02 0743 	add.w	r7, r2, r3, lsl #1
438dada6:	f103 0301 	add.w	r3, r3, #1
438dadaa:	463e      	mov	r6, r7
438dadac:	8d7f      	ldrh	r7, [r7, #42]	@ 0x2a
438dadae:	8db6      	ldrh	r6, [r6, #44]	@ 0x2c
438dadb0:	42b7      	cmp	r7, r6
438dadb2:	d002      	beq.n	0x438dadba
438dadb4:	b29b      	uxth	r3, r3
438dadb6:	b923      	cbnz	r3, 0x438dadc2
438dadb8:	e01f      	b.n	0x438dadfa
438dadba:	b29b      	uxth	r3, r3
438dadbc:	428b      	cmp	r3, r1
438dadbe:	dbed      	blt.n	0x438dad9c
438dadc0:	e01b      	b.n	0x438dadfa
438dadc2:	eb02 0143 	add.w	r1, r2, r3, lsl #1
438dadc6:	eb02 0643 	add.w	r6, r2, r3, lsl #1
438dadca:	f832 7013 	ldrh.w	r7, [r2, r3, lsl #1]
438dadce:	eb02 0243 	add.w	r2, r2, r3, lsl #1
438dadd2:	8d09      	ldrh	r1, [r1, #40]	@ 0x28
438dadd4:	8876      	ldrh	r6, [r6, #2]
438dadd6:	8d52      	ldrh	r2, [r2, #42]	@ 0x2a
438dadd8:	1bbe      	subs	r6, r7, r6
438dadda:	1a52      	subs	r2, r2, r1
438daddc:	b2b6      	uxth	r6, r6
438dadde:	b292      	uxth	r2, r2
438dade0:	4296      	cmp	r6, r2
438dade2:	d308      	bcc.n	0x438dadf6
438dade4:	e009      	b.n	0x438dadfa
438dade6:	f8df 2488 	ldr.w	r2, [pc, #1160]	@ 0x438db270
438dadea:	447a      	add	r2, pc
438dadec:	eb02 0243 	add.w	r2, r2, r3, lsl #1
438dadf0:	3301      	adds	r3, #1
438dadf2:	b29b      	uxth	r3, r3
438dadf4:	8551      	strh	r1, [r2, #42]	@ 0x2a
438dadf6:	4283      	cmp	r3, r0
438dadf8:	d3f5      	bcc.n	0x438dade6
438dadfa:	9809      	ldr	r0, [sp, #36]	@ 0x24
438dadfc:	2810      	cmp	r0, #16
438dadfe:	d003      	beq.n	0x438dae08
438dae00:	2817      	cmp	r0, #23
438dae02:	d001      	beq.n	0x438dae08
438dae04:	280e      	cmp	r0, #14
438dae06:	d10b      	bne.n	0x438dae20
438dae08:	f8df 0468 	ldr.w	r0, [pc, #1128]	@ 0x438db274
438dae0c:	4641      	mov	r1, r8
438dae0e:	22ca      	movs	r2, #202	@ 0xca
438dae10:	4478      	add	r0, pc
438dae12:	f0ea ea86 	blx	0x439c5320
438dae16:	9909      	ldr	r1, [sp, #36]	@ 0x24
438dae18:	2910      	cmp	r1, #16
438dae1a:	f040 80dc 	bne.w	0x438dafd6
438dae1e:	e0df      	b.n	0x438dafe0
438dae20:	9a0e      	ldr	r2, [sp, #56]	@ 0x38
438dae22:	b152      	cbz	r2, 0x438dae3a
438dae24:	9b0d      	ldr	r3, [sp, #52]	@ 0x34
438dae26:	b15b      	cbz	r3, 0x438dae40
438dae28:	f8df 944c 	ldr.w	r9, [pc, #1100]	@ 0x438db278
438dae2c:	44f9      	add	r9, pc
438dae2e:	ebb8 0909 	subs.w	r9, r8, r9
438dae32:	bf18      	it	ne
438dae34:	f04f 0901 	movne.w	r9, #1
438dae38:	e004      	b.n	0x438dae44
438dae3a:	f8dd 9038 	ldr.w	r9, [sp, #56]	@ 0x38
438dae3e:	e001      	b.n	0x438dae44
438dae40:	f8dd 9034 	ldr.w	r9, [sp, #52]	@ 0x34
438dae44:	4640      	mov	r0, r8
438dae46:	f8df 6434 	ldr.w	r6, [pc, #1076]	@ 0x438db27c
438dae4a:	f810 ab52 	ldrb.w	sl, [r0], #82
438dae4e:	447e      	add	r6, pc
438dae50:	4637      	mov	r7, r6
438dae52:	f807 ab52 	strb.w	sl, [r7], #82
438dae56:	4639      	mov	r1, r7
438dae58:	f246 fc47 	bl	0x43b216ea
438dae5c:	4628      	mov	r0, r5
438dae5e:	f7fd ffe1 	bl	0x438d8e24
438dae62:	9b08      	ldr	r3, [sp, #32]
438dae64:	f895 126b 	ldrb.w	r1, [r5, #619]	@ 0x26b
438dae68:	f8d3 22bc 	ldr.w	r2, [r3, #700]	@ 0x2bc
438dae6c:	4683      	mov	fp, r0
438dae6e:	f895 022a 	ldrb.w	r0, [r5, #554]	@ 0x22a
438dae72:	f246 fc1f 	bl	0x43b216b4
438dae76:	f1ab 0b11 	sub.w	fp, fp, #17
438dae7a:	2302      	movs	r3, #2
438dae7c:	463a      	mov	r2, r7
438dae7e:	4601      	mov	r1, r0
438dae80:	4650      	mov	r0, sl
438dae82:	f246 fc5f 	bl	0x43b21744
438dae86:	f1bb 0f01 	cmp.w	fp, #1
438dae8a:	d80a      	bhi.n	0x438daea2
438dae8c:	9f08      	ldr	r7, [sp, #32]
438dae8e:	f895 022a 	ldrb.w	r0, [r5, #554]	@ 0x22a
438dae92:	f895 126b 	ldrb.w	r1, [r5, #619]	@ 0x26b
438dae96:	f8d7 22bc 	ldr.w	r2, [r7, #700]	@ 0x2bc
438dae9a:	f246 fc0b 	bl	0x43b216b4
438dae9e:	f8a6 0052 	strh.w	r0, [r6, #82]	@ 0x52
438daea2:	7d63      	ldrb	r3, [r4, #21]
438daea4:	b13b      	cbz	r3, 0x438daeb6
438daea6:	4af6      	ldr	r2, [pc, #984]	@ (0x438db280)
438daea8:	4650      	mov	r0, sl
438daeaa:	89a1      	ldrh	r1, [r4, #12]
438daeac:	2300      	movs	r3, #0
438daeae:	447a      	add	r2, pc
438daeb0:	3252      	adds	r2, #82	@ 0x52
438daeb2:	f246 fc47 	bl	0x43b21744
438daeb6:	4ef3      	ldr	r6, [pc, #972]	@ (0x438db284)
438daeb8:	f108 007a 	add.w	r0, r8, #122	@ 0x7a
438daebc:	447e      	add	r6, pc
438daebe:	f816 7b7a 	ldrb.w	r7, [r6], #122
438daec2:	4631      	mov	r1, r6
438daec4:	f246 fc11 	bl	0x43b216ea
438daec8:	2308      	movs	r3, #8
438daeca:	4638      	mov	r0, r7
438daecc:	f8b5 1198 	ldrh.w	r1, [r5, #408]	@ 0x198
438daed0:	4632      	mov	r2, r6
438daed2:	f246 fc37 	bl	0x43b21744
438daed6:	7de3      	ldrb	r3, [r4, #23]
438daed8:	b12b      	cbz	r3, 0x438daee6
438daeda:	4638      	mov	r0, r7
438daedc:	89e1      	ldrh	r1, [r4, #14]
438daede:	4632      	mov	r2, r6
438daee0:	2300      	movs	r3, #0
438daee2:	f246 fc2f 	bl	0x43b21744
438daee6:	49e8      	ldr	r1, [pc, #928]	@ (0x438db288)
438daee8:	f108 0002 	add.w	r0, r8, #2
438daeec:	4479      	add	r1, pc
438daeee:	f811 7b02 	ldrb.w	r7, [r1], #2
438daef2:	f246 fbfa 	bl	0x43b216ea
438daef6:	4628      	mov	r0, r5
438daef8:	f7fd ff94 	bl	0x438d8e24
438daefc:	4be3      	ldr	r3, [pc, #908]	@ (0x438db28c)
438daefe:	f8dd e014 	ldr.w	lr, [sp, #20]
438daf02:	f85e 3003 	ldr.w	r3, [lr, r3]
438daf06:	f893 302b 	ldrb.w	r3, [r3, #43]	@ 0x2b
438daf0a:	4606      	mov	r6, r0
438daf0c:	b10b      	cbz	r3, 0x438daf12
438daf0e:	2b01      	cmp	r3, #1
438daf10:	e002      	b.n	0x438daf18
438daf12:	f8d5 3618 	ldr.w	r3, [r5, #1560]	@ 0x618
438daf16:	2b03      	cmp	r3, #3
438daf18:	d004      	beq.n	0x438daf24
438daf1a:	f089 0301 	eor.w	r3, r9, #1
438daf1e:	f013 0fff 	tst.w	r3, #255	@ 0xff
438daf22:	d012      	beq.n	0x438daf4a
438daf24:	f9b4 30e6 	ldrsh.w	r3, [r4, #230]	@ 0xe6
438daf28:	b13b      	cbz	r3, 0x438daf3a
438daf2a:	4ad9      	ldr	r2, [pc, #868]	@ (0x438db290)
438daf2c:	4638      	mov	r0, r7
438daf2e:	f8b4 1146 	ldrh.w	r1, [r4, #326]	@ 0x146
438daf32:	2300      	movs	r3, #0
438daf34:	447a      	add	r2, pc
438daf36:	3202      	adds	r2, #2
438daf38:	e005      	b.n	0x438daf46
438daf3a:	4ad6      	ldr	r2, [pc, #856]	@ (0x438db294)
438daf3c:	4638      	mov	r0, r7
438daf3e:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438daf42:	447a      	add	r2, pc
438daf44:	3202      	adds	r2, #2
438daf46:	f246 fbfd 	bl	0x43b21744
438daf4a:	2e01      	cmp	r6, #1
438daf4c:	d109      	bne.n	0x438daf62
438daf4e:	7ca3      	ldrb	r3, [r4, #18]
438daf50:	b13b      	cbz	r3, 0x438daf62
438daf52:	4ad1      	ldr	r2, [pc, #836]	@ (0x438db298)
438daf54:	4638      	mov	r0, r7
438daf56:	8821      	ldrh	r1, [r4, #0]
438daf58:	2300      	movs	r3, #0
438daf5a:	447a      	add	r2, pc
438daf5c:	3202      	adds	r2, #2
438daf5e:	f246 fbf1 	bl	0x43b21744
438daf62:	7ce3      	ldrb	r3, [r4, #19]
438daf64:	b13b      	cbz	r3, 0x438daf76
438daf66:	4acd      	ldr	r2, [pc, #820]	@ (0x438db29c)
438daf68:	4638      	mov	r0, r7
438daf6a:	8921      	ldrh	r1, [r4, #8]
438daf6c:	2300      	movs	r3, #0
438daf6e:	447a      	add	r2, pc
438daf70:	3202      	adds	r2, #2
438daf72:	f246 fbe7 	bl	0x43b21744
438daf76:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438daf7a:	f614 fc51 	bl	0x436ef820
438daf7e:	4ec8      	ldr	r6, [pc, #800]	@ (0x438db2a0)
438daf80:	2302      	movs	r3, #2
438daf82:	447e      	add	r6, pc
438daf84:	1cb2      	adds	r2, r6, #2
438daf86:	4601      	mov	r1, r0
438daf88:	4638      	mov	r0, r7
438daf8a:	f246 fbdb 	bl	0x43b21744
438daf8e:	4631      	mov	r1, r6
438daf90:	f108 002a 	add.w	r0, r8, #42	@ 0x2a
438daf94:	f811 7b2a 	ldrb.w	r7, [r1], #42
438daf98:	f246 fba7 	bl	0x43b216ea
438daf9c:	f8d5 3500 	ldr.w	r3, [r5, #1280]	@ 0x500
438dafa0:	2b05      	cmp	r3, #5
438dafa2:	d004      	beq.n	0x438dafae
438dafa4:	2b01      	cmp	r3, #1
438dafa6:	d002      	beq.n	0x438dafae
438dafa8:	f1b9 0f00 	cmp.w	r9, #0
438dafac:	d108      	bne.n	0x438dafc0
438dafae:	4abd      	ldr	r2, [pc, #756]	@ (0x438db2a4)
438dafb0:	4638      	mov	r0, r7
438dafb2:	f8b4 1138 	ldrh.w	r1, [r4, #312]	@ 0x138
438dafb6:	2300      	movs	r3, #0
438dafb8:	447a      	add	r2, pc
438dafba:	322a      	adds	r2, #42	@ 0x2a
438dafbc:	f246 fbc2 	bl	0x43b21744
438dafc0:	7c63      	ldrb	r3, [r4, #17]
438dafc2:	b1a3      	cbz	r3, 0x438dafee
438dafc4:	4ab8      	ldr	r2, [pc, #736]	@ (0x438db2a8)
438dafc6:	4638      	mov	r0, r7
438dafc8:	8961      	ldrh	r1, [r4, #10]
438dafca:	2300      	movs	r3, #0
438dafcc:	447a      	add	r2, pc
438dafce:	322a      	adds	r2, #42	@ 0x2a
438dafd0:	f246 fbb8 	bl	0x43b21744
438dafd4:	e00b      	b.n	0x438dafee
438dafd6:	9809      	ldr	r0, [sp, #36]	@ 0x24
438dafd8:	2817      	cmp	r0, #23
438dafda:	d001      	beq.n	0x438dafe0
438dafdc:	280e      	cmp	r0, #14
438dafde:	d106      	bne.n	0x438dafee
438dafe0:	48b2      	ldr	r0, [pc, #712]	@ (0x438db2ac)
438dafe2:	22ca      	movs	r2, #202	@ 0xca
438dafe4:	9906      	ldr	r1, [sp, #24]
438dafe6:	4478      	add	r0, pc
438dafe8:	f0ea e99a 	blx	0x439c5320
438dafec:	e1a1      	b.n	0x438db332
438dafee:	9806      	ldr	r0, [sp, #24]
438daff0:	49af      	ldr	r1, [pc, #700]	@ (0x438db2b0)
438daff2:	f810 6b52 	ldrb.w	r6, [r0], #82
438daff6:	4479      	add	r1, pc
438daff8:	f801 6b52 	strb.w	r6, [r1], #82
438daffc:	f246 fb75 	bl	0x43b216ea
438db000:	f895 219c 	ldrb.w	r2, [r5, #412]	@ 0x19c
438db004:	9908      	ldr	r1, [sp, #32]
438db006:	2a04      	cmp	r2, #4
438db008:	f895 322a 	ldrb.w	r3, [r5, #554]	@ 0x22a
438db00c:	f8d1 02bc 	ldr.w	r0, [r1, #700]	@ 0x2bc
438db010:	d014      	beq.n	0x438db03c
438db012:	2a05      	cmp	r2, #5
438db014:	d00d      	beq.n	0x438db032
438db016:	2a03      	cmp	r2, #3
438db018:	d110      	bne.n	0x438db03c
438db01a:	b113      	cbz	r3, 0x438db022
438db01c:	f241 53a5 	movw	r3, #5541	@ 0x15a5
438db020:	e001      	b.n	0x438db026
438db022:	f241 63a5 	movw	r3, #5797	@ 0x16a5
438db026:	f241 51e8 	movw	r1, #5608	@ 0x15e8
438db02a:	2801      	cmp	r0, #1
438db02c:	bf08      	it	eq
438db02e:	4619      	moveq	r1, r3
438db030:	e00b      	b.n	0x438db04a
438db032:	f241 32a5 	movw	r2, #5029	@ 0x13a5
438db036:	f241 31e8 	movw	r1, #5096	@ 0x13e8
438db03a:	e003      	b.n	0x438db044
438db03c:	f241 42a5 	movw	r2, #5285	@ 0x14a5
438db040:	f241 41e8 	movw	r1, #5352	@ 0x14e8
438db044:	2b00      	cmp	r3, #0
438db046:	bf18      	it	ne
438db048:	4611      	movne	r1, r2
438db04a:	4f9a      	ldr	r7, [pc, #616]	@ (0x438db2b4)
438db04c:	2302      	movs	r3, #2
438db04e:	4630      	mov	r0, r6
438db050:	447f      	add	r7, pc
438db052:	3752      	adds	r7, #82	@ 0x52
438db054:	463a      	mov	r2, r7
438db056:	f246 fb75 	bl	0x43b21744
438db05a:	7d63      	ldrb	r3, [r4, #21]
438db05c:	b12b      	cbz	r3, 0x438db06a
438db05e:	4630      	mov	r0, r6
438db060:	89a1      	ldrh	r1, [r4, #12]
438db062:	463a      	mov	r2, r7
438db064:	2300      	movs	r3, #0
438db066:	f246 fb6d 	bl	0x43b21744
438db06a:	4e93      	ldr	r6, [pc, #588]	@ (0x438db2b8)
438db06c:	9a06      	ldr	r2, [sp, #24]
438db06e:	447e      	add	r6, pc
438db070:	f102 007a 	add.w	r0, r2, #122	@ 0x7a
438db074:	f816 7b7a 	ldrb.w	r7, [r6], #122
438db078:	4631      	mov	r1, r6
438db07a:	f246 fb36 	bl	0x43b216ea
438db07e:	2307      	movs	r3, #7
438db080:	4638      	mov	r0, r7
438db082:	f8b5 119a 	ldrh.w	r1, [r5, #410]	@ 0x19a
438db086:	4632      	mov	r2, r6
438db088:	f246 fb5c 	bl	0x43b21744
438db08c:	7de3      	ldrb	r3, [r4, #23]
438db08e:	b12b      	cbz	r3, 0x438db09c
438db090:	4638      	mov	r0, r7
438db092:	89e1      	ldrh	r1, [r4, #14]
438db094:	4632      	mov	r2, r6
438db096:	2300      	movs	r3, #0
438db098:	f246 fb54 	bl	0x43b21744
438db09c:	4987      	ldr	r1, [pc, #540]	@ (0x438db2bc)
438db09e:	9b06      	ldr	r3, [sp, #24]
438db0a0:	4479      	add	r1, pc
438db0a2:	1c98      	adds	r0, r3, #2
438db0a4:	f811 6b02 	ldrb.w	r6, [r1], #2
438db0a8:	f246 fb1f 	bl	0x43b216ea
438db0ac:	4628      	mov	r0, r5
438db0ae:	f7fd feb9 	bl	0x438d8e24
438db0b2:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438db0b6:	2b02      	cmp	r3, #2
438db0b8:	4607      	mov	r7, r0
438db0ba:	d106      	bne.n	0x438db0ca
438db0bc:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438db0c0:	2b01      	cmp	r3, #1
438db0c2:	d002      	beq.n	0x438db0ca
438db0c4:	f8b4 1176 	ldrh.w	r1, [r4, #374]	@ 0x176
438db0c8:	e001      	b.n	0x438db0ce
438db0ca:	f8b4 115e 	ldrh.w	r1, [r4, #350]	@ 0x15e
438db0ce:	4a7c      	ldr	r2, [pc, #496]	@ (0x438db2c0)
438db0d0:	2301      	movs	r3, #1
438db0d2:	4630      	mov	r0, r6
438db0d4:	447a      	add	r2, pc
438db0d6:	3202      	adds	r2, #2
438db0d8:	f246 fb34 	bl	0x43b21744
438db0dc:	2f10      	cmp	r7, #16
438db0de:	d001      	beq.n	0x438db0e4
438db0e0:	2f0e      	cmp	r7, #14
438db0e2:	d108      	bne.n	0x438db0f6
438db0e4:	4a77      	ldr	r2, [pc, #476]	@ (0x438db2c4)
438db0e6:	4630      	mov	r0, r6
438db0e8:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438db0ec:	2300      	movs	r3, #0
438db0ee:	447a      	add	r2, pc
438db0f0:	3202      	adds	r2, #2
438db0f2:	f246 fb27 	bl	0x43b21744
438db0f6:	4b65      	ldr	r3, [pc, #404]	@ (0x438db28c)
438db0f8:	f8dd e014 	ldr.w	lr, [sp, #20]
438db0fc:	f85e 7003 	ldr.w	r7, [lr, r3]
438db100:	7bbb      	ldrb	r3, [r7, #14]
438db102:	2b01      	cmp	r3, #1
438db104:	d121      	bne.n	0x438db14a
438db106:	f9b4 00e6 	ldrsh.w	r0, [r4, #230]	@ 0xe6
438db10a:	b128      	cbz	r0, 0x438db118
438db10c:	f8b4 0146 	ldrh.w	r0, [r4, #326]	@ 0x146
438db110:	f8b4 3136 	ldrh.w	r3, [r4, #310]	@ 0x136
438db114:	1ac0      	subs	r0, r0, r3
438db116:	b280      	uxth	r0, r0
438db118:	f8b4 1176 	ldrh.w	r1, [r4, #374]	@ 0x176
438db11c:	f8df 81a8 	ldr.w	r8, [pc, #424]	@ 0x438db2c8
438db120:	1808      	adds	r0, r1, r0
438db122:	44f8      	add	r8, pc
438db124:	b280      	uxth	r0, r0
438db126:	f108 0802 	add.w	r8, r8, #2
438db12a:	f210 fd04 	bl	0x43aebb36
438db12e:	4642      	mov	r2, r8
438db130:	2300      	movs	r3, #0
438db132:	4601      	mov	r1, r0
438db134:	4630      	mov	r0, r6
438db136:	f246 fb05 	bl	0x43b21744
438db13a:	f8b7 10ce 	ldrh.w	r1, [r7, #206]	@ 0xce
438db13e:	b189      	cbz	r1, 0x438db164
438db140:	1e70      	subs	r0, r6, #1
438db142:	4642      	mov	r2, r8
438db144:	2301      	movs	r3, #1
438db146:	b280      	uxth	r0, r0
438db148:	e00a      	b.n	0x438db160
438db14a:	4628      	mov	r0, r5
438db14c:	f7fd feb2 	bl	0x438d8eb4
438db150:	b140      	cbz	r0, 0x438db164
438db152:	4a5e      	ldr	r2, [pc, #376]	@ (0x438db2cc)
438db154:	4630      	mov	r0, r6
438db156:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438db15a:	2300      	movs	r3, #0
438db15c:	447a      	add	r2, pc
438db15e:	3202      	adds	r2, #2
438db160:	f246 faf0 	bl	0x43b21744
438db164:	7bbb      	ldrb	r3, [r7, #14]
438db166:	2b01      	cmp	r3, #1
438db168:	d109      	bne.n	0x438db17e
438db16a:	f897 30cd 	ldrb.w	r3, [r7, #205]	@ 0xcd
438db16e:	b133      	cbz	r3, 0x438db17e
438db170:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438db174:	f614 fb54 	bl	0x436ef820
438db178:	4b55      	ldr	r3, [pc, #340]	@ (0x438db2d0)
438db17a:	447b      	add	r3, pc
438db17c:	8058      	strh	r0, [r3, #2]
438db17e:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438db182:	f614 fb4d 	bl	0x436ef820
438db186:	4f53      	ldr	r7, [pc, #332]	@ (0x438db2d4)
438db188:	2302      	movs	r3, #2
438db18a:	447f      	add	r7, pc
438db18c:	3702      	adds	r7, #2
438db18e:	463a      	mov	r2, r7
438db190:	4601      	mov	r1, r0
438db192:	4630      	mov	r0, r6
438db194:	f246 fad6 	bl	0x43b21744
438db198:	7ce3      	ldrb	r3, [r4, #19]
438db19a:	b12b      	cbz	r3, 0x438db1a8
438db19c:	4630      	mov	r0, r6
438db19e:	8921      	ldrh	r1, [r4, #8]
438db1a0:	463a      	mov	r2, r7
438db1a2:	2300      	movs	r3, #0
438db1a4:	f246 face 	bl	0x43b21744
438db1a8:	494b      	ldr	r1, [pc, #300]	@ (0x438db2d8)
438db1aa:	9a06      	ldr	r2, [sp, #24]
438db1ac:	4479      	add	r1, pc
438db1ae:	f102 002a 	add.w	r0, r2, #42	@ 0x2a
438db1b2:	f811 6b2a 	ldrb.w	r6, [r1], #42
438db1b6:	f246 fa98 	bl	0x43b216ea
438db1ba:	4628      	mov	r0, r5
438db1bc:	f7fd fe32 	bl	0x438d8e24
438db1c0:	f8d5 3294 	ldr.w	r3, [r5, #660]	@ 0x294
438db1c4:	2b02      	cmp	r3, #2
438db1c6:	4607      	mov	r7, r0
438db1c8:	f040 8088 	bne.w	0x438db2dc
438db1cc:	f8d5 3650 	ldr.w	r3, [r5, #1616]	@ 0x650
438db1d0:	2b01      	cmp	r3, #1
438db1d2:	f000 8083 	beq.w	0x438db2dc
438db1d6:	f8b4 1176 	ldrh.w	r1, [r4, #374]	@ 0x176
438db1da:	e081      	b.n	0x438db2e0
438db1dc:	30d4      	adds	r0, #212	@ 0xd4
438db1de:	006a      	lsls	r2, r5, #1
438db1e0:	30ba      	adds	r0, #186	@ 0xba
438db1e2:	006a      	lsls	r2, r5, #1
438db1e4:	3032      	adds	r0, #50	@ 0x32
438db1e6:	006a      	lsls	r2, r5, #1
438db1e8:	301c      	adds	r0, #28
438db1ea:	006a      	lsls	r2, r5, #1
438db1ec:	3006      	adds	r0, #6
438db1ee:	006a      	lsls	r2, r5, #1
438db1f0:	2ff4      	cmp	r7, #244	@ 0xf4
438db1f2:	006a      	lsls	r2, r5, #1
438db1f4:	2fb8      	cmp	r7, #184	@ 0xb8
438db1f6:	006a      	lsls	r2, r5, #1
438db1f8:	2fa8      	cmp	r7, #168	@ 0xa8
438db1fa:	006a      	lsls	r2, r5, #1
438db1fc:	619c      	str	r4, [r3, #24]
438db1fe:	0000      	movs	r0, r0
438db200:	2f48      	cmp	r7, #72	@ 0x48
438db202:	006a      	lsls	r2, r5, #1
438db204:	2f22      	cmp	r7, #34	@ 0x22
438db206:	006a      	lsls	r2, r5, #1
438db208:	2eda      	cmp	r6, #218	@ 0xda
438db20a:	006a      	lsls	r2, r5, #1
438db20c:	2ec4      	cmp	r6, #196	@ 0xc4
438db20e:	006a      	lsls	r2, r5, #1
438db210:	2eb2      	cmp	r6, #178	@ 0xb2
438db212:	006a      	lsls	r2, r5, #1
438db214:	2ea2      	cmp	r6, #162	@ 0xa2
438db216:	006a      	lsls	r2, r5, #1
438db218:	2e54      	cmp	r6, #84	@ 0x54
438db21a:	006a      	lsls	r2, r5, #1
438db21c:	2ddc      	cmp	r5, #220	@ 0xdc
438db21e:	006a      	lsls	r2, r5, #1
438db220:	2dc8      	cmp	r5, #200	@ 0xc8
438db222:	006a      	lsls	r2, r5, #1
438db224:	2d9c      	cmp	r5, #156	@ 0x9c
438db226:	006a      	lsls	r2, r5, #1
438db228:	2d3e      	cmp	r5, #62	@ 0x3e
438db22a:	006a      	lsls	r2, r5, #1
438db22c:	2d22      	cmp	r5, #34	@ 0x22
438db22e:	006a      	lsls	r2, r5, #1
438db230:	2ce6      	cmp	r4, #230	@ 0xe6
438db232:	006a      	lsls	r2, r5, #1
438db234:	2cca      	cmp	r4, #202	@ 0xca
438db236:	006a      	lsls	r2, r5, #1
438db238:	7521      	strb	r1, [r4, #20]
438db23a:	006c      	lsls	r4, r5, #1
438db23c:	2c82      	cmp	r4, #130	@ 0x82
438db23e:	006a      	lsls	r2, r5, #1
438db240:	2c68      	cmp	r4, #104	@ 0x68
438db242:	006a      	lsls	r2, r5, #1
438db244:	2c56      	cmp	r4, #86	@ 0x56
438db246:	006a      	lsls	r2, r5, #1
438db248:	2c3e      	cmp	r4, #62	@ 0x3e
438db24a:	006a      	lsls	r2, r5, #1
438db24c:	2c2a      	cmp	r4, #42	@ 0x2a
438db24e:	006a      	lsls	r2, r5, #1
438db250:	2c02      	cmp	r4, #2
438db252:	006a      	lsls	r2, r5, #1
438db254:	2bec      	cmp	r3, #236	@ 0xec
438db256:	006a      	lsls	r2, r5, #1
438db258:	2bda      	cmp	r3, #218	@ 0xda
438db25a:	006a      	lsls	r2, r5, #1
438db25c:	2b88      	cmp	r3, #136	@ 0x88
438db25e:	006a      	lsls	r2, r5, #1
438db260:	2b5a      	cmp	r3, #90	@ 0x5a
438db262:	006a      	lsls	r2, r5, #1
438db264:	2b38      	cmp	r3, #56	@ 0x38
438db266:	006a      	lsls	r2, r5, #1
438db268:	2b1a      	cmp	r3, #26
438db26a:	006a      	lsls	r2, r5, #1
438db26c:	2b0c      	cmp	r3, #12
438db26e:	006a      	lsls	r2, r5, #1
438db270:	2ac2      	cmp	r2, #194	@ 0xc2
438db272:	006a      	lsls	r2, r5, #1
438db274:	2908      	cmp	r1, #8
438db276:	006a      	lsls	r2, r5, #1
438db278:	2a80      	cmp	r2, #128	@ 0x80
438db27a:	006a      	lsls	r2, r5, #1
438db27c:	28ca      	cmp	r0, #202	@ 0xca
438db27e:	006a      	lsls	r2, r5, #1
438db280:	286a      	cmp	r0, #106	@ 0x6a
438db282:	006a      	lsls	r2, r5, #1
438db284:	285c      	cmp	r0, #92	@ 0x5c
438db286:	006a      	lsls	r2, r5, #1
438db288:	282c      	cmp	r0, #44	@ 0x2c
438db28a:	006a      	lsls	r2, r5, #1
438db28c:	0414      	lsls	r4, r2, #16
438db28e:	0000      	movs	r0, r0
438db290:	27e4      	movs	r7, #228	@ 0xe4
438db292:	006a      	lsls	r2, r5, #1
438db294:	27d6      	movs	r7, #214	@ 0xd6
438db296:	006a      	lsls	r2, r5, #1
438db298:	27be      	movs	r7, #190	@ 0xbe
438db29a:	006a      	lsls	r2, r5, #1
438db29c:	27aa      	movs	r7, #170	@ 0xaa
438db29e:	006a      	lsls	r2, r5, #1
438db2a0:	2796      	movs	r7, #150	@ 0x96
438db2a2:	006a      	lsls	r2, r5, #1
438db2a4:	2760      	movs	r7, #96	@ 0x60
438db2a6:	006a      	lsls	r2, r5, #1
438db2a8:	274c      	movs	r7, #76	@ 0x4c
438db2aa:	006a      	lsls	r2, r5, #1
438db2ac:	27fc      	movs	r7, #252	@ 0xfc
438db2ae:	006a      	lsls	r2, r5, #1
438db2b0:	27ec      	movs	r7, #236	@ 0xec
438db2b2:	006a      	lsls	r2, r5, #1
438db2b4:	2792      	movs	r7, #146	@ 0x92
438db2b6:	006a      	lsls	r2, r5, #1
438db2b8:	2774      	movs	r7, #116	@ 0x74
438db2ba:	006a      	lsls	r2, r5, #1
438db2bc:	2742      	movs	r7, #66	@ 0x42
438db2be:	006a      	lsls	r2, r5, #1
438db2c0:	270e      	movs	r7, #14
438db2c2:	006a      	lsls	r2, r5, #1
438db2c4:	26f4      	movs	r6, #244	@ 0xf4
438db2c6:	006a      	lsls	r2, r5, #1
438db2c8:	26c0      	movs	r6, #192	@ 0xc0
438db2ca:	006a      	lsls	r2, r5, #1
438db2cc:	2686      	movs	r6, #134	@ 0x86
438db2ce:	006a      	lsls	r2, r5, #1
438db2d0:	2668      	movs	r6, #104	@ 0x68
438db2d2:	006a      	lsls	r2, r5, #1
438db2d4:	2658      	movs	r6, #88	@ 0x58
438db2d6:	006a      	lsls	r2, r5, #1
438db2d8:	2636      	movs	r6, #54	@ 0x36
438db2da:	006a      	lsls	r2, r5, #1
438db2dc:	f8b4 115e 	ldrh.w	r1, [r4, #350]	@ 0x15e
438db2e0:	f8df 25b8 	ldr.w	r2, [pc, #1464]	@ 0x438db89c
438db2e4:	2301      	movs	r3, #1
438db2e6:	4630      	mov	r0, r6
438db2e8:	447a      	add	r2, pc
438db2ea:	322a      	adds	r2, #42	@ 0x2a
438db2ec:	f246 fa2a 	bl	0x43b21744
438db2f0:	2f10      	cmp	r7, #16
438db2f2:	d001      	beq.n	0x438db2f8
438db2f4:	2f0e      	cmp	r7, #14
438db2f6:	d109      	bne.n	0x438db30c
438db2f8:	f8df 25a4 	ldr.w	r2, [pc, #1444]	@ 0x438db8a0
438db2fc:	4630      	mov	r0, r6
438db2fe:	f8b4 1138 	ldrh.w	r1, [r4, #312]	@ 0x138
438db302:	2300      	movs	r3, #0
438db304:	447a      	add	r2, pc
438db306:	322a      	adds	r2, #42	@ 0x2a
438db308:	f246 fa1c 	bl	0x43b21744
438db30c:	f8df 7594 	ldr.w	r7, [pc, #1428]	@ 0x438db8a4
438db310:	2300      	movs	r3, #0
438db312:	4630      	mov	r0, r6
438db314:	f8b4 1138 	ldrh.w	r1, [r4, #312]	@ 0x138
438db318:	447f      	add	r7, pc
438db31a:	372a      	adds	r7, #42	@ 0x2a
438db31c:	463a      	mov	r2, r7
438db31e:	f246 fa11 	bl	0x43b21744
438db322:	7c63      	ldrb	r3, [r4, #17]
438db324:	b12b      	cbz	r3, 0x438db332
438db326:	4630      	mov	r0, r6
438db328:	8961      	ldrh	r1, [r4, #10]
438db32a:	463a      	mov	r2, r7
438db32c:	2300      	movs	r3, #0
438db32e:	f246 fa09 	bl	0x43b21744
438db332:	f8df 9574 	ldr.w	r9, [pc, #1396]	@ 0x438db8a8
438db336:	f8df 8574 	ldr.w	r8, [pc, #1396]	@ 0x438db8ac
438db33a:	44f9      	add	r9, pc
438db33c:	f8df 7570 	ldr.w	r7, [pc, #1392]	@ 0x438db8b0
438db340:	44f8      	add	r8, pc
438db342:	4648      	mov	r0, r9
438db344:	f8df 656c 	ldr.w	r6, [pc, #1388]	@ 0x438db8b4
438db348:	447f      	add	r7, pc
438db34a:	f246 f907 	bl	0x43b2155c
438db34e:	4640      	mov	r0, r8
438db350:	447e      	add	r6, pc
438db352:	f246 f903 	bl	0x43b2155c
438db356:	4638      	mov	r0, r7
438db358:	f246 f900 	bl	0x43b2155c
438db35c:	4630      	mov	r0, r6
438db35e:	f246 f8fd 	bl	0x43b2155c
438db362:	f899 0000 	ldrb.w	r0, [r9]
438db366:	f8b9 c0a2 	ldrh.w	ip, [r9, #162]	@ 0xa2
438db36a:	f898 1000 	ldrb.w	r1, [r8]
438db36e:	eb09 0340 	add.w	r3, r9, r0, lsl #1
438db372:	f8b7 20a2 	ldrh.w	r2, [r7, #162]	@ 0xa2
438db376:	f8a4 c05c 	strh.w	ip, [r4, #92]	@ 0x5c
438db37a:	f8b3 e0a0 	ldrh.w	lr, [r3, #160]	@ 0xa0
438db37e:	f8b8 30a2 	ldrh.w	r3, [r8, #162]	@ 0xa2
438db382:	f8a4 e05e 	strh.w	lr, [r4, #94]	@ 0x5e
438db386:	f8a4 3064 	strh.w	r3, [r4, #100]	@ 0x64
438db38a:	eb08 0341 	add.w	r3, r8, r1, lsl #1
438db38e:	f8b3 30a0 	ldrh.w	r3, [r3, #160]	@ 0xa0
438db392:	f8a4 2068 	strh.w	r2, [r4, #104]	@ 0x68
438db396:	783a      	ldrb	r2, [r7, #0]
438db398:	f8a4 3066 	strh.w	r3, [r4, #102]	@ 0x66
438db39c:	eb07 0342 	add.w	r3, r7, r2, lsl #1
438db3a0:	f8b3 30a0 	ldrh.w	r3, [r3, #160]	@ 0xa0
438db3a4:	f8a4 306a 	strh.w	r3, [r4, #106]	@ 0x6a
438db3a8:	f8b6 30a2 	ldrh.w	r3, [r6, #162]	@ 0xa2
438db3ac:	f8a4 306c 	strh.w	r3, [r4, #108]	@ 0x6c
438db3b0:	7833      	ldrb	r3, [r6, #0]
438db3b2:	eb06 0a43 	add.w	sl, r6, r3, lsl #1
438db3b6:	f8ba a0a0 	ldrh.w	sl, [sl, #160]	@ 0xa0
438db3ba:	f8a4 e062 	strh.w	lr, [r4, #98]	@ 0x62
438db3be:	f8b9 e002 	ldrh.w	lr, [r9, #2]
438db3c2:	f8a4 a06e 	strh.w	sl, [r4, #110]	@ 0x6e
438db3c6:	f8a4 c060 	strh.w	ip, [r4, #96]	@ 0x60
438db3ca:	f8a4 e01c 	strh.w	lr, [r4, #28]
438db3ce:	f839 e010 	ldrh.w	lr, [r9, r0, lsl #1]
438db3d2:	f8a4 e01e 	strh.w	lr, [r4, #30]
438db3d6:	f8b9 e02a 	ldrh.w	lr, [r9, #42]	@ 0x2a
438db3da:	f8a4 e020 	strh.w	lr, [r4, #32]
438db3de:	eb09 0e40 	add.w	lr, r9, r0, lsl #1
438db3e2:	f8be e028 	ldrh.w	lr, [lr, #40]	@ 0x28
438db3e6:	f8a4 e022 	strh.w	lr, [r4, #34]	@ 0x22
438db3ea:	f8b9 e052 	ldrh.w	lr, [r9, #82]	@ 0x52
438db3ee:	f8a4 e024 	strh.w	lr, [r4, #36]	@ 0x24
438db3f2:	eb09 0e40 	add.w	lr, r9, r0, lsl #1
438db3f6:	eb09 0040 	add.w	r0, r9, r0, lsl #1
438db3fa:	f8be e050 	ldrh.w	lr, [lr, #80]	@ 0x50
438db3fe:	f8a4 e026 	strh.w	lr, [r4, #38]	@ 0x26
438db402:	f8b9 e07a 	ldrh.w	lr, [r9, #122]	@ 0x7a
438db406:	f8a4 e028 	strh.w	lr, [r4, #40]	@ 0x28
438db40a:	f8b0 0078 	ldrh.w	r0, [r0, #120]	@ 0x78
438db40e:	8560      	strh	r0, [r4, #42]	@ 0x2a
438db410:	f8b8 0002 	ldrh.w	r0, [r8, #2]
438db414:	85a0      	strh	r0, [r4, #44]	@ 0x2c
438db416:	f8b8 002a 	ldrh.w	r0, [r8, #42]	@ 0x2a
438db41a:	f838 e011 	ldrh.w	lr, [r8, r1, lsl #1]
438db41e:	8620      	strh	r0, [r4, #48]	@ 0x30
438db420:	eb08 0041 	add.w	r0, r8, r1, lsl #1
438db424:	f8a4 e02e 	strh.w	lr, [r4, #46]	@ 0x2e
438db428:	8d00      	ldrh	r0, [r0, #40]	@ 0x28
438db42a:	f8b8 e052 	ldrh.w	lr, [r8, #82]	@ 0x52
438db42e:	8660      	strh	r0, [r4, #50]	@ 0x32
438db430:	eb08 0041 	add.w	r0, r8, r1, lsl #1
438db434:	f8a4 e034 	strh.w	lr, [r4, #52]	@ 0x34
438db438:	eb08 0141 	add.w	r1, r8, r1, lsl #1
438db43c:	f8b0 0050 	ldrh.w	r0, [r0, #80]	@ 0x50
438db440:	86e0      	strh	r0, [r4, #54]	@ 0x36
438db442:	f8b8 007a 	ldrh.w	r0, [r8, #122]	@ 0x7a
438db446:	8720      	strh	r0, [r4, #56]	@ 0x38
438db448:	f8b1 1078 	ldrh.w	r1, [r1, #120]	@ 0x78
438db44c:	8d78      	ldrh	r0, [r7, #42]	@ 0x2a
438db44e:	8761      	strh	r1, [r4, #58]	@ 0x3a
438db450:	8879      	ldrh	r1, [r7, #2]
438db452:	87a1      	strh	r1, [r4, #60]	@ 0x3c
438db454:	eb07 0142 	add.w	r1, r7, r2, lsl #1
438db458:	f837 e012 	ldrh.w	lr, [r7, r2, lsl #1]
438db45c:	f8a4 0040 	strh.w	r0, [r4, #64]	@ 0x40
438db460:	f8a4 e03e 	strh.w	lr, [r4, #62]	@ 0x3e
438db464:	8d09      	ldrh	r1, [r1, #40]	@ 0x28
438db466:	f8b7 e07a 	ldrh.w	lr, [r7, #122]	@ 0x7a
438db46a:	f8a4 1042 	strh.w	r1, [r4, #66]	@ 0x42
438db46e:	f8b7 1052 	ldrh.w	r1, [r7, #82]	@ 0x52
438db472:	f8a4 1044 	strh.w	r1, [r4, #68]	@ 0x44
438db476:	eb07 0142 	add.w	r1, r7, r2, lsl #1
438db47a:	eb07 0742 	add.w	r7, r7, r2, lsl #1
438db47e:	f8b1 1050 	ldrh.w	r1, [r1, #80]	@ 0x50
438db482:	f8a4 1046 	strh.w	r1, [r4, #70]	@ 0x46
438db486:	f8a4 e048 	strh.w	lr, [r4, #72]	@ 0x48
438db48a:	f8b7 7078 	ldrh.w	r7, [r7, #120]	@ 0x78
438db48e:	8870      	ldrh	r0, [r6, #2]
438db490:	8d72      	ldrh	r2, [r6, #42]	@ 0x2a
438db492:	f8a4 704a 	strh.w	r7, [r4, #74]	@ 0x4a
438db496:	f8a4 004c 	strh.w	r0, [r4, #76]	@ 0x4c
438db49a:	f836 1013 	ldrh.w	r1, [r6, r3, lsl #1]
438db49e:	f8a4 2050 	strh.w	r2, [r4, #80]	@ 0x50
438db4a2:	eb06 0243 	add.w	r2, r6, r3, lsl #1
438db4a6:	f8b6 7052 	ldrh.w	r7, [r6, #82]	@ 0x52
438db4aa:	f8a4 104e 	strh.w	r1, [r4, #78]	@ 0x4e
438db4ae:	8d12      	ldrh	r2, [r2, #40]	@ 0x28
438db4b0:	f8b6 e07a 	ldrh.w	lr, [r6, #122]	@ 0x7a
438db4b4:	f8a4 7054 	strh.w	r7, [r4, #84]	@ 0x54
438db4b8:	f8a4 2052 	strh.w	r2, [r4, #82]	@ 0x52
438db4bc:	eb06 0243 	add.w	r2, r6, r3, lsl #1
438db4c0:	eb06 0643 	add.w	r6, r6, r3, lsl #1
438db4c4:	f8b2 2050 	ldrh.w	r2, [r2, #80]	@ 0x50
438db4c8:	f8a4 e058 	strh.w	lr, [r4, #88]	@ 0x58
438db4cc:	f8a4 2056 	strh.w	r2, [r4, #86]	@ 0x56
438db4d0:	f8b6 6078 	ldrh.w	r6, [r6, #120]	@ 0x78
438db4d4:	f8a4 605a 	strh.w	r6, [r4, #90]	@ 0x5a
438db4d8:	f895 361f 	ldrb.w	r3, [r5, #1567]	@ 0x61f
438db4dc:	2b01      	cmp	r3, #1
438db4de:	d105      	bne.n	0x438db4ec
438db4e0:	f8b5 050e 	ldrh.w	r0, [r5, #1294]	@ 0x50e
438db4e4:	f614 f99c 	bl	0x436ef820
438db4e8:	f8a4 004c 	strh.w	r0, [r4, #76]	@ 0x4c
438db4ec:	f8b4 22ac 	ldrh.w	r2, [r4, #684]	@ 0x2ac
438db4f0:	7a2b      	ldrb	r3, [r5, #8]
438db4f2:	b91a      	cbnz	r2, 0x438db4fc
438db4f4:	f8b4 004c 	ldrh.w	r0, [r4, #76]	@ 0x4c
438db4f8:	f8a4 02ac 	strh.w	r0, [r4, #684]	@ 0x2ac
438db4fc:	f8b4 22ae 	ldrh.w	r2, [r4, #686]	@ 0x2ae
438db500:	b91a      	cbnz	r2, 0x438db50a
438db502:	f8b4 104e 	ldrh.w	r1, [r4, #78]	@ 0x4e
438db506:	f8a4 12ae 	strh.w	r1, [r4, #686]	@ 0x2ae
438db50a:	2b03      	cmp	r3, #3
438db50c:	d108      	bne.n	0x438db520
438db50e:	f8b4 204c 	ldrh.w	r2, [r4, #76]	@ 0x4c
438db512:	f8b4 304e 	ldrh.w	r3, [r4, #78]	@ 0x4e
438db516:	f8a4 22ac 	strh.w	r2, [r4, #684]	@ 0x2ac
438db51a:	f8a4 32ae 	strh.w	r3, [r4, #686]	@ 0x2ae
438db51e:	e007      	b.n	0x438db530
438db520:	f8b4 62ac 	ldrh.w	r6, [r4, #684]	@ 0x2ac
438db524:	f8b4 72ae 	ldrh.w	r7, [r4, #686]	@ 0x2ae
438db528:	f8a4 604c 	strh.w	r6, [r4, #76]	@ 0x4c
438db52c:	f8a4 704e 	strh.w	r7, [r4, #78]	@ 0x4e
438db530:	f8dd e014 	ldr.w	lr, [sp, #20]
438db534:	4be0      	ldr	r3, [pc, #896]	@ (0x438db8b8)
438db536:	4ae1      	ldr	r2, [pc, #900]	@ (0x438db8bc)
438db538:	f85e 3003 	ldr.w	r3, [lr, r3]
438db53c:	f85e 6002 	ldr.w	r6, [lr, r2]
438db540:	781b      	ldrb	r3, [r3, #0]
438db542:	2b02      	cmp	r3, #2
438db544:	d01b      	beq.n	0x438db57e
438db546:	2b03      	cmp	r3, #3
438db548:	d033      	beq.n	0x438db5b2
438db54a:	2b01      	cmp	r3, #1
438db54c:	d151      	bne.n	0x438db5f2
438db54e:	8ba0      	ldrh	r0, [r4, #28]
438db550:	8be1      	ldrh	r1, [r4, #30]
438db552:	8c22      	ldrh	r2, [r4, #32]
438db554:	8c63      	ldrh	r3, [r4, #34]	@ 0x22
438db556:	8ca7      	ldrh	r7, [r4, #36]	@ 0x24
438db558:	f8b4 e026 	ldrh.w	lr, [r4, #38]	@ 0x26
438db55c:	f8a6 0380 	strh.w	r0, [r6, #896]	@ 0x380
438db560:	8d20      	ldrh	r0, [r4, #40]	@ 0x28
438db562:	f8a6 1382 	strh.w	r1, [r6, #898]	@ 0x382
438db566:	f8a6 2384 	strh.w	r2, [r6, #900]	@ 0x384
438db56a:	f8a6 3386 	strh.w	r3, [r6, #902]	@ 0x386
438db56e:	f8a6 7388 	strh.w	r7, [r6, #904]	@ 0x388
438db572:	f8a6 e38a 	strh.w	lr, [r6, #906]	@ 0x38a
438db576:	f8a6 038c 	strh.w	r0, [r6, #908]	@ 0x38c
438db57a:	8d61      	ldrh	r1, [r4, #42]	@ 0x2a
438db57c:	e057      	b.n	0x438db62e
438db57e:	8da2      	ldrh	r2, [r4, #44]	@ 0x2c
438db580:	8de3      	ldrh	r3, [r4, #46]	@ 0x2e
438db582:	8e27      	ldrh	r7, [r4, #48]	@ 0x30
438db584:	f8b4 e032 	ldrh.w	lr, [r4, #50]	@ 0x32
438db588:	8ea0      	ldrh	r0, [r4, #52]	@ 0x34
438db58a:	8ee1      	ldrh	r1, [r4, #54]	@ 0x36
438db58c:	f8a6 2380 	strh.w	r2, [r6, #896]	@ 0x380
438db590:	f8a6 3382 	strh.w	r3, [r6, #898]	@ 0x382
438db594:	8f22      	ldrh	r2, [r4, #56]	@ 0x38
438db596:	8f63      	ldrh	r3, [r4, #58]	@ 0x3a
438db598:	f8a6 7384 	strh.w	r7, [r6, #900]	@ 0x384
438db59c:	f8a6 e386 	strh.w	lr, [r6, #902]	@ 0x386
438db5a0:	f8a6 0388 	strh.w	r0, [r6, #904]	@ 0x388
438db5a4:	f8a6 138a 	strh.w	r1, [r6, #906]	@ 0x38a
438db5a8:	f8a6 238c 	strh.w	r2, [r6, #908]	@ 0x38c
438db5ac:	f8a6 338e 	strh.w	r3, [r6, #910]	@ 0x38e
438db5b0:	e03f      	b.n	0x438db632
438db5b2:	8fa7      	ldrh	r7, [r4, #60]	@ 0x3c
438db5b4:	f8b4 e03e 	ldrh.w	lr, [r4, #62]	@ 0x3e
438db5b8:	f8b4 0040 	ldrh.w	r0, [r4, #64]	@ 0x40
438db5bc:	f8b4 1042 	ldrh.w	r1, [r4, #66]	@ 0x42
438db5c0:	f8b4 2044 	ldrh.w	r2, [r4, #68]	@ 0x44
438db5c4:	f8b4 3046 	ldrh.w	r3, [r4, #70]	@ 0x46
438db5c8:	f8a6 7380 	strh.w	r7, [r6, #896]	@ 0x380
438db5cc:	f8a6 e382 	strh.w	lr, [r6, #898]	@ 0x382
438db5d0:	f8b4 7048 	ldrh.w	r7, [r4, #72]	@ 0x48
438db5d4:	f8b4 e04a 	ldrh.w	lr, [r4, #74]	@ 0x4a
438db5d8:	f8a6 0384 	strh.w	r0, [r6, #900]	@ 0x384
438db5dc:	f8a6 1386 	strh.w	r1, [r6, #902]	@ 0x386
438db5e0:	f8a6 2388 	strh.w	r2, [r6, #904]	@ 0x388
438db5e4:	f8a6 338a 	strh.w	r3, [r6, #906]	@ 0x38a
438db5e8:	f8a6 738c 	strh.w	r7, [r6, #908]	@ 0x38c
438db5ec:	f8a6 e38e 	strh.w	lr, [r6, #910]	@ 0x38e
438db5f0:	e01f      	b.n	0x438db632
438db5f2:	f8b4 004c 	ldrh.w	r0, [r4, #76]	@ 0x4c
438db5f6:	f8b4 104e 	ldrh.w	r1, [r4, #78]	@ 0x4e
438db5fa:	f8b4 2050 	ldrh.w	r2, [r4, #80]	@ 0x50
438db5fe:	f8b4 3052 	ldrh.w	r3, [r4, #82]	@ 0x52
438db602:	f8b4 7054 	ldrh.w	r7, [r4, #84]	@ 0x54
438db606:	f8b4 e056 	ldrh.w	lr, [r4, #86]	@ 0x56
438db60a:	f8a6 0380 	strh.w	r0, [r6, #896]	@ 0x380
438db60e:	f8a6 1382 	strh.w	r1, [r6, #898]	@ 0x382
438db612:	f8b4 0058 	ldrh.w	r0, [r4, #88]	@ 0x58
438db616:	f8b4 105a 	ldrh.w	r1, [r4, #90]	@ 0x5a
438db61a:	f8a6 2384 	strh.w	r2, [r6, #900]	@ 0x384
438db61e:	f8a6 3386 	strh.w	r3, [r6, #902]	@ 0x386
438db622:	f8a6 7388 	strh.w	r7, [r6, #904]	@ 0x388
438db626:	f8a6 e38a 	strh.w	lr, [r6, #906]	@ 0x38a
438db62a:	f8a6 038c 	strh.w	r0, [r6, #908]	@ 0x38c
438db62e:	f8a6 138e 	strh.w	r1, [r6, #910]	@ 0x38e
438db632:	f8d5 02bc 	ldr.w	r0, [r5, #700]	@ 0x2bc
438db636:	f246 f821 	bl	0x43b2167c
438db63a:	2800      	cmp	r0, #0
438db63c:	d13a      	bne.n	0x438db6b4
438db63e:	f8d5 02b4 	ldr.w	r0, [r5, #692]	@ 0x2b4
438db642:	f8d5 1328 	ldr.w	r1, [r5, #808]	@ 0x328
438db646:	f22c f89b 	bl	0x43b07780
438db64a:	b120      	cbz	r0, 0x438db656
438db64c:	88a0      	ldrh	r0, [r4, #4]
438db64e:	f754 fbdb 	bl	0x4382fe08
438db652:	2801      	cmp	r0, #1
438db654:	d02e      	beq.n	0x438db6b4
438db656:	f8d5 3414 	ldr.w	r3, [r5, #1044]	@ 0x414
438db65a:	2b01      	cmp	r3, #1
438db65c:	d02a      	beq.n	0x438db6b4
438db65e:	9a07      	ldr	r2, [sp, #28]
438db660:	7893      	ldrb	r3, [r2, #2]
438db662:	b99b      	cbnz	r3, 0x438db68c
438db664:	f8b4 005c 	ldrh.w	r0, [r4, #92]	@ 0x5c
438db668:	f8b4 706c 	ldrh.w	r7, [r4, #108]	@ 0x6c
438db66c:	f8a4 0072 	strh.w	r0, [r4, #114]	@ 0x72
438db670:	4639      	mov	r1, r7
438db672:	f213 fab7 	bl	0x43aeebe4
438db676:	4639      	mov	r1, r7
438db678:	f8a4 005c 	strh.w	r0, [r4, #92]	@ 0x5c
438db67c:	f8b4 0068 	ldrh.w	r0, [r4, #104]	@ 0x68
438db680:	f8a4 0076 	strh.w	r0, [r4, #118]	@ 0x76
438db684:	f213 faae 	bl	0x43aeebe4
438db688:	f8a4 0068 	strh.w	r0, [r4, #104]	@ 0x68
438db68c:	f8b4 005e 	ldrh.w	r0, [r4, #94]	@ 0x5e
438db690:	f8b4 706e 	ldrh.w	r7, [r4, #110]	@ 0x6e
438db694:	f8a4 0074 	strh.w	r0, [r4, #116]	@ 0x74
438db698:	4639      	mov	r1, r7
438db69a:	f210 fa4c 	bl	0x43aebb36
438db69e:	4639      	mov	r1, r7
438db6a0:	f8a4 005e 	strh.w	r0, [r4, #94]	@ 0x5e
438db6a4:	f8b4 006a 	ldrh.w	r0, [r4, #106]	@ 0x6a
438db6a8:	f8a4 0078 	strh.w	r0, [r4, #120]	@ 0x78
438db6ac:	f210 fa43 	bl	0x43aebb36
438db6b0:	f8a4 006a 	strh.w	r0, [r4, #106]	@ 0x6a
438db6b4:	f8b4 005e 	ldrh.w	r0, [r4, #94]	@ 0x5e
438db6b8:	f8b4 105c 	ldrh.w	r1, [r4, #92]	@ 0x5c
438db6bc:	f213 fa92 	bl	0x43aeebe4
438db6c0:	f8b4 1068 	ldrh.w	r1, [r4, #104]	@ 0x68
438db6c4:	f8a4 005e 	strh.w	r0, [r4, #94]	@ 0x5e
438db6c8:	f8b4 006a 	ldrh.w	r0, [r4, #106]	@ 0x6a
438db6cc:	f213 fa8a 	bl	0x43aeebe4
438db6d0:	f8a4 006a 	strh.w	r0, [r4, #106]	@ 0x6a
438db6d4:	f895 319e 	ldrb.w	r3, [r5, #414]	@ 0x19e
438db6d8:	f895 022a 	ldrb.w	r0, [r5, #554]	@ 0x22a
438db6dc:	2b03      	cmp	r3, #3
438db6de:	d149      	bne.n	0x438db774
438db6e0:	f241 53a5 	movw	r3, #5541	@ 0x15a5
438db6e4:	f241 52e8 	movw	r2, #5608	@ 0x15e8
438db6e8:	2801      	cmp	r0, #1
438db6ea:	bf14      	ite	ne
438db6ec:	4610      	movne	r0, r2
438db6ee:	4618      	moveq	r0, r3
438db6f0:	4b73      	ldr	r3, [pc, #460]	@ (0x438db8c0)
438db6f2:	2200      	movs	r2, #0
438db6f4:	447b      	add	r3, pc
438db6f6:	f813 1b52 	ldrb.w	r1, [r3], #82
438db6fa:	e007      	b.n	0x438db70c
438db6fc:	f833 5b02 	ldrh.w	r5, [r3], #2
438db700:	4285      	cmp	r5, r0
438db702:	d301      	bcc.n	0x438db708
438db704:	4613      	mov	r3, r2
438db706:	e004      	b.n	0x438db712
438db708:	3201      	adds	r2, #1
438db70a:	b2d2      	uxtb	r2, r2
438db70c:	428a      	cmp	r2, r1
438db70e:	d3f5      	bcc.n	0x438db6fc
438db710:	2300      	movs	r3, #0
438db712:	486c      	ldr	r0, [pc, #432]	@ (0x438db8c4)
438db714:	9d05      	ldr	r5, [sp, #20]
438db716:	5828      	ldr	r0, [r5, r0]
438db718:	7800      	ldrb	r0, [r0, #0]
438db71a:	b118      	cbz	r0, 0x438db724
438db71c:	4b6a      	ldr	r3, [pc, #424]	@ (0x438db8c8)
438db71e:	58eb      	ldr	r3, [r5, r3]
438db720:	781b      	ldrb	r3, [r3, #0]
438db722:	461a      	mov	r2, r3
438db724:	428a      	cmp	r2, r1
438db726:	d209      	bcs.n	0x438db73c
438db728:	4a68      	ldr	r2, [pc, #416]	@ (0x438db8cc)
438db72a:	447a      	add	r2, pc
438db72c:	eb02 0243 	add.w	r2, r2, r3, lsl #1
438db730:	f8b2 20a2 	ldrh.w	r2, [r2, #162]	@ 0xa2
438db734:	3201      	adds	r2, #1
438db736:	f8a4 2294 	strh.w	r2, [r4, #660]	@ 0x294
438db73a:	e002      	b.n	0x438db742
438db73c:	2700      	movs	r7, #0
438db73e:	f8a4 7294 	strh.w	r7, [r4, #660]	@ 0x294
438db742:	4a63      	ldr	r2, [pc, #396]	@ (0x438db8d0)
438db744:	447a      	add	r2, pc
438db746:	eb02 0143 	add.w	r1, r2, r3, lsl #1
438db74a:	8849      	ldrh	r1, [r1, #2]
438db74c:	f8a6 15fe 	strh.w	r1, [r6, #1534]	@ 0x5fe
438db750:	eb02 0143 	add.w	r1, r2, r3, lsl #1
438db754:	8d49      	ldrh	r1, [r1, #42]	@ 0x2a
438db756:	f8a6 1600 	strh.w	r1, [r6, #1536]	@ 0x600
438db75a:	eb02 0143 	add.w	r1, r2, r3, lsl #1
438db75e:	eb02 0343 	add.w	r3, r2, r3, lsl #1
438db762:	f8b1 1052 	ldrh.w	r1, [r1, #82]	@ 0x52
438db766:	f8b3 307a 	ldrh.w	r3, [r3, #122]	@ 0x7a
438db76a:	f8a6 1602 	strh.w	r1, [r6, #1538]	@ 0x602
438db76e:	f8a6 3604 	strh.w	r3, [r6, #1540]	@ 0x604
438db772:	e002      	b.n	0x438db77a
438db774:	2000      	movs	r0, #0
438db776:	f8a4 0294 	strh.w	r0, [r4, #660]	@ 0x294
438db77a:	4b56      	ldr	r3, [pc, #344]	@ (0x438db8d4)
438db77c:	9905      	ldr	r1, [sp, #20]
438db77e:	58cb      	ldr	r3, [r1, r3]
438db780:	781a      	ldrb	r2, [r3, #0]
438db782:	2a00      	cmp	r2, #0
438db784:	f000 8086 	beq.w	0x438db894
438db788:	09d3      	lsrs	r3, r2, #7
438db78a:	f000 8083 	beq.w	0x438db894
438db78e:	1153      	asrs	r3, r2, #5
438db790:	f003 0303 	and.w	r3, r3, #3
438db794:	2b02      	cmp	r3, #2
438db796:	d006      	beq.n	0x438db7a6
438db798:	2b03      	cmp	r3, #3
438db79a:	d007      	beq.n	0x438db7ac
438db79c:	2b01      	cmp	r3, #1
438db79e:	d008      	beq.n	0x438db7b2
438db7a0:	4b4d      	ldr	r3, [pc, #308]	@ (0x438db8d8)
438db7a2:	447b      	add	r3, pc
438db7a4:	e007      	b.n	0x438db7b6
438db7a6:	4b4d      	ldr	r3, [pc, #308]	@ (0x438db8dc)
438db7a8:	447b      	add	r3, pc
438db7aa:	e004      	b.n	0x438db7b6
438db7ac:	4b4c      	ldr	r3, [pc, #304]	@ (0x438db8e0)
438db7ae:	447b      	add	r3, pc
438db7b0:	e001      	b.n	0x438db7b6
438db7b2:	4b4c      	ldr	r3, [pc, #304]	@ (0x438db8e4)
438db7b4:	447b      	add	r3, pc
438db7b6:	494c      	ldr	r1, [pc, #304]	@ (0x438db8e8)
438db7b8:	10d0      	asrs	r0, r2, #3
438db7ba:	f000 0003 	and.w	r0, r0, #3
438db7be:	9c05      	ldr	r4, [sp, #20]
438db7c0:	4479      	add	r1, pc
438db7c2:	9e05      	ldr	r6, [sp, #20]
438db7c4:	2500      	movs	r5, #0
438db7c6:	2700      	movs	r7, #0
438db7c8:	f851 1020 	ldr.w	r1, [r1, r0, lsl #2]
438db7cc:	f002 0207 	and.w	r2, r2, #7
438db7d0:	4846      	ldr	r0, [pc, #280]	@ (0x438db8ec)
438db7d2:	0092      	lsls	r2, r2, #2
438db7d4:	5820      	ldr	r0, [r4, r0]
438db7d6:	4c46      	ldr	r4, [pc, #280]	@ (0x438db8f0)
438db7d8:	8005      	strh	r5, [r0, #0]
438db7da:	5934      	ldr	r4, [r6, r4]
438db7dc:	8025      	strh	r5, [r4, #0]
438db7de:	4d45      	ldr	r5, [pc, #276]	@ (0x438db8f4)
438db7e0:	5975      	ldr	r5, [r6, r5]
438db7e2:	4e45      	ldr	r6, [pc, #276]	@ (0x438db8f8)
438db7e4:	802f      	strh	r7, [r5, #0]
438db7e6:	9f05      	ldr	r7, [sp, #20]
438db7e8:	59be      	ldr	r6, [r7, r6]
438db7ea:	2700      	movs	r7, #0
438db7ec:	2a13      	cmp	r2, #19
438db7ee:	8037      	strh	r7, [r6, #0]
438db7f0:	dc50      	bgt.n	0x438db894
438db7f2:	f04f 0714 	mov.w	r7, #20
438db7f6:	fb07 2101 	mla	r1, r7, r1, r2
438db7fa:	eb03 0741 	add.w	r7, r3, r1, lsl #1
438db7fe:	887f      	ldrh	r7, [r7, #2]
438db800:	8037      	strh	r7, [r6, #0]
438db802:	d047      	beq.n	0x438db894
438db804:	eb03 0641 	add.w	r6, r3, r1, lsl #1
438db808:	2a12      	cmp	r2, #18
438db80a:	88b6      	ldrh	r6, [r6, #4]
438db80c:	802e      	strh	r6, [r5, #0]
438db80e:	d041      	beq.n	0x438db894
438db810:	eb03 0541 	add.w	r5, r3, r1, lsl #1
438db814:	2a11      	cmp	r2, #17
438db816:	88ed      	ldrh	r5, [r5, #6]
438db818:	8025      	strh	r5, [r4, #0]
438db81a:	d03b      	beq.n	0x438db894
438db81c:	eb03 0341 	add.w	r3, r3, r1, lsl #1
438db820:	891b      	ldrh	r3, [r3, #8]
438db822:	8003      	strh	r3, [r0, #0]
438db824:	e036      	b.n	0x438db894
438db826:	f1b9 0f21 	cmp.w	r9, #33	@ 0x21
438db82a:	f43e abfe 	beq.w	0x438da02a
438db82e:	f7fe bc0b 	b.w	0x438da048
438db832:	4a32      	ldr	r2, [pc, #200]	@ (0x438db8fc)
438db834:	4638      	mov	r0, r7
438db836:	f241 41e8 	movw	r1, #5352	@ 0x14e8
438db83a:	464b      	mov	r3, r9
438db83c:	447a      	add	r2, pc
438db83e:	3252      	adds	r2, #82	@ 0x52
438db840:	f245 ff80 	bl	0x43b21744
438db844:	f7fe bd13 	b.w	0x438da26e
438db848:	4a2d      	ldr	r2, [pc, #180]	@ (0x438db900)
438db84a:	4638      	mov	r0, r7
438db84c:	8821      	ldrh	r1, [r4, #0]
438db84e:	2301      	movs	r3, #1
438db850:	447a      	add	r2, pc
438db852:	3202      	adds	r2, #2
438db854:	f7fe be0c 	b.w	0x438da470
438db858:	4a2a      	ldr	r2, [pc, #168]	@ (0x438db904)
438db85a:	4638      	mov	r0, r7
438db85c:	8861      	ldrh	r1, [r4, #2]
438db85e:	2301      	movs	r3, #1
438db860:	447a      	add	r2, pc
438db862:	322a      	adds	r2, #42	@ 0x2a
438db864:	f7fe be6f 	b.w	0x438da546
438db868:	4a27      	ldr	r2, [pc, #156]	@ (0x438db908)
438db86a:	4630      	mov	r0, r6
438db86c:	f8b4 1136 	ldrh.w	r1, [r4, #310]	@ 0x136
438db870:	2300      	movs	r3, #0
438db872:	447a      	add	r2, pc
438db874:	3202      	adds	r2, #2
438db876:	f7ff b9b6 	b.w	0x438dabe6
438db87a:	f8df 9090 	ldr.w	r9, [pc, #144]	@ 0x438db90c
438db87e:	882a      	ldrh	r2, [r5, #0]
438db880:	44f9      	add	r9, pc
438db882:	f889 3000 	strb.w	r3, [r9]
438db886:	f240 3305 	movw	r3, #773	@ 0x305
438db88a:	429a      	cmp	r2, r3
438db88c:	f47f a9d3 	bne.w	0x438dac36
438db890:	f7ff b9c5 	b.w	0x438dac1e
438db894:	b011      	add	sp, #68	@ 0x44
438db896:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
438db89a:	bf00      	nop
438db89c:	24fa      	movs	r4, #250	@ 0xfa
438db89e:	006a      	lsls	r2, r5, #1
438db8a0:	24de      	movs	r4, #222	@ 0xde
438db8a2:	006a      	lsls	r2, r5, #1
438db8a4:	24ca      	movs	r4, #202	@ 0xca
438db8a6:	006a      	lsls	r2, r5, #1
438db8a8:	2312      	movs	r3, #18
438db8aa:	006a      	lsls	r2, r5, #1
438db8ac:	24a2      	movs	r4, #162	@ 0xa2
438db8ae:	006a      	lsls	r2, r5, #1
438db8b0:	23d0      	movs	r3, #208	@ 0xd0
438db8b2:	006a      	lsls	r2, r5, #1
438db8b4:	255c      	movs	r5, #92	@ 0x5c
438db8b6:	006a      	lsls	r2, r5, #1
438db8b8:	6630      	str	r0, [r6, #96]	@ 0x60
438db8ba:	0000      	movs	r0, r0
438db8bc:	6b48      	ldr	r0, [r1, #52]	@ 0x34
438db8be:	0000      	movs	r0, r0
438db8c0:	20ee      	movs	r0, #238	@ 0xee
438db8c2:	006a      	lsls	r2, r5, #1
438db8c4:	75f8      	strb	r0, [r7, #23]
438db8c6:	0000      	movs	r0, r0
438db8c8:	6dd0      	ldr	r0, [r2, #92]	@ 0x5c
438db8ca:	0000      	movs	r0, r0
438db8cc:	20b8      	movs	r0, #184	@ 0xb8
438db8ce:	006a      	lsls	r2, r5, #1
438db8d0:	209e      	movs	r0, #158	@ 0x9e
438db8d2:	006a      	lsls	r2, r5, #1
438db8d4:	3010      	adds	r0, #16
438db8d6:	0000      	movs	r0, r0
438db8d8:	1eaa      	subs	r2, r5, #2
438db8da:	006a      	lsls	r2, r5, #1
438db8dc:	1f70      	subs	r0, r6, #5
438db8de:	006a      	lsls	r2, r5, #1
438db8e0:	20fe      	movs	r0, #254	@ 0xfe
438db8e2:	006a      	lsls	r2, r5, #1
438db8e4:	202e      	movs	r0, #46	@ 0x2e
438db8e6:	006a      	lsls	r2, r5, #1
438db8e8:	f0ac 002e 			@ <UNDEFINED> instruction: 0xf0ac002e
438db8ec:	0688      	lsls	r0, r1, #26
438db8ee:	0000      	movs	r0, r0
438db8f0:	2c00      	cmp	r4, #0
438db8f2:	0000      	movs	r0, r0
438db8f4:	31bc      	adds	r1, #188	@ 0xbc
438db8f6:	0000      	movs	r0, r0
438db8f8:	08cc      	lsrs	r4, r1, #3
438db8fa:	0000      	movs	r0, r0
438db8fc:	1e10      	subs	r0, r2, #0
438db8fe:	006a      	lsls	r2, r5, #1
438db900:	1dfc      	adds	r4, r7, #7
438db902:	006a      	lsls	r2, r5, #1
438db904:	1dec      	adds	r4, r5, #7
438db906:	006a      	lsls	r2, r5, #1
438db908:	203a      	movs	r0, #58	@ 0x3a
438db90a:	006a      	lsls	r2, r5, #1
438db90c:	68b9      	ldr	r1, [r7, #8]
438db90e:	006c      	lsls	r4, r5, #1
438db910:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438db914:	b0b1      	sub	sp, #196	@ 0xc4
438db916:	f8df 3b18 	ldr.w	r3, [pc, #2840]	@ 0x438dc430
438db91a:	4604      	mov	r4, r0
438db91c:	f8b0 050e 	ldrh.w	r0, [r0, #1294]	@ 0x50e
438db920:	2600      	movs	r6, #0
438db922:	447b      	add	r3, pc
438db924:	468b      	mov	fp, r1
438db926:	930d      	str	r3, [sp, #52]	@ 0x34
438db928:	920f      	str	r2, [sp, #60]	@ 0x3c
438db92a:	f8ad 60b8 	strh.w	r6, [sp, #184]	@ 0xb8
438db92e:	f8ad 60ba 	strh.w	r6, [sp, #186]	@ 0xba
438db932:	f8ad 60bc 	strh.w	r6, [sp, #188]	@ 0xbc
438db936:	f8ad 60be 	strh.w	r6, [sp, #190]	@ 0xbe
438db93a:	f8ad 60b0 	strh.w	r6, [sp, #176]	@ 0xb0
438db93e:	f8ad 60b2 	strh.w	r6, [sp, #178]	@ 0xb2
438db942:	f8ad 60b4 	strh.w	r6, [sp, #180]	@ 0xb4
438db946:	f8ad 60b6 	strh.w	r6, [sp, #182]	@ 0xb6
438db94a:	f613 ff69 	bl	0x436ef820
438db94e:	f894 9086 	ldrb.w	r9, [r4, #134]	@ 0x86
438db952:	f1b9 0f01 	cmp.w	r9, #1
438db956:	900e      	str	r0, [sp, #56]	@ 0x38
438db958:	d124      	bne.n	0x438db9a4
438db95a:	f8b4 509c 	ldrh.w	r5, [r4, #156]	@ 0x9c
438db95e:	9f0d      	ldr	r7, [sp, #52]	@ 0x34
438db960:	f8df 3ad0 	ldr.w	r3, [pc, #2768]	@ 0x438dc434
438db964:	f8ad 50b8 	strh.w	r5, [sp, #184]	@ 0xb8
438db968:	58fb      	ldr	r3, [r7, r3]
438db96a:	f894 708c 	ldrb.w	r7, [r4, #140]	@ 0x8c
438db96e:	f893 30d4 	ldrb.w	r3, [r3, #212]	@ 0xd4
438db972:	b93b      	cbnz	r3, 0x438db984
438db974:	2f01      	cmp	r7, #1
438db976:	d120      	bne.n	0x438db9ba
438db978:	f8ad 30b8 	strh.w	r3, [sp, #184]	@ 0xb8
438db97c:	4699      	mov	r9, r3
438db97e:	f8ad 50b0 	strh.w	r5, [sp, #176]	@ 0xb0
438db982:	e020      	b.n	0x438db9c6
438db984:	2f01      	cmp	r7, #1
438db986:	d004      	beq.n	0x438db992
438db988:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438db98c:	f245 fe76 	bl	0x43b2167c
438db990:	b1a8      	cbz	r0, 0x438db9be
438db992:	2000      	movs	r0, #0
438db994:	f8ad 50b0 	strh.w	r5, [sp, #176]	@ 0xb0
438db998:	f8ad 00b8 	strh.w	r0, [sp, #184]	@ 0xb8
438db99c:	2701      	movs	r7, #1
438db99e:	f04f 0900 	mov.w	r9, #0
438db9a2:	e010      	b.n	0x438db9c6
438db9a4:	f894 9085 	ldrb.w	r9, [r4, #133]	@ 0x85
438db9a8:	f1b9 0f01 	cmp.w	r9, #1
438db9ac:	d109      	bne.n	0x438db9c2
438db9ae:	f8b4 1092 	ldrh.w	r1, [r4, #146]	@ 0x92
438db9b2:	2700      	movs	r7, #0
438db9b4:	f8ad 10b8 	strh.w	r1, [sp, #184]	@ 0xb8
438db9b8:	e005      	b.n	0x438db9c6
438db9ba:	461f      	mov	r7, r3
438db9bc:	e003      	b.n	0x438db9c6
438db9be:	4607      	mov	r7, r0
438db9c0:	e001      	b.n	0x438db9c6
438db9c2:	2700      	movs	r7, #0
438db9c4:	46b9      	mov	r9, r7
438db9c6:	f894 608a 	ldrb.w	r6, [r4, #138]	@ 0x8a
438db9ca:	2e01      	cmp	r6, #1
438db9cc:	d123      	bne.n	0x438dba16
438db9ce:	f8b4 8094 	ldrh.w	r8, [r4, #148]	@ 0x94
438db9d2:	f8df 3a60 	ldr.w	r3, [pc, #2656]	@ 0x438dc434
438db9d6:	9a0d      	ldr	r2, [sp, #52]	@ 0x34
438db9d8:	f8ad 80ba 	strh.w	r8, [sp, #186]	@ 0xba
438db9dc:	f894 508c 	ldrb.w	r5, [r4, #140]	@ 0x8c
438db9e0:	58d3      	ldr	r3, [r2, r3]
438db9e2:	f893 30d4 	ldrb.w	r3, [r3, #212]	@ 0xd4
438db9e6:	b93b      	cbnz	r3, 0x438db9f8
438db9e8:	2d01      	cmp	r5, #1
438db9ea:	d12b      	bne.n	0x438dba44
438db9ec:	f8ad 30ba 	strh.w	r3, [sp, #186]	@ 0xba
438db9f0:	f8ad 80b2 	strh.w	r8, [sp, #178]	@ 0xb2
438db9f4:	f001 b97c 	b.w	0x438dccf0
438db9f8:	2d01      	cmp	r5, #1
438db9fa:	d004      	beq.n	0x438dba06
438db9fc:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dba00:	f245 fe3c 	bl	0x43b2167c
438dba04:	b300      	cbz	r0, 0x438dba48
438dba06:	2300      	movs	r3, #0
438dba08:	f8ad 80b2 	strh.w	r8, [sp, #178]	@ 0xb2
438dba0c:	f8ad 30ba 	strh.w	r3, [sp, #186]	@ 0xba
438dba10:	2501      	movs	r5, #1
438dba12:	2600      	movs	r6, #0
438dba14:	e01c      	b.n	0x438dba50
438dba16:	f894 308b 	ldrb.w	r3, [r4, #139]	@ 0x8b
438dba1a:	2b01      	cmp	r3, #1
438dba1c:	d106      	bne.n	0x438dba2c
438dba1e:	f8b4 608e 	ldrh.w	r6, [r4, #142]	@ 0x8e
438dba22:	2500      	movs	r5, #0
438dba24:	f8ad 60ba 	strh.w	r6, [sp, #186]	@ 0xba
438dba28:	f001 b962 	b.w	0x438dccf0
438dba2c:	f8d4 3500 	ldr.w	r3, [r4, #1280]	@ 0x500
438dba30:	2b01      	cmp	r3, #1
438dba32:	d10b      	bne.n	0x438dba4c
438dba34:	983b      	ldr	r0, [sp, #236]	@ 0xec
438dba36:	f890 50d4 	ldrb.w	r5, [r0, #212]	@ 0xd4
438dba3a:	b145      	cbz	r5, 0x438dba4e
438dba3c:	2e00      	cmp	r6, #0
438dba3e:	f001 8152 	beq.w	0x438dcce6
438dba42:	e003      	b.n	0x438dba4c
438dba44:	461d      	mov	r5, r3
438dba46:	e003      	b.n	0x438dba50
438dba48:	4605      	mov	r5, r0
438dba4a:	e001      	b.n	0x438dba50
438dba4c:	2500      	movs	r5, #0
438dba4e:	462e      	mov	r6, r5
438dba50:	f8d4 3448 	ldr.w	r3, [r4, #1096]	@ 0x448
438dba54:	2b01      	cmp	r3, #1
438dba56:	d02b      	beq.n	0x438dbab0
438dba58:	f894 a088 	ldrb.w	sl, [r4, #136]	@ 0x88
438dba5c:	f1ba 0f01 	cmp.w	sl, #1
438dba60:	d126      	bne.n	0x438dbab0
438dba62:	f8b4 809e 	ldrh.w	r8, [r4, #158]	@ 0x9e
438dba66:	f8df 39cc 	ldr.w	r3, [pc, #2508]	@ 0x438dc434
438dba6a:	990d      	ldr	r1, [sp, #52]	@ 0x34
438dba6c:	f8ad 80bc 	strh.w	r8, [sp, #188]	@ 0xbc
438dba70:	f894 208c 	ldrb.w	r2, [r4, #140]	@ 0x8c
438dba74:	58cb      	ldr	r3, [r1, r3]
438dba76:	f893 30d4 	ldrb.w	r3, [r3, #212]	@ 0xd4
438dba7a:	b943      	cbnz	r3, 0x438dba8e
438dba7c:	2a01      	cmp	r2, #1
438dba7e:	d11b      	bne.n	0x438dbab8
438dba80:	f8ad 80b4 	strh.w	r8, [sp, #180]	@ 0xb4
438dba84:	469a      	mov	sl, r3
438dba86:	f8ad 30bc 	strh.w	r3, [sp, #188]	@ 0xbc
438dba8a:	4690      	mov	r8, r2
438dba8c:	e017      	b.n	0x438dbabe
438dba8e:	2a01      	cmp	r2, #1
438dba90:	d004      	beq.n	0x438dba9c
438dba92:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dba96:	f245 fdf1 	bl	0x43b2167c
438dba9a:	b178      	cbz	r0, 0x438dbabc
438dba9c:	2200      	movs	r2, #0
438dba9e:	f8ad 80b4 	strh.w	r8, [sp, #180]	@ 0xb4
438dbaa2:	f8ad 20bc 	strh.w	r2, [sp, #188]	@ 0xbc
438dbaa6:	f04f 0801 	mov.w	r8, #1
438dbaaa:	f04f 0a00 	mov.w	sl, #0
438dbaae:	e006      	b.n	0x438dbabe
438dbab0:	f04f 0800 	mov.w	r8, #0
438dbab4:	46c2      	mov	sl, r8
438dbab6:	e002      	b.n	0x438dbabe
438dbab8:	4698      	mov	r8, r3
438dbaba:	e000      	b.n	0x438dbabe
438dbabc:	4680      	mov	r8, r0
438dbabe:	f894 c089 	ldrb.w	ip, [r4, #137]	@ 0x89
438dbac2:	f1bc 0f01 	cmp.w	ip, #1
438dbac6:	d12a      	bne.n	0x438dbb1e
438dbac8:	f8b4 20a0 	ldrh.w	r2, [r4, #160]	@ 0xa0
438dbacc:	f8df 3964 	ldr.w	r3, [pc, #2404]	@ 0x438dc434
438dbad0:	980d      	ldr	r0, [sp, #52]	@ 0x34
438dbad2:	f8ad 20be 	strh.w	r2, [sp, #190]	@ 0xbe
438dbad6:	58c3      	ldr	r3, [r0, r3]
438dbad8:	f893 10d4 	ldrb.w	r1, [r3, #212]	@ 0xd4
438dbadc:	f894 308c 	ldrb.w	r3, [r4, #140]	@ 0x8c
438dbae0:	b939      	cbnz	r1, 0x438dbaf2
438dbae2:	2b01      	cmp	r3, #1
438dbae4:	d11e      	bne.n	0x438dbb24
438dbae6:	f8ad 10be 	strh.w	r1, [sp, #190]	@ 0xbe
438dbaea:	468c      	mov	ip, r1
438dbaec:	f8ad 20b6 	strh.w	r2, [sp, #182]	@ 0xb6
438dbaf0:	e01b      	b.n	0x438dbb2a
438dbaf2:	2b01      	cmp	r3, #1
438dbaf4:	d00a      	beq.n	0x438dbb0c
438dbaf6:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dbafa:	920c      	str	r2, [sp, #48]	@ 0x30
438dbafc:	f8cd c02c 	str.w	ip, [sp, #44]	@ 0x2c
438dbb00:	f245 fdbc 	bl	0x43b2167c
438dbb04:	9a0c      	ldr	r2, [sp, #48]	@ 0x30
438dbb06:	f8dd c02c 	ldr.w	ip, [sp, #44]	@ 0x2c
438dbb0a:	b168      	cbz	r0, 0x438dbb28
438dbb0c:	2100      	movs	r1, #0
438dbb0e:	f8ad 20b6 	strh.w	r2, [sp, #182]	@ 0xb6
438dbb12:	f8ad 10be 	strh.w	r1, [sp, #190]	@ 0xbe
438dbb16:	2301      	movs	r3, #1
438dbb18:	f04f 0c00 	mov.w	ip, #0
438dbb1c:	e005      	b.n	0x438dbb2a
438dbb1e:	2300      	movs	r3, #0
438dbb20:	469c      	mov	ip, r3
438dbb22:	e002      	b.n	0x438dbb2a
438dbb24:	460b      	mov	r3, r1
438dbb26:	e000      	b.n	0x438dbb2a
438dbb28:	4603      	mov	r3, r0
438dbb2a:	f89b 2020 	ldrb.w	r2, [fp, #32]
438dbb2e:	2a01      	cmp	r2, #1
438dbb30:	d109      	bne.n	0x438dbb46
438dbb32:	f8bb 7010 	ldrh.w	r7, [fp, #16]
438dbb36:	2000      	movs	r0, #0
438dbb38:	4691      	mov	r9, r2
438dbb3a:	f8ad 00b0 	strh.w	r0, [sp, #176]	@ 0xb0
438dbb3e:	f8ad 70b8 	strh.w	r7, [sp, #184]	@ 0xb8
438dbb42:	2700      	movs	r7, #0
438dbb44:	e00d      	b.n	0x438dbb62
438dbb46:	f89b 201c 	ldrb.w	r2, [fp, #28]
438dbb4a:	2a01      	cmp	r2, #1
438dbb4c:	d109      	bne.n	0x438dbb62
438dbb4e:	f8bb 7004 	ldrh.w	r7, [fp, #4]
438dbb52:	f04f 0900 	mov.w	r9, #0
438dbb56:	2100      	movs	r1, #0
438dbb58:	f8ad 10b8 	strh.w	r1, [sp, #184]	@ 0xb8
438dbb5c:	f8ad 70b0 	strh.w	r7, [sp, #176]	@ 0xb0
438dbb60:	4617      	mov	r7, r2
438dbb62:	f89b 2022 	ldrb.w	r2, [fp, #34]	@ 0x22
438dbb66:	2a01      	cmp	r2, #1
438dbb68:	d109      	bne.n	0x438dbb7e
438dbb6a:	f8bb 0014 	ldrh.w	r0, [fp, #20]
438dbb6e:	2100      	movs	r1, #0
438dbb70:	2500      	movs	r5, #0
438dbb72:	f8ad 10b2 	strh.w	r1, [sp, #178]	@ 0xb2
438dbb76:	4616      	mov	r6, r2
438dbb78:	f8ad 00ba 	strh.w	r0, [sp, #186]	@ 0xba
438dbb7c:	e00c      	b.n	0x438dbb98
438dbb7e:	f89b 201e 	ldrb.w	r2, [fp, #30]
438dbb82:	2a01      	cmp	r2, #1
438dbb84:	d108      	bne.n	0x438dbb98
438dbb86:	f8bb 0008 	ldrh.w	r0, [fp, #8]
438dbb8a:	2600      	movs	r6, #0
438dbb8c:	4615      	mov	r5, r2
438dbb8e:	f8ad 60ba 	strh.w	r6, [sp, #186]	@ 0xba
438dbb92:	2600      	movs	r6, #0
438dbb94:	f8ad 00b2 	strh.w	r0, [sp, #178]	@ 0xb2
438dbb98:	f89b 201f 	ldrb.w	r2, [fp, #31]
438dbb9c:	2a01      	cmp	r2, #1
438dbb9e:	d10a      	bne.n	0x438dbbb6
438dbba0:	f8bb 100e 	ldrh.w	r1, [fp, #14]
438dbba4:	2000      	movs	r0, #0
438dbba6:	f04f 0800 	mov.w	r8, #0
438dbbaa:	f8ad 00b4 	strh.w	r0, [sp, #180]	@ 0xb4
438dbbae:	4692      	mov	sl, r2
438dbbb0:	f8ad 10bc 	strh.w	r1, [sp, #188]	@ 0xbc
438dbbb4:	e00d      	b.n	0x438dbbd2
438dbbb6:	f89b 201b 	ldrb.w	r2, [fp, #27]
438dbbba:	2a01      	cmp	r2, #1
438dbbbc:	d109      	bne.n	0x438dbbd2
438dbbbe:	f8bb 0002 	ldrh.w	r0, [fp, #2]
438dbbc2:	4690      	mov	r8, r2
438dbbc4:	f04f 0a00 	mov.w	sl, #0
438dbbc8:	2100      	movs	r1, #0
438dbbca:	f8ad 10bc 	strh.w	r1, [sp, #188]	@ 0xbc
438dbbce:	f8ad 00b4 	strh.w	r0, [sp, #180]	@ 0xb4
438dbbd2:	f89b 2021 	ldrb.w	r2, [fp, #33]	@ 0x21
438dbbd6:	2a01      	cmp	r2, #1
438dbbd8:	d109      	bne.n	0x438dbbee
438dbbda:	f8bb b012 	ldrh.w	fp, [fp, #18]
438dbbde:	2100      	movs	r1, #0
438dbbe0:	2300      	movs	r3, #0
438dbbe2:	f8ad 10b6 	strh.w	r1, [sp, #182]	@ 0xb6
438dbbe6:	4694      	mov	ip, r2
438dbbe8:	f8ad b0be 	strh.w	fp, [sp, #190]	@ 0xbe
438dbbec:	e00d      	b.n	0x438dbc0a
438dbbee:	f89b 201d 	ldrb.w	r2, [fp, #29]
438dbbf2:	2a01      	cmp	r2, #1
438dbbf4:	d109      	bne.n	0x438dbc0a
438dbbf6:	f8bb b006 	ldrh.w	fp, [fp, #6]
438dbbfa:	2300      	movs	r3, #0
438dbbfc:	f04f 0c00 	mov.w	ip, #0
438dbc00:	f8ad 30be 	strh.w	r3, [sp, #190]	@ 0xbe
438dbc04:	4613      	mov	r3, r2
438dbc06:	f8ad b0b6 	strh.w	fp, [sp, #182]	@ 0xb6
438dbc0a:	2030      	movs	r0, #48	@ 0x30
438dbc0c:	a92e      	add	r1, sp, #184	@ 0xb8
438dbc0e:	930c      	str	r3, [sp, #48]	@ 0x30
438dbc10:	f8cd c02c 	str.w	ip, [sp, #44]	@ 0x2c
438dbc14:	f75f fbcc 	bl	0x4383b3b0
438dbc18:	f8bd 20b8 	ldrh.w	r2, [sp, #184]	@ 0xb8
438dbc1c:	2031      	movs	r0, #49	@ 0x31
438dbc1e:	f8dd c02c 	ldr.w	ip, [sp, #44]	@ 0x2c
438dbc22:	a92c      	add	r1, sp, #176	@ 0xb0
438dbc24:	2a00      	cmp	r2, #0
438dbc26:	bf18      	it	ne
438dbc28:	f04f 0901 	movne.w	r9, #1
438dbc2c:	f8bd 20ba 	ldrh.w	r2, [sp, #186]	@ 0xba
438dbc30:	2a00      	cmp	r2, #0
438dbc32:	bf18      	it	ne
438dbc34:	2601      	movne	r6, #1
438dbc36:	f8bd 20bc 	ldrh.w	r2, [sp, #188]	@ 0xbc
438dbc3a:	ea46 0b09 	orr.w	fp, r6, r9
438dbc3e:	2a00      	cmp	r2, #0
438dbc40:	bf18      	it	ne
438dbc42:	f04f 0a01 	movne.w	sl, #1
438dbc46:	f8bd 20be 	ldrh.w	r2, [sp, #190]	@ 0xbe
438dbc4a:	ea4a 0b0b 	orr.w	fp, sl, fp
438dbc4e:	2a00      	cmp	r2, #0
438dbc50:	bf18      	it	ne
438dbc52:	f04f 0c01 	movne.w	ip, #1
438dbc56:	f8cd c02c 	str.w	ip, [sp, #44]	@ 0x2c
438dbc5a:	f75f fba9 	bl	0x4383b3b0
438dbc5e:	f8bd 20b0 	ldrh.w	r2, [sp, #176]	@ 0xb0
438dbc62:	9b0c      	ldr	r3, [sp, #48]	@ 0x30
438dbc64:	2a00      	cmp	r2, #0
438dbc66:	bf18      	it	ne
438dbc68:	2701      	movne	r7, #1
438dbc6a:	f8bd 20b2 	ldrh.w	r2, [sp, #178]	@ 0xb2
438dbc6e:	f8dd c02c 	ldr.w	ip, [sp, #44]	@ 0x2c
438dbc72:	2a00      	cmp	r2, #0
438dbc74:	bf18      	it	ne
438dbc76:	2501      	movne	r5, #1
438dbc78:	f8bd 20b4 	ldrh.w	r2, [sp, #180]	@ 0xb4
438dbc7c:	ea4c 0b0b 	orr.w	fp, ip, fp
438dbc80:	2a00      	cmp	r2, #0
438dbc82:	bf18      	it	ne
438dbc84:	f04f 0801 	movne.w	r8, #1
438dbc88:	f8bd 20b6 	ldrh.w	r2, [sp, #182]	@ 0xb6
438dbc8c:	fa5f fb8b 	uxtb.w	fp, fp
438dbc90:	2a00      	cmp	r2, #0
438dbc92:	bf18      	it	ne
438dbc94:	2301      	movne	r3, #1
438dbc96:	ea45 0207 	orr.w	r2, r5, r7
438dbc9a:	ea48 0202 	orr.w	r2, r8, r2
438dbc9e:	f1b9 0f01 	cmp.w	r9, #1
438dbca2:	ea43 0202 	orr.w	r2, r3, r2
438dbca6:	b2d2      	uxtb	r2, r2
438dbca8:	9210      	str	r2, [sp, #64]	@ 0x40
438dbcaa:	d106      	bne.n	0x438dbcba
438dbcac:	980e      	ldr	r0, [sp, #56]	@ 0x38
438dbcae:	f8bd 20b8 	ldrh.w	r2, [sp, #184]	@ 0xb8
438dbcb2:	4282      	cmp	r2, r0
438dbcb4:	bf38      	it	cc
438dbcb6:	f8ad 00b8 	strhcc.w	r0, [sp, #184]	@ 0xb8
438dbcba:	2f01      	cmp	r7, #1
438dbcbc:	d106      	bne.n	0x438dbccc
438dbcbe:	990e      	ldr	r1, [sp, #56]	@ 0x38
438dbcc0:	f8bd 20b0 	ldrh.w	r2, [sp, #176]	@ 0xb0
438dbcc4:	428a      	cmp	r2, r1
438dbcc6:	bf38      	it	cc
438dbcc8:	f8ad 10b0 	strhcc.w	r1, [sp, #176]	@ 0xb0
438dbccc:	2208      	movs	r2, #8
438dbcce:	a92e      	add	r1, sp, #184	@ 0xb8
438dbcd0:	983c      	ldr	r0, [sp, #240]	@ 0xf0
438dbcd2:	930c      	str	r3, [sp, #48]	@ 0x30
438dbcd4:	f8cd c02c 	str.w	ip, [sp, #44]	@ 0x2c
438dbcd8:	f0e9 eb22 	blx	0x439c5320
438dbcdc:	9a3c      	ldr	r2, [sp, #240]	@ 0xf0
438dbcde:	a92c      	add	r1, sp, #176	@ 0xb0
438dbce0:	f102 0008 	add.w	r0, r2, #8
438dbce4:	2208      	movs	r2, #8
438dbce6:	f0e9 eb1c 	blx	0x439c5320
438dbcea:	983c      	ldr	r0, [sp, #240]	@ 0xf0
438dbcec:	7406      	strb	r6, [r0, #16]
438dbcee:	7445      	strb	r5, [r0, #17]
438dbcf0:	ad18      	add	r5, sp, #96	@ 0x60
438dbcf2:	f880 9012 	strb.w	r9, [r0, #18]
438dbcf6:	74c7      	strb	r7, [r0, #19]
438dbcf8:	f880 a014 	strb.w	sl, [r0, #20]
438dbcfc:	f880 8015 	strb.w	r8, [r0, #21]
438dbd00:	f8dd c02c 	ldr.w	ip, [sp, #44]	@ 0x2c
438dbd04:	f8df 6730 	ldr.w	r6, [pc, #1840]	@ 0x438dc438
438dbd08:	f880 c016 	strb.w	ip, [r0, #22]
438dbd0c:	447e      	add	r6, pc
438dbd0e:	9b0c      	ldr	r3, [sp, #48]	@ 0x30
438dbd10:	f880 b018 	strb.w	fp, [r0, #24]
438dbd14:	75c3      	strb	r3, [r0, #23]
438dbd16:	9910      	ldr	r1, [sp, #64]	@ 0x40
438dbd18:	7641      	strb	r1, [r0, #25]
438dbd1a:	4620      	mov	r0, r4
438dbd1c:	990f      	ldr	r1, [sp, #60]	@ 0x3c
438dbd1e:	9a3b      	ldr	r2, [sp, #236]	@ 0xec
438dbd20:	9b3c      	ldr	r3, [sp, #240]	@ 0xf0
438dbd22:	f7fd ffcd 	bl	0x438d9cc0
438dbd26:	ce0f      	ldmia	r6!, {r0, r1, r2, r3}
438dbd28:	c50f      	stmia	r5!, {r0, r1, r2, r3}
438dbd2a:	ce0f      	ldmia	r6!, {r0, r1, r2, r3}
438dbd2c:	c50f      	stmia	r5!, {r0, r1, r2, r3}
438dbd2e:	f8df 370c 	ldr.w	r3, [pc, #1804]	@ 0x438dc43c
438dbd32:	e896 0003 	ldmia.w	r6, {r0, r1}
438dbd36:	9a0d      	ldr	r2, [sp, #52]	@ 0x34
438dbd38:	e885 0003 	stmia.w	r5, {r0, r1}
438dbd3c:	58d5      	ldr	r5, [r2, r3]
438dbd3e:	782b      	ldrb	r3, [r5, #0]
438dbd40:	2b03      	cmp	r3, #3
438dbd42:	d026      	beq.n	0x438dbd92
438dbd44:	d805      	bhi.n	0x438dbd52
438dbd46:	2b01      	cmp	r3, #1
438dbd48:	d00b      	beq.n	0x438dbd62
438dbd4a:	2b02      	cmp	r3, #2
438dbd4c:	f040 865c 	bne.w	0x438dca08
438dbd50:	e00d      	b.n	0x438dbd6e
438dbd52:	2b04      	cmp	r3, #4
438dbd54:	f000 8646 	beq.w	0x438dc9e4
438dbd58:	2bff      	cmp	r3, #255	@ 0xff
438dbd5a:	f040 8655 	bne.w	0x438dca08
438dbd5e:	f000 be4f 	b.w	0x438dca00
438dbd62:	f7fd fad9 	bl	0x438d9318
438dbd66:	f7fd fb93 	bl	0x438d9490
438dbd6a:	f000 be4b 	b.w	0x438dca04
438dbd6e:	f8df 36d0 	ldr.w	r3, [pc, #1744]	@ 0x438dc440
438dbd72:	ae30      	add	r6, sp, #192	@ 0xc0
438dbd74:	7a22      	ldrb	r2, [r4, #8]
438dbd76:	447b      	add	r3, pc
438dbd78:	781b      	ldrb	r3, [r3, #0]
438dbd7a:	eb06 03c3 	add.w	r3, r6, r3, lsl #3
438dbd7e:	f813 3c60 	ldrb.w	r3, [r3, #-96]
438dbd82:	429a      	cmp	r2, r3
438dbd84:	d102      	bne.n	0x438dbd8c
438dbd86:	2303      	movs	r3, #3
438dbd88:	f000 be3d 	b.w	0x438dca06
438dbd8c:	2304      	movs	r3, #4
438dbd8e:	f000 be3a 	b.w	0x438dca06
438dbd92:	f8df 36b0 	ldr.w	r3, [pc, #1712]	@ 0x438dc444
438dbd96:	af30      	add	r7, sp, #192	@ 0xc0
438dbd98:	f8df 06ac 	ldr.w	r0, [pc, #1708]	@ 0x438dc448
438dbd9c:	2100      	movs	r1, #0
438dbd9e:	447b      	add	r3, pc
438dbda0:	f44f 6200 	mov.w	r2, #2048	@ 0x800
438dbda4:	4478      	add	r0, pc
438dbda6:	781b      	ldrb	r3, [r3, #0]
438dbda8:	eb07 03c3 	add.w	r3, r7, r3, lsl #3
438dbdac:	f853 5c5c 	ldr.w	r5, [r3, #-92]
438dbdb0:	f0e9 ee28 	blx	0x439c5a04
438dbdb4:	f8df 0694 	ldr.w	r0, [pc, #1684]	@ 0x438dc44c
438dbdb8:	2280      	movs	r2, #128	@ 0x80
438dbdba:	2100      	movs	r1, #0
438dbdbc:	4478      	add	r0, pc
438dbdbe:	f0e9 ee22 	blx	0x439c5a04
438dbdc2:	f895 a000 	ldrb.w	sl, [r5]
438dbdc6:	2000      	movs	r0, #0
438dbdc8:	900e      	str	r0, [sp, #56]	@ 0x38
438dbdca:	f10a 38ff 	add.w	r8, sl, #4294967295	@ 0xffffffff
438dbdce:	4603      	mov	r3, r0
438dbdd0:	4602      	mov	r2, r0
438dbdd2:	e02e      	b.n	0x438dbe32
438dbdd4:	eb05 0643 	add.w	r6, r5, r3, lsl #1
438dbdd8:	1c59      	adds	r1, r3, #1
438dbdda:	4630      	mov	r0, r6
438dbddc:	f8b6 60a2 	ldrh.w	r6, [r6, #162]	@ 0xa2
438dbde0:	f8b0 00a4 	ldrh.w	r0, [r0, #164]	@ 0xa4
438dbde4:	4286      	cmp	r6, r0
438dbde6:	d222      	bcs.n	0x438dbe2e
438dbde8:	eb05 0643 	add.w	r6, r5, r3, lsl #1
438dbdec:	4630      	mov	r0, r6
438dbdee:	f8b6 6052 	ldrh.w	r6, [r6, #82]	@ 0x52
438dbdf2:	f8b0 0054 	ldrh.w	r0, [r0, #84]	@ 0x54
438dbdf6:	4286      	cmp	r6, r0
438dbdf8:	d817      	bhi.n	0x438dbe2a
438dbdfa:	eb05 0643 	add.w	r6, r5, r3, lsl #1
438dbdfe:	4630      	mov	r0, r6
438dbe00:	f8b6 607a 	ldrh.w	r6, [r6, #122]	@ 0x7a
438dbe04:	f8b0 007c 	ldrh.w	r0, [r0, #124]	@ 0x7c
438dbe08:	4286      	cmp	r6, r0
438dbe0a:	d80e      	bhi.n	0x438dbe2a
438dbe0c:	eb05 0043 	add.w	r0, r5, r3, lsl #1
438dbe10:	eb05 0141 	add.w	r1, r5, r1, lsl #1
438dbe14:	8840      	ldrh	r0, [r0, #2]
438dbe16:	8849      	ldrh	r1, [r1, #2]
438dbe18:	4288      	cmp	r0, r1
438dbe1a:	d806      	bhi.n	0x438dbe2a
438dbe1c:	eb05 0043 	add.w	r0, r5, r3, lsl #1
438dbe20:	4601      	mov	r1, r0
438dbe22:	8d40      	ldrh	r0, [r0, #42]	@ 0x2a
438dbe24:	8d89      	ldrh	r1, [r1, #44]	@ 0x2c
438dbe26:	4288      	cmp	r0, r1
438dbe28:	d901      	bls.n	0x438dbe2e
438dbe2a:	3201      	adds	r2, #1
438dbe2c:	b2d2      	uxtb	r2, r2
438dbe2e:	3301      	adds	r3, #1
438dbe30:	b2db      	uxtb	r3, r3
438dbe32:	4543      	cmp	r3, r8
438dbe34:	dbce      	blt.n	0x438dbdd4
438dbe36:	4628      	mov	r0, r5
438dbe38:	920e      	str	r2, [sp, #56]	@ 0x38
438dbe3a:	f245 fbca 	bl	0x43b215d2
438dbe3e:	f04f 0900 	mov.w	r9, #0
438dbe42:	464b      	mov	r3, r9
438dbe44:	4606      	mov	r6, r0
438dbe46:	e017      	b.n	0x438dbe78
438dbe48:	eb05 0043 	add.w	r0, r5, r3, lsl #1
438dbe4c:	1c5a      	adds	r2, r3, #1
438dbe4e:	4601      	mov	r1, r0
438dbe50:	f8b0 00a2 	ldrh.w	r0, [r0, #162]	@ 0xa2
438dbe54:	f8b1 10a4 	ldrh.w	r1, [r1, #164]	@ 0xa4
438dbe58:	4288      	cmp	r0, r1
438dbe5a:	d20b      	bcs.n	0x438dbe74
438dbe5c:	eb05 0143 	add.w	r1, r5, r3, lsl #1
438dbe60:	eb05 0242 	add.w	r2, r5, r2, lsl #1
438dbe64:	8849      	ldrh	r1, [r1, #2]
438dbe66:	8852      	ldrh	r2, [r2, #2]
438dbe68:	4291      	cmp	r1, r2
438dbe6a:	bf1c      	itt	ne
438dbe6c:	f109 0901 	addne.w	r9, r9, #1
438dbe70:	fa5f f989 	uxtbne.w	r9, r9
438dbe74:	3301      	adds	r3, #1
438dbe76:	b2db      	uxtb	r3, r3
438dbe78:	4543      	cmp	r3, r8
438dbe7a:	dbe5      	blt.n	0x438dbe48
438dbe7c:	f10a 32ff 	add.w	r2, sl, #4294967295	@ 0xffffffff
438dbe80:	e016      	b.n	0x438dbeb0
438dbe82:	eb05 0042 	add.w	r0, r5, r2, lsl #1
438dbe86:	1e53      	subs	r3, r2, #1
438dbe88:	4601      	mov	r1, r0
438dbe8a:	f8b0 00a0 	ldrh.w	r0, [r0, #160]	@ 0xa0
438dbe8e:	f8b1 10a2 	ldrh.w	r1, [r1, #162]	@ 0xa2
438dbe92:	4288      	cmp	r0, r1
438dbe94:	d20b      	bcs.n	0x438dbeae
438dbe96:	eb05 0343 	add.w	r3, r5, r3, lsl #1
438dbe9a:	eb05 0042 	add.w	r0, r5, r2, lsl #1
438dbe9e:	8859      	ldrh	r1, [r3, #2]
438dbea0:	8843      	ldrh	r3, [r0, #2]
438dbea2:	4299      	cmp	r1, r3
438dbea4:	bf1c      	itt	ne
438dbea6:	f109 0901 	addne.w	r9, r9, #1
438dbeaa:	fa5f f989 	uxtbne.w	r9, r9
438dbeae:	3a01      	subs	r2, #1
438dbeb0:	b2d2      	uxtb	r2, r2
438dbeb2:	2a00      	cmp	r2, #0
438dbeb4:	d1e5      	bne.n	0x438dbe82
438dbeb6:	f1b9 0900 	subs.w	r9, r9, #0
438dbeba:	4613      	mov	r3, r2
438dbebc:	bf18      	it	ne
438dbebe:	f04f 0901 	movne.w	r9, #1
438dbec2:	e015      	b.n	0x438dbef0
438dbec4:	eb05 0743 	add.w	r7, r5, r3, lsl #1
438dbec8:	1c59      	adds	r1, r3, #1
438dbeca:	4638      	mov	r0, r7
438dbecc:	f8b7 70a2 	ldrh.w	r7, [r7, #162]	@ 0xa2
438dbed0:	f8b0 00a4 	ldrh.w	r0, [r0, #164]	@ 0xa4
438dbed4:	4287      	cmp	r7, r0
438dbed6:	d109      	bne.n	0x438dbeec
438dbed8:	eb05 0043 	add.w	r0, r5, r3, lsl #1
438dbedc:	eb05 0141 	add.w	r1, r5, r1, lsl #1
438dbee0:	8840      	ldrh	r0, [r0, #2]
438dbee2:	8849      	ldrh	r1, [r1, #2]
438dbee4:	4288      	cmp	r0, r1
438dbee6:	d001      	beq.n	0x438dbeec
438dbee8:	3201      	adds	r2, #1
438dbeea:	b2d2      	uxtb	r2, r2
438dbeec:	3301      	adds	r3, #1
438dbeee:	b2db      	uxtb	r3, r3
438dbef0:	4543      	cmp	r3, r8
438dbef2:	dbe7      	blt.n	0x438dbec4
438dbef4:	b92a      	cbnz	r2, 0x438dbf02
438dbef6:	f1b6 0800 	subs.w	r8, r6, #0
438dbefa:	bf18      	it	ne
438dbefc:	f04f 0801 	movne.w	r8, #1
438dbf00:	e001      	b.n	0x438dbf06
438dbf02:	f04f 0801 	mov.w	r8, #1
438dbf06:	f8df 3548 	ldr.w	r3, [pc, #1352]	@ 0x438dc450
438dbf0a:	447b      	add	r3, pc
438dbf0c:	429d      	cmp	r5, r3
438dbf0e:	d121      	bne.n	0x438dbf54
438dbf10:	4620      	mov	r0, r4
438dbf12:	f245 fbb9 	bl	0x43b21688
438dbf16:	b9a0      	cbnz	r0, 0x438dbf42
438dbf18:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dbf1c:	f245 fbae 	bl	0x43b2167c
438dbf20:	b118      	cbz	r0, 0x438dbf2a
438dbf22:	ea4f 0749 	mov.w	r7, r9, lsl #1
438dbf26:	f000 beeb 	b.w	0x438dcd00
438dbf2a:	ea4f 0789 	mov.w	r7, r9, lsl #2
438dbf2e:	f1b8 0f00 	cmp.w	r8, #0
438dbf32:	d049      	beq.n	0x438dbfc8
438dbf34:	2e00      	cmp	r6, #0
438dbf36:	f040 86e3 	bne.w	0x438dcd00
438dbf3a:	f047 0708 	orr.w	r7, r7, #8
438dbf3e:	f000 bedf 	b.w	0x438dcd00
438dbf42:	2801      	cmp	r0, #1
438dbf44:	d13f      	bne.n	0x438dbfc6
438dbf46:	ea4f 1708 	mov.w	r7, r8, lsl #4
438dbf4a:	2e00      	cmp	r6, #0
438dbf4c:	d03c      	beq.n	0x438dbfc8
438dbf4e:	f047 0720 	orr.w	r7, r7, #32
438dbf52:	e039      	b.n	0x438dbfc8
438dbf54:	f8df 34fc 	ldr.w	r3, [pc, #1276]	@ 0x438dc454
438dbf58:	447b      	add	r3, pc
438dbf5a:	429d      	cmp	r5, r3
438dbf5c:	d004      	beq.n	0x438dbf68
438dbf5e:	f8df 34f8 	ldr.w	r3, [pc, #1272]	@ 0x438dc458
438dbf62:	447b      	add	r3, pc
438dbf64:	429d      	cmp	r5, r3
438dbf66:	d10e      	bne.n	0x438dbf86
438dbf68:	4620      	mov	r0, r4
438dbf6a:	f245 fb8d 	bl	0x43b21688
438dbf6e:	b910      	cbnz	r0, 0x438dbf76
438dbf70:	ea4f 1789 	mov.w	r7, r9, lsl #6
438dbf74:	e028      	b.n	0x438dbfc8
438dbf76:	2801      	cmp	r0, #1
438dbf78:	d125      	bne.n	0x438dbfc6
438dbf7a:	ea4f 17c8 	mov.w	r7, r8, lsl #7
438dbf7e:	b31e      	cbz	r6, 0x438dbfc8
438dbf80:	f447 7780 	orr.w	r7, r7, #256	@ 0x100
438dbf84:	e020      	b.n	0x438dbfc8
438dbf86:	f8df 34d4 	ldr.w	r3, [pc, #1236]	@ 0x438dc45c
438dbf8a:	447b      	add	r3, pc
438dbf8c:	429d      	cmp	r5, r3
438dbf8e:	f040 86b2 	bne.w	0x438dccf6
438dbf92:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dbf96:	f245 fb71 	bl	0x43b2167c
438dbf9a:	4607      	mov	r7, r0
438dbf9c:	2800      	cmp	r0, #0
438dbf9e:	f040 86ac 	bne.w	0x438dccfa
438dbfa2:	4620      	mov	r0, r4
438dbfa4:	f245 fb70 	bl	0x43b21688
438dbfa8:	b928      	cbnz	r0, 0x438dbfb6
438dbfaa:	ea4f 2749 	mov.w	r7, r9, lsl #9
438dbfae:	b18e      	cbz	r6, 0x438dbfd4
438dbfb0:	f447 6780 	orr.w	r7, r7, #1024	@ 0x400
438dbfb4:	e00e      	b.n	0x438dbfd4
438dbfb6:	2801      	cmp	r0, #1
438dbfb8:	d10c      	bne.n	0x438dbfd4
438dbfba:	ea4f 27c8 	mov.w	r7, r8, lsl #11
438dbfbe:	b14e      	cbz	r6, 0x438dbfd4
438dbfc0:	f447 5780 	orr.w	r7, r7, #4096	@ 0x1000
438dbfc4:	e006      	b.n	0x438dbfd4
438dbfc6:	2700      	movs	r7, #0
438dbfc8:	f8df 3494 	ldr.w	r3, [pc, #1172]	@ 0x438dc460
438dbfcc:	447b      	add	r3, pc
438dbfce:	429d      	cmp	r5, r3
438dbfd0:	f040 8696 	bne.w	0x438dcd00
438dbfd4:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dbfd8:	f245 fb50 	bl	0x43b2167c
438dbfdc:	2800      	cmp	r0, #0
438dbfde:	d040      	beq.n	0x438dc062
438dbfe0:	f8df 9480 	ldr.w	r9, [pc, #1152]	@ 0x438dc464
438dbfe4:	f04f 0800 	mov.w	r8, #0
438dbfe8:	9710      	str	r7, [sp, #64]	@ 0x40
438dbfea:	46c3      	mov	fp, r8
438dbfec:	44f9      	add	r9, pc
438dbfee:	462f      	mov	r7, r5
438dbff0:	f109 0902 	add.w	r9, r9, #2
438dbff4:	9411      	str	r4, [sp, #68]	@ 0x44
438dbff6:	e023      	b.n	0x438dc040
438dbff8:	f839 ab02 	ldrh.w	sl, [r9], #2
438dbffc:	2600      	movs	r6, #0
438dbffe:	f8b9 504e 	ldrh.w	r5, [r9, #78]	@ 0x4e
438dc002:	e00e      	b.n	0x438dc022
438dc004:	b2f4      	uxtb	r4, r6
438dc006:	4620      	mov	r0, r4
438dc008:	f245 fb8a 	bl	0x43b21720
438dc00c:	4582      	cmp	sl, r0
438dc00e:	d202      	bcs.n	0x438dc016
438dc010:	b15e      	cbz	r6, 0x438dc02a
438dc012:	3e01      	subs	r6, #1
438dc014:	e009      	b.n	0x438dc02a
438dc016:	4620      	mov	r0, r4
438dc018:	f245 fb82 	bl	0x43b21720
438dc01c:	4582      	cmp	sl, r0
438dc01e:	d004      	beq.n	0x438dc02a
438dc020:	3601      	adds	r6, #1
438dc022:	f245 faf8 	bl	0x43b21616
438dc026:	4286      	cmp	r6, r0
438dc028:	d3ec      	bcc.n	0x438dc004
438dc02a:	b2f0      	uxtb	r0, r6
438dc02c:	f108 0801 	add.w	r8, r8, #1
438dc030:	f245 fb68 	bl	0x43b21704
438dc034:	4285      	cmp	r5, r0
438dc036:	bf84      	itt	hi
438dc038:	f10b 0b01 	addhi.w	fp, fp, #1
438dc03c:	fa5f fb8b 	uxtbhi.w	fp, fp
438dc040:	f8df 3424 	ldr.w	r3, [pc, #1060]	@ 0x438dc468
438dc044:	447b      	add	r3, pc
438dc046:	781b      	ldrb	r3, [r3, #0]
438dc048:	4598      	cmp	r8, r3
438dc04a:	d3d5      	bcc.n	0x438dbff8
438dc04c:	463d      	mov	r5, r7
438dc04e:	9c11      	ldr	r4, [sp, #68]	@ 0x44
438dc050:	9f10      	ldr	r7, [sp, #64]	@ 0x40
438dc052:	f1bb 0f00 	cmp.w	fp, #0
438dc056:	bf14      	ite	ne
438dc058:	f04f 0b01 	movne.w	fp, #1
438dc05c:	f04f 0b00 	moveq.w	fp, #0
438dc060:	e000      	b.n	0x438dc064
438dc062:	4683      	mov	fp, r0
438dc064:	4620      	mov	r0, r4
438dc066:	f245 fb0f 	bl	0x43b21688
438dc06a:	b988      	cbnz	r0, 0x438dc090
438dc06c:	f8d4 02bc 	ldr.w	r0, [r4, #700]	@ 0x2bc
438dc070:	f245 fb04 	bl	0x43b2167c
438dc074:	b130      	cbz	r0, 0x438dc084
438dc076:	4628      	mov	r0, r5
438dc078:	f245 fad1 	bl	0x43b2161e
438dc07c:	b140      	cbz	r0, 0x438dc090
438dc07e:	f04b 0b02 	orr.w	fp, fp, #2
438dc082:	e005      	b.n	0x438dc090
438dc084:	4628      	mov	r0, r5
438dc086:	f245 faca 	bl	0x43b2161e
438dc08a:	b108      	cbz	r0, 0x438dc090
438dc08c:	f04b 0b04 	orr.w	fp, fp, #4
438dc090:	782e      	ldrb	r6, [r5, #0]
438dc092:	2200      	movs	r2, #0
438dc094:	4613      	mov	r3, r2
438dc096:	1e71      	subs	r1, r6, #1
438dc098:	e03e      	b.n	0x438dc118
438dc09a:	eb05 0e43 	add.w	lr, r5, r3, lsl #1
438dc09e:	f103 0c01 	add.w	ip, r3, #1
438dc0a2:	4670      	mov	r0, lr
438dc0a4:	f8be e0a2 	ldrh.w	lr, [lr, #162]	@ 0xa2
438dc0a8:	f8b0 00a4 	ldrh.w	r0, [r0, #164]	@ 0xa4
438dc0ac:	4586      	cmp	lr, r0
438dc0ae:	d231      	bcs.n	0x438dc114
438dc0b0:	eb05 0843 	add.w	r8, r5, r3, lsl #1
438dc0b4:	eb05 0c4c 	add.w	ip, r5, ip, lsl #1
438dc0b8:	eb05 0e43 	add.w	lr, r5, r3, lsl #1
438dc0bc:	4670      	mov	r0, lr
438dc0be:	f8b8 8002 	ldrh.w	r8, [r8, #2]
438dc0c2:	f8bc c002 	ldrh.w	ip, [ip, #2]
438dc0c6:	8d80      	ldrh	r0, [r0, #44]	@ 0x2c
438dc0c8:	ebb8 0c0c 	subs.w	ip, r8, ip
438dc0cc:	f8be e02a 	ldrh.w	lr, [lr, #42]	@ 0x2a
438dc0d0:	bf18      	it	ne
438dc0d2:	f04f 0c01 	movne.w	ip, #1
438dc0d6:	4586      	cmp	lr, r0
438dc0d8:	bf0c      	ite	eq
438dc0da:	46e6      	moveq	lr, ip
438dc0dc:	f10c 0e01 	addne.w	lr, ip, #1
438dc0e0:	eb05 0c43 	add.w	ip, r5, r3, lsl #1
438dc0e4:	4660      	mov	r0, ip
438dc0e6:	f8bc c052 	ldrh.w	ip, [ip, #82]	@ 0x52
438dc0ea:	f8b0 0054 	ldrh.w	r0, [r0, #84]	@ 0x54
438dc0ee:	4584      	cmp	ip, r0
438dc0f0:	bf0c      	ite	eq
438dc0f2:	4670      	moveq	r0, lr
438dc0f4:	f10e 0001 	addne.w	r0, lr, #1
438dc0f8:	eb05 0c43 	add.w	ip, r5, r3, lsl #1
438dc0fc:	46e6      	mov	lr, ip
438dc0fe:	f8bc c07a 	ldrh.w	ip, [ip, #122]	@ 0x7a
438dc102:	f8be e07c 	ldrh.w	lr, [lr, #124]	@ 0x7c
438dc106:	45f4      	cmp	ip, lr
438dc108:	bf18      	it	ne
438dc10a:	3001      	addne	r0, #1
438dc10c:	2801      	cmp	r0, #1
438dc10e:	dd01      	ble.n	0x438dc114
438dc110:	3201      	adds	r2, #1
438dc112:	b2d2      	uxtb	r2, r2
438dc114:	3301      	adds	r3, #1
438dc116:	b2db      	uxtb	r3, r3
438dc118:	428b      	cmp	r3, r1
438dc11a:	dbbe      	blt.n	0x438dc09a
438dc11c:	f106 38ff 	add.w	r8, r6, #4294967295	@ 0xffffffff
438dc120:	e039      	b.n	0x438dc196
438dc122:	eb05 0148 	add.w	r1, r5, r8, lsl #1
438dc126:	f108 3eff 	add.w	lr, r8, #4294967295	@ 0xffffffff
438dc12a:	460b      	mov	r3, r1
438dc12c:	f8b1 10a0 	ldrh.w	r1, [r1, #160]	@ 0xa0
438dc130:	f8b3 30a2 	ldrh.w	r3, [r3, #162]	@ 0xa2
438dc134:	4299      	cmp	r1, r3
438dc136:	d22c      	bcs.n	0x438dc192
438dc138:	eb05 0e4e 	add.w	lr, r5, lr, lsl #1
438dc13c:	eb05 0048 	add.w	r0, r5, r8, lsl #1
438dc140:	eb05 0148 	add.w	r1, r5, r8, lsl #1
438dc144:	460b      	mov	r3, r1
438dc146:	f8be e002 	ldrh.w	lr, [lr, #2]
438dc14a:	8840      	ldrh	r0, [r0, #2]
438dc14c:	8d5b      	ldrh	r3, [r3, #42]	@ 0x2a
438dc14e:	ebbe 0000 	subs.w	r0, lr, r0
438dc152:	8d09      	ldrh	r1, [r1, #40]	@ 0x28
438dc154:	bf18      	it	ne
438dc156:	2001      	movne	r0, #1
438dc158:	4299      	cmp	r1, r3
438dc15a:	bf0c      	ite	eq
438dc15c:	4601      	moveq	r1, r0
438dc15e:	1c41      	addne	r1, r0, #1
438dc160:	eb05 0048 	add.w	r0, r5, r8, lsl #1
438dc164:	4603      	mov	r3, r0
438dc166:	f8b0 0050 	ldrh.w	r0, [r0, #80]	@ 0x50
438dc16a:	f8b3 3052 	ldrh.w	r3, [r3, #82]	@ 0x52
438dc16e:	4298      	cmp	r0, r3
438dc170:	bf0c      	ite	eq
438dc172:	460b      	moveq	r3, r1
438dc174:	1c4b      	addne	r3, r1, #1
438dc176:	eb05 0048 	add.w	r0, r5, r8, lsl #1
438dc17a:	4601      	mov	r1, r0
438dc17c:	f8b0 0078 	ldrh.w	r0, [r0, #120]	@ 0x78
438dc180:	f8b1 107a 	ldrh.w	r1, [r1, #122]	@ 0x7a
438dc184:	4288      	cmp	r0, r1
438dc186:	bf18      	it	ne
438dc188:	3301      	addne	r3, #1
438dc18a:	2b01      	cmp	r3, #1
438dc18c:	dd01      	ble.n	0x438dc192
438dc18e:	3201      	adds	r2, #1
438dc190:	b2d2      	uxtb	r2, r2
438dc192:	f108 38ff 	add.w	r8, r8, #4294967295	@ 0xffffffff
438dc196:	fa5f f888 	uxtb.w	r8, r8
438dc19a:	f1b8 0f00 	cmp.w	r8, #0
438dc19e:	d1c0      	bne.n	0x438dc122
438dc1a0:	3a00      	subs	r2, #0
438dc1a2:	4628      	mov	r0, r5
438dc1a4:	bf18      	it	ne
438dc1a6:	2201      	movne	r2, #1
438dc1a8:	9210      	str	r2, [sp, #64]	@ 0x40
438dc1aa:	f245 fa12 	bl	0x43b215d2
438dc1ae:	f04f 31ff 	mov.w	r1, #4294967295	@ 0xffffffff
438dc1b2:	f8ad 809e 	strh.w	r8, [sp, #158]	@ 0x9e
438dc1b6:	f10d 039e 	add.w	r3, sp, #158	@ 0x9e
438dc1ba:	f8ad 109c 	strh.w	r1, [sp, #156]	@ 0x9c
438dc1be:	f8ad 10a0 	strh.w	r1, [sp, #160]	@ 0xa0
438dc1c2:	f8ad 80a2 	strh.w	r8, [sp, #162]	@ 0xa2
438dc1c6:	f8ad 10a4 	strh.w	r1, [sp, #164]	@ 0xa4
438dc1ca:	f8ad 80a6 	strh.w	r8, [sp, #166]	@ 0xa6
438dc1ce:	f8ad 10a8 	strh.w	r1, [sp, #168]	@ 0xa8
438dc1d2:	f8ad 80aa 	strh.w	r8, [sp, #170]	@ 0xaa
438dc1d6:	f8ad 10ac 	strh.w	r1, [sp, #172]	@ 0xac
438dc1da:	f8ad 80ae 	strh.w	r8, [sp, #174]	@ 0xae
438dc1de:	9017      	str	r0, [sp, #92]	@ 0x5c
438dc1e0:	e015      	b.n	0x438dc20e
438dc1e2:	f830 2f02 	ldrh.w	r2, [r0, #2]!
438dc1e6:	f833 ec02 	ldrh.w	lr, [r3, #-2]
438dc1ea:	4596      	cmp	lr, r2
438dc1ec:	f8b3 e000 	ldrh.w	lr, [r3]
438dc1f0:	bf88      	it	hi
438dc1f2:	f823 2c02 	strhhi.w	r2, [r3, #-2]
438dc1f6:	4596      	cmp	lr, r2
438dc1f8:	bf38      	it	cc
438dc1fa:	801a      	strhcc	r2, [r3, #0]
438dc1fc:	3101      	adds	r1, #1
438dc1fe:	42b1      	cmp	r1, r6
438dc200:	dbef      	blt.n	0x438dc1e2
438dc202:	f108 0801 	add.w	r8, r8, #1
438dc206:	3304      	adds	r3, #4
438dc208:	f1b8 0f05 	cmp.w	r8, #5
438dc20c:	d004      	beq.n	0x438dc218
438dc20e:	2028      	movs	r0, #40	@ 0x28
438dc210:	2100      	movs	r1, #0
438dc212:	fb00 5008 	mla	r0, r0, r8, r5
438dc216:	e7f2      	b.n	0x438dc1fe
438dc218:	4e94      	ldr	r6, [pc, #592]	@ (0x438dc46c)
438dc21a:	ab22      	add	r3, sp, #136	@ 0x88
438dc21c:	993c      	ldr	r1, [sp, #240]	@ 0xf0
438dc21e:	4620      	mov	r0, r4
438dc220:	9a3a      	ldr	r2, [sp, #232]	@ 0xe8
438dc222:	447e      	add	r6, pc
438dc224:	9301      	str	r3, [sp, #4]
438dc226:	9b3b      	ldr	r3, [sp, #236]	@ 0xec
438dc228:	9500      	str	r5, [sp, #0]
438dc22a:	f7fc ff3b 	bl	0x438d90a4
438dc22e:	4630      	mov	r0, r6
438dc230:	f0e9 ec74 	blx	0x439c5b1c
438dc234:	4a8e      	ldr	r2, [pc, #568]	@ (0x438dc470)
438dc236:	447a      	add	r2, pc
438dc238:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dc23c:	4630      	mov	r0, r6
438dc23e:	f0e5 fcf5 	bl	0x439c1c2c
438dc242:	f894 322a 	ldrb.w	r3, [r4, #554]	@ 0x22a
438dc246:	eb06 0900 	add.w	r9, r6, r0
438dc24a:	b12b      	cbz	r3, 0x438dc258
438dc24c:	4889      	ldr	r0, [pc, #548]	@ (0x438dc474)
438dc24e:	2180      	movs	r1, #128	@ 0x80
438dc250:	4a89      	ldr	r2, [pc, #548]	@ (0x438dc478)
438dc252:	4478      	add	r0, pc
438dc254:	447a      	add	r2, pc
438dc256:	e004      	b.n	0x438dc262
438dc258:	4888      	ldr	r0, [pc, #544]	@ (0x438dc47c)
438dc25a:	2180      	movs	r1, #128	@ 0x80
438dc25c:	4a88      	ldr	r2, [pc, #544]	@ (0x438dc480)
438dc25e:	4478      	add	r0, pc
438dc260:	447a      	add	r2, pc
438dc262:	f0e5 fce3 	bl	0x439c1c2c
438dc266:	9a0f      	ldr	r2, [sp, #60]	@ 0x3c
438dc268:	f8d2 32c4 	ldr.w	r3, [r2, #708]	@ 0x2c4
438dc26c:	2b01      	cmp	r3, #1
438dc26e:	b2c6      	uxtb	r6, r0
438dc270:	d00a      	beq.n	0x438dc288
438dc272:	2b02      	cmp	r3, #2
438dc274:	d010      	beq.n	0x438dc298
438dc276:	b9d3      	cbnz	r3, 0x438dc2ae
438dc278:	4882      	ldr	r0, [pc, #520]	@ (0x438dc484)
438dc27a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc27e:	4a82      	ldr	r2, [pc, #520]	@ (0x438dc488)
438dc280:	4478      	add	r0, pc
438dc282:	1980      	adds	r0, r0, r6
438dc284:	447a      	add	r2, pc
438dc286:	e00e      	b.n	0x438dc2a6
438dc288:	4880      	ldr	r0, [pc, #512]	@ (0x438dc48c)
438dc28a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc28e:	4a80      	ldr	r2, [pc, #512]	@ (0x438dc490)
438dc290:	4478      	add	r0, pc
438dc292:	1980      	adds	r0, r0, r6
438dc294:	447a      	add	r2, pc
438dc296:	e006      	b.n	0x438dc2a6
438dc298:	487e      	ldr	r0, [pc, #504]	@ (0x438dc494)
438dc29a:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc29e:	4a7e      	ldr	r2, [pc, #504]	@ (0x438dc498)
438dc2a0:	4478      	add	r0, pc
438dc2a2:	1980      	adds	r0, r0, r6
438dc2a4:	447a      	add	r2, pc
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
438dc2c6:	4a76      	ldr	r2, [pc, #472]	@ (0x438dc4a0)
438dc2c8:	447a      	add	r2, pc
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
438dc302:	4a68      	ldr	r2, [pc, #416]	@ (0x438dc4a4)
438dc304:	eb08 0006 	add.w	r0, r8, r6
438dc308:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc30c:	447a      	add	r2, pc
438dc30e:	e00e      	b.n	0x438dc32e
438dc310:	4865      	ldr	r0, [pc, #404]	@ (0x438dc4a8)
438dc312:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc316:	4a65      	ldr	r2, [pc, #404]	@ (0x438dc4ac)
438dc318:	4478      	add	r0, pc
438dc31a:	1980      	adds	r0, r0, r6
438dc31c:	447a      	add	r2, pc
438dc31e:	e006      	b.n	0x438dc32e
438dc320:	4863      	ldr	r0, [pc, #396]	@ (0x438dc4b0)
438dc322:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc326:	4a63      	ldr	r2, [pc, #396]	@ (0x438dc4b4)
438dc328:	4478      	add	r0, pc
438dc32a:	1980      	adds	r0, r0, r6
438dc32c:	447a      	add	r2, pc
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
438dc34a:	485b      	ldr	r0, [pc, #364]	@ (0x438dc4b8)
438dc34c:	4a5b      	ldr	r2, [pc, #364]	@ (0x438dc4bc)
438dc34e:	4478      	add	r0, pc
438dc350:	1980      	adds	r0, r0, r6
438dc352:	447a      	add	r2, pc
438dc354:	e016      	b.n	0x438dc384
438dc356:	485a      	ldr	r0, [pc, #360]	@ (0x438dc4c0)
438dc358:	4a5a      	ldr	r2, [pc, #360]	@ (0x438dc4c4)
438dc35a:	4478      	add	r0, pc
438dc35c:	1980      	adds	r0, r0, r6
438dc35e:	447a      	add	r2, pc
438dc360:	e010      	b.n	0x438dc384
438dc362:	4859      	ldr	r0, [pc, #356]	@ (0x438dc4c8)
438dc364:	4a59      	ldr	r2, [pc, #356]	@ (0x438dc4cc)
438dc366:	4478      	add	r0, pc
438dc368:	1980      	adds	r0, r0, r6
438dc36a:	447a      	add	r2, pc
438dc36c:	e00a      	b.n	0x438dc384
438dc36e:	4858      	ldr	r0, [pc, #352]	@ (0x438dc4d0)
438dc370:	4a58      	ldr	r2, [pc, #352]	@ (0x438dc4d4)
438dc372:	4478      	add	r0, pc
438dc374:	1980      	adds	r0, r0, r6
438dc376:	447a      	add	r2, pc
438dc378:	e004      	b.n	0x438dc384
438dc37a:	4857      	ldr	r0, [pc, #348]	@ (0x438dc4d8)
438dc37c:	4a57      	ldr	r2, [pc, #348]	@ (0x438dc4dc)
438dc37e:	4478      	add	r0, pc
438dc380:	1980      	adds	r0, r0, r6
438dc382:	447a      	add	r2, pc
438dc384:	f0e5 fc52 	bl	0x439c1c2c
438dc388:	f8df 8154 	ldr.w	r8, [pc, #340]	@ 0x438dc4e0
438dc38c:	4a55      	ldr	r2, [pc, #340]	@ (0x438dc4e4)
438dc38e:	44f8      	add	r8, pc
438dc390:	f8d4 3328 	ldr.w	r3, [r4, #808]	@ 0x328
438dc394:	447a      	add	r2, pc
438dc396:	1836      	adds	r6, r6, r0
438dc398:	b2f6      	uxtb	r6, r6
438dc39a:	eb08 0006 	add.w	r0, r8, r6
438dc39e:	f1c6 0180 	rsb	r1, r6, #128	@ 0x80
438dc3a2:	f0e5 fc43 	bl	0x439c1c2c
438dc3a6:	4b50      	ldr	r3, [pc, #320]	@ (0x438dc4e8)
438dc3a8:	447b      	add	r3, pc
438dc3aa:	429d      	cmp	r5, r3
438dc3ac:	4406      	add	r6, r0
438dc3ae:	fa5f fa86 	uxtb.w	sl, r6
438dc3b2:	d106      	bne.n	0x438dc3c2
438dc3b4:	4a4d      	ldr	r2, [pc, #308]	@ (0x438dc4ec)
438dc3b6:	eb08 000a 	add.w	r0, r8, sl
438dc3ba:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3be:	447a      	add	r2, pc
438dc3c0:	e01f      	b.n	0x438dc402
438dc3c2:	4b4b      	ldr	r3, [pc, #300]	@ (0x438dc4f0)
438dc3c4:	447b      	add	r3, pc
438dc3c6:	429d      	cmp	r5, r3
438dc3c8:	d106      	bne.n	0x438dc3d8
438dc3ca:	4a4a      	ldr	r2, [pc, #296]	@ (0x438dc4f4)
438dc3cc:	eb08 000a 	add.w	r0, r8, sl
438dc3d0:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3d4:	447a      	add	r2, pc
438dc3d6:	e014      	b.n	0x438dc402
438dc3d8:	4b47      	ldr	r3, [pc, #284]	@ (0x438dc4f8)
438dc3da:	447b      	add	r3, pc
438dc3dc:	429d      	cmp	r5, r3
438dc3de:	d106      	bne.n	0x438dc3ee
438dc3e0:	4a46      	ldr	r2, [pc, #280]	@ (0x438dc4fc)
438dc3e2:	eb08 000a 	add.w	r0, r8, sl
438dc3e6:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc3ea:	447a      	add	r2, pc
438dc3ec:	e009      	b.n	0x438dc402
438dc3ee:	4b44      	ldr	r3, [pc, #272]	@ (0x438dc500)
438dc3f0:	447b      	add	r3, pc
438dc3f2:	429d      	cmp	r5, r3
438dc3f4:	d10b      	bne.n	0x438dc40e
438dc3f6:	4a43      	ldr	r2, [pc, #268]	@ (0x438dc504)
438dc3f8:	eb08 000a 	add.w	r0, r8, sl
438dc3fc:	f1ca 0180 	rsb	r1, sl, #128	@ 0x80
438dc400:	447a      	add	r2, pc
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
438dc424:	4838      	ldr	r0, [pc, #224]	@ (0x438dc508)
438dc426:	4a39      	ldr	r2, [pc, #228]	@ (0x438dc50c)
438dc428:	4478      	add	r0, pc
438dc42a:	4450      	add	r0, sl
438dc42c:	447a      	add	r2, pc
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
438dc504:	4ff6      	ldr	r7, [pc, #984]	@ (0x438dc8e0)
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
438dc9d6:	4bf9      	ldr	r3, [pc, #996]	@ (0x438dcdbc)
438dc9d8:	9f0d      	ldr	r7, [sp, #52]	@ 0x34
438dc9da:	58fb      	ldr	r3, [r7, r3]
438dc9dc:	781a      	ldrb	r2, [r3, #0]
438dc9de:	3201      	adds	r2, #1
438dc9e0:	701a      	strb	r2, [r3, #0]
438dc9e2:	e011      	b.n	0x438dca08
438dc9e4:	4bf6      	ldr	r3, [pc, #984]	@ (0x438dcdc0)
438dc9e6:	447b      	add	r3, pc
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
438dca08:	4bee      	ldr	r3, [pc, #952]	@ (0x438dcdc4)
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
438dca26:	4be8      	ldr	r3, [pc, #928]	@ (0x438dcdc8)
438dca28:	2200      	movs	r2, #0
438dca2a:	9e0d      	ldr	r6, [sp, #52]	@ 0x34
438dca2c:	2101      	movs	r1, #1
438dca2e:	447b      	add	r3, pc
438dca30:	701a      	strb	r2, [r3, #0]
438dca32:	4be6      	ldr	r3, [pc, #920]	@ (0x438dcdcc)
438dca34:	58f3      	ldr	r3, [r6, r3]
438dca36:	7019      	strb	r1, [r3, #0]
438dca38:	4be5      	ldr	r3, [pc, #916]	@ (0x438dcdd0)
438dca3a:	58f3      	ldr	r3, [r6, r3]
438dca3c:	701a      	strb	r2, [r3, #0]
438dca3e:	e13e      	b.n	0x438dccbe
438dca40:	4be4      	ldr	r3, [pc, #912]	@ (0x438dcdd4)
438dca42:	447b      	add	r3, pc
438dca44:	781b      	ldrb	r3, [r3, #0]
438dca46:	2b03      	cmp	r3, #3
438dca48:	f200 811d 	bhi.w	0x438dcc86
438dca4c:	e8df f013 	tbh	[pc, r3, lsl #1]
438dca50:	0004      	movs	r4, r0
438dca52:	0008      	movs	r0, r1
438dca54:	0031      	movs	r1, r6
438dca56:	0108      	lsls	r0, r1, #4
438dca58:	4bdf      	ldr	r3, [pc, #892]	@ (0x438dcdd8)
438dca5a:	2201      	movs	r2, #1
438dca5c:	447b      	add	r3, pc
438dca5e:	e026      	b.n	0x438dcaae
438dca60:	f7fc fc5a 	bl	0x438d9318
438dca64:	4edd      	ldr	r6, [pc, #884]	@ (0x438dcddc)
438dca66:	f7fc fd13 	bl	0x438d9490
438dca6a:	4bdd      	ldr	r3, [pc, #884]	@ (0x438dcde0)
438dca6c:	990d      	ldr	r1, [sp, #52]	@ 0x34
438dca6e:	2200      	movs	r2, #0
438dca70:	447b      	add	r3, pc
438dca72:	447e      	add	r6, pc
438dca74:	4ddb      	ldr	r5, [pc, #876]	@ (0x438dcde4)
438dca76:	701a      	strb	r2, [r3, #0]
438dca78:	4bdb      	ldr	r3, [pc, #876]	@ (0x438dcde8)
438dca7a:	447d      	add	r5, pc
438dca7c:	6035      	str	r5, [r6, #0]
438dca7e:	4628      	mov	r0, r5
438dca80:	58ca      	ldr	r2, [r1, r3]
438dca82:	2301      	movs	r3, #1
438dca84:	7013      	strb	r3, [r2, #0]
438dca86:	4ad9      	ldr	r2, [pc, #868]	@ (0x438dcdec)
438dca88:	588a      	ldr	r2, [r1, r2]
438dca8a:	8013      	strh	r3, [r2, #0]
438dca8c:	f0e9 e846 	blx	0x439c5b1c
438dca90:	4ad7      	ldr	r2, [pc, #860]	@ (0x438dcdf0)
438dca92:	f8d4 32b4 	ldr.w	r3, [r4, #692]	@ 0x2b4
438dca96:	447a      	add	r2, pc
438dca98:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dca9c:	4628      	mov	r0, r5
438dca9e:	f0e5 f8c5 	bl	0x439c1c2c
438dcaa2:	4bd4      	ldr	r3, [pc, #848]	@ (0x438dcdf4)
438dcaa4:	447b      	add	r3, pc
438dcaa6:	1828      	adds	r0, r5, r0
438dcaa8:	6030      	str	r0, [r6, #0]
438dcaaa:	781a      	ldrb	r2, [r3, #0]
438dcaac:	3201      	adds	r2, #1
438dcaae:	701a      	strb	r2, [r3, #0]
438dcab0:	e0e9      	b.n	0x438dcc86
438dcab2:	48d1      	ldr	r0, [pc, #836]	@ (0x438dcdf8)
438dcab4:	2700      	movs	r7, #0
438dcab6:	4dd1      	ldr	r5, [pc, #836]	@ (0x438dcdfc)
438dcab8:	4478      	add	r0, pc
438dcaba:	f0e9 e830 	blx	0x439c5b1c
438dcabe:	447d      	add	r5, pc
438dcac0:	f8b4 351c 	ldrh.w	r3, [r4, #1308]	@ 0x51c
438dcac4:	682e      	ldr	r6, [r5, #0]
438dcac6:	4ace      	ldr	r2, [pc, #824]	@ (0x438dce00)
438dcac8:	9300      	str	r3, [sp, #0]
438dcaca:	447a      	add	r2, pc
438dcacc:	f8d4 32b4 	ldr.w	r3, [r4, #692]	@ 0x2b4
438dcad0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcad4:	4630      	mov	r0, r6
438dcad6:	f0e5 f8a9 	bl	0x439c1c2c
438dcada:	1836      	adds	r6, r6, r0
438dcadc:	602e      	str	r6, [r5, #0]
438dcade:	f8df 8324 	ldr.w	r8, [pc, #804]	@ 0x438dce04
438dcae2:	4dc9      	ldr	r5, [pc, #804]	@ (0x438dce08)
438dcae4:	44f8      	add	r8, pc
438dcae6:	4640      	mov	r0, r8
438dcae8:	447d      	add	r5, pc
438dcaea:	f0e9 e818 	blx	0x439c5b1c
438dcaee:	19eb      	adds	r3, r5, r7
438dcaf0:	4ac6      	ldr	r2, [pc, #792]	@ (0x438dce0c)
438dcaf2:	3702      	adds	r7, #2
438dcaf4:	885b      	ldrh	r3, [r3, #2]
438dcaf6:	447a      	add	r2, pc
438dcaf8:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcafc:	4630      	mov	r0, r6
438dcafe:	f0e5 f895 	bl	0x439c1c2c
438dcb02:	2f28      	cmp	r7, #40	@ 0x28
438dcb04:	4406      	add	r6, r0
438dcb06:	d1ea      	bne.n	0x438dcade
438dcb08:	4640      	mov	r0, r8
438dcb0a:	f105 072a 	add.w	r7, r5, #42	@ 0x2a
438dcb0e:	f0e9 e806 	blx	0x439c5b1c
438dcb12:	4abf      	ldr	r2, [pc, #764]	@ (0x438dce10)
438dcb14:	46a8      	mov	r8, r5
438dcb16:	f105 0a52 	add.w	sl, r5, #82	@ 0x52
438dcb1a:	447a      	add	r2, pc
438dcb1c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb20:	4630      	mov	r0, r6
438dcb22:	f0e5 f883 	bl	0x439c1c2c
438dcb26:	1836      	adds	r6, r6, r0
438dcb28:	4dba      	ldr	r5, [pc, #744]	@ (0x438dce14)
438dcb2a:	447d      	add	r5, pc
438dcb2c:	4628      	mov	r0, r5
438dcb2e:	f0e8 eff6 	blx	0x439c5b1c
438dcb32:	4ab9      	ldr	r2, [pc, #740]	@ (0x438dce18)
438dcb34:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcb38:	447a      	add	r2, pc
438dcb3a:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb3e:	4630      	mov	r0, r6
438dcb40:	f0e5 f874 	bl	0x439c1c2c
438dcb44:	4557      	cmp	r7, sl
438dcb46:	4406      	add	r6, r0
438dcb48:	d1ee      	bne.n	0x438dcb28
438dcb4a:	4628      	mov	r0, r5
438dcb4c:	4fb3      	ldr	r7, [pc, #716]	@ (0x438dce1c)
438dcb4e:	f0e8 efe6 	blx	0x439c5b1c
438dcb52:	4ab3      	ldr	r2, [pc, #716]	@ (0x438dce20)
438dcb54:	447f      	add	r7, pc
438dcb56:	f108 0a7a 	add.w	sl, r8, #122	@ 0x7a
438dcb5a:	447a      	add	r2, pc
438dcb5c:	3752      	adds	r7, #82	@ 0x52
438dcb5e:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb62:	4630      	mov	r0, r6
438dcb64:	f0e5 f862 	bl	0x439c1c2c
438dcb68:	1836      	adds	r6, r6, r0
438dcb6a:	4dae      	ldr	r5, [pc, #696]	@ (0x438dce24)
438dcb6c:	447d      	add	r5, pc
438dcb6e:	4628      	mov	r0, r5
438dcb70:	f0e8 efd4 	blx	0x439c5b1c
438dcb74:	4aac      	ldr	r2, [pc, #688]	@ (0x438dce28)
438dcb76:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcb7a:	447a      	add	r2, pc
438dcb7c:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcb80:	4630      	mov	r0, r6
438dcb82:	f0e5 f853 	bl	0x439c1c2c
438dcb86:	4557      	cmp	r7, sl
438dcb88:	4406      	add	r6, r0
438dcb8a:	d1ee      	bne.n	0x438dcb6a
438dcb8c:	4628      	mov	r0, r5
438dcb8e:	4fa7      	ldr	r7, [pc, #668]	@ (0x438dce2c)
438dcb90:	f0e8 efc4 	blx	0x439c5b1c
438dcb94:	4aa6      	ldr	r2, [pc, #664]	@ (0x438dce30)
438dcb96:	447f      	add	r7, pc
438dcb98:	f108 0aa2 	add.w	sl, r8, #162	@ 0xa2
438dcb9c:	447a      	add	r2, pc
438dcb9e:	377a      	adds	r7, #122	@ 0x7a
438dcba0:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcba4:	4630      	mov	r0, r6
438dcba6:	f0e5 f841 	bl	0x439c1c2c
438dcbaa:	1836      	adds	r6, r6, r0
438dcbac:	4da1      	ldr	r5, [pc, #644]	@ (0x438dce34)
438dcbae:	447d      	add	r5, pc
438dcbb0:	4628      	mov	r0, r5
438dcbb2:	f0e8 efb4 	blx	0x439c5b1c
438dcbb6:	4aa0      	ldr	r2, [pc, #640]	@ (0x438dce38)
438dcbb8:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcbbc:	447a      	add	r2, pc
438dcbbe:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcbc2:	4630      	mov	r0, r6
438dcbc4:	f0e5 f832 	bl	0x439c1c2c
438dcbc8:	4557      	cmp	r7, sl
438dcbca:	4406      	add	r6, r0
438dcbcc:	d1ee      	bne.n	0x438dcbac
438dcbce:	4628      	mov	r0, r5
438dcbd0:	4f9a      	ldr	r7, [pc, #616]	@ (0x438dce3c)
438dcbd2:	f0e8 efa4 	blx	0x439c5b1c
438dcbd6:	4a9a      	ldr	r2, [pc, #616]	@ (0x438dce40)
438dcbd8:	447f      	add	r7, pc
438dcbda:	f108 08ca 	add.w	r8, r8, #202	@ 0xca
438dcbde:	447a      	add	r2, pc
438dcbe0:	37a2      	adds	r7, #162	@ 0xa2
438dcbe2:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcbe6:	4630      	mov	r0, r6
438dcbe8:	f0e5 f820 	bl	0x439c1c2c
438dcbec:	1836      	adds	r6, r6, r0
438dcbee:	4d95      	ldr	r5, [pc, #596]	@ (0x438dce44)
438dcbf0:	447d      	add	r5, pc
438dcbf2:	4628      	mov	r0, r5
438dcbf4:	f0e8 ef92 	blx	0x439c5b1c
438dcbf8:	4a93      	ldr	r2, [pc, #588]	@ (0x438dce48)
438dcbfa:	f837 3b02 	ldrh.w	r3, [r7], #2
438dcbfe:	447a      	add	r2, pc
438dcc00:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcc04:	4630      	mov	r0, r6
438dcc06:	f0e5 f811 	bl	0x439c1c2c
438dcc0a:	4547      	cmp	r7, r8
438dcc0c:	4406      	add	r6, r0
438dcc0e:	d1ee      	bne.n	0x438dcbee
438dcc10:	4628      	mov	r0, r5
438dcc12:	4f8e      	ldr	r7, [pc, #568]	@ (0x438dce4c)
438dcc14:	f0e8 ef82 	blx	0x439c5b1c
438dcc18:	4a8d      	ldr	r2, [pc, #564]	@ (0x438dce50)
438dcc1a:	447f      	add	r7, pc
438dcc1c:	447a      	add	r2, pc
438dcc1e:	f5c0 6100 	rsb	r1, r0, #2048	@ 0x800
438dcc22:	4630      	mov	r0, r6
438dcc24:	f0e5 f802 	bl	0x439c1c2c
438dcc28:	1830      	adds	r0, r6, r0
438dcc2a:	6038      	str	r0, [r7, #0]
438dcc2c:	4628      	mov	r0, r5
438dcc2e:	f0e8 ef76 	blx	0x439c5b1c
438dcc32:	f7fc fbb3 	bl	0x438d939c
438dcc36:	4b87      	ldr	r3, [pc, #540]	@ (0x438dce54)
438dcc38:	603d      	str	r5, [r7, #0]
438dcc3a:	447b      	add	r3, pc
438dcc3c:	781a      	ldrb	r2, [r3, #0]
438dcc3e:	3201      	adds	r2, #1
438dcc40:	b2d2      	uxtb	r2, r2
438dcc42:	701a      	strb	r2, [r3, #0]
438dcc44:	2a1a      	cmp	r2, #26
438dcc46:	d808      	bhi.n	0x438dcc5a
438dcc48:	4b68      	ldr	r3, [pc, #416]	@ (0x438dcdec)
438dcc4a:	9e0d      	ldr	r6, [sp, #52]	@ 0x34
438dcc4c:	58f1      	ldr	r1, [r6, r3]
438dcc4e:	4b82      	ldr	r3, [pc, #520]	@ (0x438dce58)
438dcc50:	447b      	add	r3, pc
438dcc52:	f833 3022 	ldrh.w	r3, [r3, r2, lsl #2]
438dcc56:	800b      	strh	r3, [r1, #0]
438dcc58:	e015      	b.n	0x438dcc86
438dcc5a:	4b80      	ldr	r3, [pc, #512]	@ (0x438dce5c)
438dcc5c:	447b      	add	r3, pc
438dcc5e:	e724      	b.n	0x438dcaaa
438dcc60:	f7fc fb84 	bl	0x438d936c
438dcc64:	4a7e      	ldr	r2, [pc, #504]	@ (0x438dce60)
438dcc66:	2300      	movs	r3, #0
438dcc68:	9f0d      	ldr	r7, [sp, #52]	@ 0x34
438dcc6a:	447a      	add	r2, pc
438dcc6c:	6013      	str	r3, [r2, #0]
438dcc6e:	4a7d      	ldr	r2, [pc, #500]	@ (0x438dce64)
438dcc70:	447a      	add	r2, pc
438dcc72:	7013      	strb	r3, [r2, #0]
438dcc74:	4a5c      	ldr	r2, [pc, #368]	@ (0x438dcde8)
438dcc76:	58ba      	ldr	r2, [r7, r2]
438dcc78:	7013      	strb	r3, [r2, #0]
438dcc7a:	4a5c      	ldr	r2, [pc, #368]	@ (0x438dcdec)
438dcc7c:	58ba      	ldr	r2, [r7, r2]
438dcc7e:	8013      	strh	r3, [r2, #0]
438dcc80:	4a79      	ldr	r2, [pc, #484]	@ (0x438dce68)
438dcc82:	447a      	add	r2, pc
438dcc84:	7013      	strb	r3, [r2, #0]
438dcc86:	4b79      	ldr	r3, [pc, #484]	@ (0x438dce6c)
438dcc88:	447b      	add	r3, pc
438dcc8a:	781b      	ldrb	r3, [r3, #0]
438dcc8c:	bb1b      	cbnz	r3, 0x438dccd6
438dcc8e:	f899 3000 	ldrb.w	r3, [r9]
438dcc92:	3301      	adds	r3, #1
438dcc94:	e016      	b.n	0x438dccc4
438dcc96:	4b76      	ldr	r3, [pc, #472]	@ (0x438dce70)
438dcc98:	447b      	add	r3, pc
438dcc9a:	781a      	ldrb	r2, [r3, #0]
438dcc9c:	3201      	adds	r2, #1
438dcc9e:	b2d2      	uxtb	r2, r2
438dcca0:	701a      	strb	r2, [r3, #0]
438dcca2:	2a2a      	cmp	r2, #42	@ 0x2a
438dcca4:	d80d      	bhi.n	0x438dccc2
438dcca6:	980d      	ldr	r0, [sp, #52]	@ 0x34
438dcca8:	2101      	movs	r1, #1
438dccaa:	4b48      	ldr	r3, [pc, #288]	@ (0x438dcdcc)
438dccac:	58c3      	ldr	r3, [r0, r3]
438dccae:	7019      	strb	r1, [r3, #0]
438dccb0:	4b47      	ldr	r3, [pc, #284]	@ (0x438dcdd0)
438dccb2:	58c1      	ldr	r1, [r0, r3]
438dccb4:	4b6f      	ldr	r3, [pc, #444]	@ (0x438dce74)
438dccb6:	447b      	add	r3, pc
438dccb8:	f853 3032 	ldr.w	r3, [r3, r2, lsl #3]
438dccbc:	700b      	strb	r3, [r1, #0]
438dccbe:	2302      	movs	r3, #2
438dccc0:	e000      	b.n	0x438dccc4
438dccc2:	2304      	movs	r3, #4
438dccc4:	f889 3000 	strb.w	r3, [r9]
438dccc8:	e005      	b.n	0x438dccd6
438dccca:	4b6b      	ldr	r3, [pc, #428]	@ (0x438dce78)
438dcccc:	2200      	movs	r2, #0
438dccce:	f889 2000 	strb.w	r2, [r9]
438dccd2:	447b      	add	r3, pc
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
438dcdb0:	4f8b      	ldr	r7, [pc, #556]	@ (0x438dcfe0)
438dcdb2:	006c      	lsls	r4, r5, #1
438dcdb4:	e806 003e 			@ <UNDEFINED> instruction: 0xe806003e
438dcdb8:	e859 003e 			@ <UNDEFINED> instruction: 0xe859003e
438dcdbc:	75d4      	strb	r4, [r2, #23]
438dcdbe:	0000      	movs	r0, r0
438dcdc0:	4ed2      	ldr	r6, [pc, #840]	@ (0x438dd10c)
438dcdc2:	006c      	lsls	r4, r5, #1
438dcdc4:	2c74      	cmp	r4, #116	@ 0x74
438dcdc6:	0000      	movs	r0, r0
438dcdc8:	4e87      	ldr	r6, [pc, #540]	@ (0x438dcfe8)
438dcdca:	006c      	lsls	r4, r5, #1
438dcdcc:	799c      	ldrb	r4, [r3, #6]
438dcdce:	0000      	movs	r0, r0
438dcdd0:	51d0      	str	r0, [r2, r7]
438dcdd2:	0000      	movs	r0, r0
438dcdd4:	4e74      	ldr	r6, [pc, #464]	@ (0x438dcfa8)
438dcdd6:	006c      	lsls	r4, r5, #1
438dcdd8:	4e5a      	ldr	r6, [pc, #360]	@ (0x438dcf44)
438dcdda:	006c      	lsls	r4, r5, #1
438dcddc:	29c2      	cmp	r1, #194	@ 0xc2
438dcdde:	0062      	lsls	r2, r4, #1
438dcde0:	4e47      	ldr	r6, [pc, #284]	@ (0x438dcf00)
438dcde2:	006c      	lsls	r4, r5, #1
438dcde4:	4ebf      	ldr	r6, [pc, #764]	@ (0x438dd0e4)
438dcde6:	006c      	lsls	r4, r5, #1
438dcde8:	73fc      	strb	r4, [r7, #15]
438dcdea:	0000      	movs	r0, r0
438dcdec:	3030      	adds	r0, #48	@ 0x30
438dcdee:	0000      	movs	r0, r0
438dcdf0:	e781      	b.n	0x438dccf6
438dcdf2:	003e      	movs	r6, r7
438dcdf4:	4e12      	ldr	r6, [pc, #72]	@ (0x438dce40)
438dcdf6:	006c      	lsls	r4, r5, #1
438dcdf8:	4e81      	ldr	r6, [pc, #516]	@ (0x438dd000)
438dcdfa:	006c      	lsls	r4, r5, #1
438dcdfc:	2976      	cmp	r1, #118	@ 0x76
438dcdfe:	0062      	lsls	r2, r4, #1
438dce00:	e75c      	b.n	0x438dccbc
438dce02:	003e      	movs	r6, r7
438dce04:	4e55      	ldr	r6, [pc, #340]	@ (0x438dcf5c)
438dce06:	006c      	lsls	r4, r5, #1
438dce08:	0dc4      	lsrs	r4, r0, #23
438dce0a:	006a      	lsls	r2, r5, #1
438dce0c:	e516      	b.n	0x438dc83c
438dce0e:	003e      	movs	r6, r7
438dce10:	4c8b      	ldr	r4, [pc, #556]	@ (0x438dd040)
438dce12:	0038      	movs	r0, r7
438dce14:	4e0f      	ldr	r6, [pc, #60]	@ (0x438dce54)
438dce16:	006c      	lsls	r4, r5, #1
438dce18:	e4d4      	b.n	0x438dc7c4
438dce1a:	003e      	movs	r6, r7
438dce1c:	0d58      	lsrs	r0, r3, #21
438dce1e:	006a      	lsls	r2, r5, #1
438dce20:	4c4b      	ldr	r4, [pc, #300]	@ (0x438dcf50)
438dce22:	0038      	movs	r0, r7
438dce24:	4dcd      	ldr	r5, [pc, #820]	@ (0x438dd15c)
438dce26:	006c      	lsls	r4, r5, #1
438dce28:	e492      	b.n	0x438dc750
438dce2a:	003e      	movs	r6, r7
438dce2c:	0d16      	lsrs	r6, r2, #20
438dce2e:	006a      	lsls	r2, r5, #1
438dce30:	4c09      	ldr	r4, [pc, #36]	@ (0x438dce58)
438dce32:	0038      	movs	r0, r7
438dce34:	4d8b      	ldr	r5, [pc, #556]	@ (0x438dd064)
438dce36:	006c      	lsls	r4, r5, #1
438dce38:	e450      	b.n	0x438dc6dc
438dce3a:	003e      	movs	r6, r7
438dce3c:	0cd4      	lsrs	r4, r2, #19
438dce3e:	006a      	lsls	r2, r5, #1
438dce40:	4bc7      	ldr	r3, [pc, #796]	@ (0x438dd160)
438dce42:	0038      	movs	r0, r7
438dce44:	4d49      	ldr	r5, [pc, #292]	@ (0x438dcf6c)
438dce46:	006c      	lsls	r4, r5, #1
438dce48:	e40e      	b.n	0x438dc668
438dce4a:	003e      	movs	r6, r7
438dce4c:	281a      	cmp	r0, #26
438dce4e:	0062      	lsls	r2, r4, #1
438dce50:	4b89      	ldr	r3, [pc, #548]	@ (0x438dd078)
438dce52:	0038      	movs	r0, r7
438dce54:	4c7d      	ldr	r4, [pc, #500]	@ (0x438dd04c)
438dce56:	006c      	lsls	r4, r5, #1
438dce58:	1fd6      	subs	r6, r2, #7
438dce5a:	0034      	movs	r4, r6
438dce5c:	4c5a      	ldr	r4, [pc, #360]	@ (0x438dcfc8)
438dce5e:	006c      	lsls	r4, r5, #1
438dce60:	27ca      	movs	r7, #202	@ 0xca
438dce62:	0062      	lsls	r2, r4, #1
438dce64:	4c47      	ldr	r4, [pc, #284]	@ (0x438dcf84)
438dce66:	006c      	lsls	r4, r5, #1
438dce68:	4c34      	ldr	r4, [pc, #208]	@ (0x438dcf3c)
438dce6a:	006c      	lsls	r4, r5, #1
438dce6c:	4c2e      	ldr	r4, [pc, #184]	@ (0x438dcf28)
438dce6e:	006c      	lsls	r4, r5, #1
438dce70:	4c1d      	ldr	r4, [pc, #116]	@ (0x438dcee8)
438dce72:	006c      	lsls	r4, r5, #1
438dce74:	dbc6      	blt.n	0x438dce04
438dce76:	002e      	movs	r6, r5
438dce78:	4be3      	ldr	r3, [pc, #908]	@ (0x438dd208)
438dce7a:	006c      	lsls	r4, r5, #1
438dce7c:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
438dce80:	b087      	sub	sp, #28
438dce82:	4c8d      	ldr	r4, [pc, #564]	@ (0x438dd0b8)
438dce84:	4605      	mov	r5, r0
438dce86:	9305      	str	r3, [sp, #20]
438dce88:	4616      	mov	r6, r2
438dce8a:	f8d0 32f4 	ldr.w	r3, [r0, #756]	@ 0x2f4
438dce8e:	447c      	add	r4, pc
438dce90:	f890 b3ec 	ldrb.w	fp, [r0, #1004]	@ 0x3ec
438dce94:	b143      	cbz	r3, 0x438dcea8
438dce96:	2b01      	cmp	r3, #1
438dce98:	d009      	beq.n	0x438dceae
438dce9a:	2b02      	cmp	r3, #2
438dce9c:	bf0c      	ite	eq
438dce9e:	f04f 0a02 	moveq.w	sl, #2
438dcea2:	f04f 0a01 	movne.w	sl, #1
438dcea6:	e004      	b.n	0x438dceb2
438dcea8:	f04f 0a04 	mov.w	sl, #4
438dceac:	e001      	b.n	0x438dceb2
438dceae:	f04f 0a03 	mov.w	sl, #3
438dceb2:	f8b1 004c 	ldrh.w	r0, [r1, #76]	@ 0x4c
438dceb6:	f8b1 304e 	ldrh.w	r3, [r1, #78]	@ 0x4e
438dceba:	f8b1 c054 	ldrh.w	ip, [r1, #84]	@ 0x54
438dcebe:	f8b6 8004 	ldrh.w	r8, [r6, #4]
438dcec2:	f8b1 1056 	ldrh.w	r1, [r1, #86]	@ 0x56
438dcec6:	9002      	str	r0, [sp, #8]
438dcec8:	4640      	mov	r0, r8
438dceca:	9301      	str	r3, [sp, #4]
438dcecc:	f8cd c00c 	str.w	ip, [sp, #12]
438dced0:	9104      	str	r1, [sp, #16]
438dced2:	f8b6 9000 	ldrh.w	r9, [r6]
438dced6:	f752 ff97 	bl	0x4382fe08
438dceda:	2801      	cmp	r0, #1
438dcedc:	f000 80e9 	beq.w	0x438dd0b2
438dcee0:	4651      	mov	r1, sl
438dcee2:	f44f 7080 	mov.w	r0, #256	@ 0x100
438dcee6:	f482 ff3f 	bl	0x4355fd68
438dceea:	4651      	mov	r1, sl
438dceec:	b287      	uxth	r7, r0
438dceee:	fa4f f08b 	sxtb.w	r0, fp
438dcef2:	0200      	lsls	r0, r0, #8
438dcef4:	f482 ff38 	bl	0x4355fd68
438dcef8:	b282      	uxth	r2, r0
438dcefa:	b213      	sxth	r3, r2
438dcefc:	2b00      	cmp	r3, #0
438dcefe:	dd67      	ble.n	0x438dcfd0
438dcf00:	2300      	movs	r3, #0
438dcf02:	46c3      	mov	fp, r8
438dcf04:	46c4      	mov	ip, r8
438dcf06:	9601      	str	r6, [sp, #4]
438dcf08:	46a0      	mov	r8, r4
438dcf0a:	462e      	mov	r6, r5
438dcf0c:	46ca      	mov	sl, r9
438dcf0e:	4615      	mov	r5, r2
438dcf10:	461c      	mov	r4, r3
438dcf12:	4658      	mov	r0, fp
438dcf14:	f8cd c000 	str.w	ip, [sp]
438dcf18:	f752 ff76 	bl	0x4382fe08
438dcf1c:	f8dd c000 	ldr.w	ip, [sp]
438dcf20:	2801      	cmp	r0, #1
438dcf22:	d109      	bne.n	0x438dcf38
438dcf24:	19e4      	adds	r4, r4, r7
438dcf26:	f896 10a3 	ldrb.w	r1, [r6, #163]	@ 0xa3
438dcf2a:	b2a4      	uxth	r4, r4
438dcf2c:	b981      	cbnz	r1, 0x438dcf50
438dcf2e:	4863      	ldr	r0, [pc, #396]	@ (0x438dd0bc)
438dcf30:	f858 0000 	ldr.w	r0, [r8, r0]
438dcf34:	7001      	strb	r1, [r0, #0]
438dcf36:	e00b      	b.n	0x438dcf50
438dcf38:	b2b9      	uxth	r1, r7
438dcf3a:	4638      	mov	r0, r7
438dcf3c:	448b      	add	fp, r1
438dcf3e:	ebc1 0a0a 	rsb	sl, r1, sl
438dcf42:	190c      	adds	r4, r1, r4
438dcf44:	fa1f fb8b 	uxth.w	fp, fp
438dcf48:	fa1f fa8a 	uxth.w	sl, sl
438dcf4c:	b2a4      	uxth	r4, r4
438dcf4e:	e001      	b.n	0x438dcf54
438dcf50:	f44f 6b30 	mov.w	fp, #2816	@ 0xb00
438dcf54:	9904      	ldr	r1, [sp, #16]
438dcf56:	9b02      	ldr	r3, [sp, #8]
438dcf58:	458b      	cmp	fp, r1
438dcf5a:	bf86      	itte	hi
438dcf5c:	ebc1 000b 	rsbhi	r0, r1, fp
438dcf60:	b280      	uxthhi	r0, r0
438dcf62:	2000      	movls	r0, #0
438dcf64:	459a      	cmp	sl, r3
438dcf66:	bf3a      	itte	cc
438dcf68:	ebca 0103 	rsbcc	r1, sl, r3
438dcf6c:	b289      	uxthcc	r1, r1
438dcf6e:	2100      	movcs	r1, #0
438dcf70:	b908      	cbnz	r0, 0x438dcf76
438dcf72:	b1b9      	cbz	r1, 0x438dcfa4
438dcf74:	e008      	b.n	0x438dcf88
438dcf76:	4635      	mov	r5, r6
438dcf78:	4644      	mov	r4, r8
438dcf7a:	9e01      	ldr	r6, [sp, #4]
438dcf7c:	46e0      	mov	r8, ip
438dcf7e:	4288      	cmp	r0, r1
438dcf80:	bf2c      	ite	cs
438dcf82:	4603      	movcs	r3, r0
438dcf84:	460b      	movcc	r3, r1
438dcf86:	e004      	b.n	0x438dcf92
438dcf88:	4635      	mov	r5, r6
438dcf8a:	9e01      	ldr	r6, [sp, #4]
438dcf8c:	4644      	mov	r4, r8
438dcf8e:	460b      	mov	r3, r1
438dcf90:	46e0      	mov	r8, ip
438dcf92:	ebc3 0b0b 	rsb	fp, r3, fp
438dcf96:	4288      	cmp	r0, r1
438dcf98:	bf2c      	ite	cs
438dcf9a:	4482      	addcs	sl, r0
438dcf9c:	448a      	addcc	sl, r1
438dcf9e:	fa1f fb8b 	uxth.w	fp, fp
438dcfa2:	e04a      	b.n	0x438dd03a
438dcfa4:	b229      	sxth	r1, r5
438dcfa6:	b220      	sxth	r0, r4
438dcfa8:	4281      	cmp	r1, r0
438dcfaa:	da0a      	bge.n	0x438dcfc2
438dcfac:	b2bf      	uxth	r7, r7
438dcfae:	4635      	mov	r5, r6
438dcfb0:	ebc7 0b0b 	rsb	fp, r7, fp
438dcfb4:	4644      	mov	r4, r8
438dcfb6:	9e01      	ldr	r6, [sp, #4]
438dcfb8:	46e0      	mov	r8, ip
438dcfba:	fa1f fb8b 	uxth.w	fp, fp
438dcfbe:	44ba      	add	sl, r7
438dcfc0:	e03b      	b.n	0x438dd03a
438dcfc2:	4288      	cmp	r0, r1
438dcfc4:	dba5      	blt.n	0x438dcf12
438dcfc6:	4635      	mov	r5, r6
438dcfc8:	4644      	mov	r4, r8
438dcfca:	9e01      	ldr	r6, [sp, #4]
438dcfcc:	46e0      	mov	r8, ip
438dcfce:	e04c      	b.n	0x438dd06a
438dcfd0:	2a00      	cmp	r2, #0
438dcfd2:	d06e      	beq.n	0x438dd0b2
438dcfd4:	b2bb      	uxth	r3, r7
438dcfd6:	eb07 0a09 	add.w	sl, r7, r9
438dcfda:	4259      	negs	r1, r3
438dcfdc:	427f      	negs	r7, r7
438dcfde:	fa1f fa8a 	uxth.w	sl, sl
438dcfe2:	b289      	uxth	r1, r1
438dcfe4:	b2bf      	uxth	r7, r7
438dcfe6:	9102      	str	r1, [sp, #8]
438dcfe8:	e000      	b.n	0x438dcfec
438dcfea:	46e2      	mov	sl, ip
438dcfec:	eb07 0b08 	add.w	fp, r7, r8
438dcff0:	9803      	ldr	r0, [sp, #12]
438dcff2:	fa1f fb8b 	uxth.w	fp, fp
438dcff6:	4583      	cmp	fp, r0
438dcff8:	d206      	bcs.n	0x438dd008
438dcffa:	ebc9 0000 	rsb	r0, r9, r0
438dcffe:	ebc8  	rsb	r0, r8, r0
