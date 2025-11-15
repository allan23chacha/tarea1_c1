
obj/productos.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <cargar_productos>:
   0:	f3 0f 1e fa          	endbr64 
   4:	55                   	push   %rbp
   5:	48 89 e5             	mov    %rsp,%rbp
   8:	53                   	push   %rbx
   9:	48 81 ec 68 02 00 00 	sub    $0x268,%rsp
  10:	48 89 bd 98 fd ff ff 	mov    %rdi,-0x268(%rbp)
  17:	48 89 b5 90 fd ff ff 	mov    %rsi,-0x270(%rbp)
  1e:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  25:	00 00 
  27:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
  2b:	31 c0                	xor    %eax,%eax
  2d:	48 8b 85 98 fd ff ff 	mov    -0x268(%rbp),%rax
  34:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 3b <cargar_productos+0x3b>
  3b:	48 89 d6             	mov    %rdx,%rsi
  3e:	48 89 c7             	mov    %rax,%rdi
  41:	e8 00 00 00 00       	call   46 <cargar_productos+0x46>
  46:	48 89 85 b0 fd ff ff 	mov    %rax,-0x250(%rbp)
  4d:	48 83 bd b0 fd ff ff 	cmpq   $0x0,-0x250(%rbp)
  54:	00 
  55:	75 17                	jne    6e <cargar_productos+0x6e>
  57:	48 8b 85 90 fd ff ff 	mov    -0x270(%rbp),%rax
  5e:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  64:	b8 00 00 00 00       	mov    $0x0,%eax
  69:	e9 7d 03 00 00       	jmp    3eb <cargar_productos+0x3eb>
  6e:	48 c7 85 a8 fd ff ff 	movq   $0x0,-0x258(%rbp)
  75:	00 00 00 00 
  79:	c7 85 a4 fd ff ff 00 	movl   $0x0,-0x25c(%rbp)
  80:	00 00 00 
  83:	e9 1a 03 00 00       	jmp    3a2 <cargar_productos+0x3a2>
  88:	48 8d 85 e0 fd ff ff 	lea    -0x220(%rbp),%rax
  8f:	be 0a 00 00 00       	mov    $0xa,%esi
  94:	48 89 c7             	mov    %rax,%rdi
  97:	e8 00 00 00 00       	call   9c <cargar_productos+0x9c>
  9c:	48 85 c0             	test   %rax,%rax
  9f:	74 17                	je     b8 <cargar_productos+0xb8>
  a1:	48 8d 85 e0 fd ff ff 	lea    -0x220(%rbp),%rax
  a8:	be 0a 00 00 00       	mov    $0xa,%esi
  ad:	48 89 c7             	mov    %rax,%rdi
  b0:	e8 00 00 00 00       	call   b5 <cargar_productos+0xb5>
  b5:	c6 00 00             	movb   $0x0,(%rax)
  b8:	48 8d 85 e0 fd ff ff 	lea    -0x220(%rbp),%rax
  bf:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # c6 <cargar_productos+0xc6>
  c6:	48 89 d6             	mov    %rdx,%rsi
  c9:	48 89 c7             	mov    %rax,%rdi
  cc:	e8 00 00 00 00       	call   d1 <cargar_productos+0xd1>
  d1:	48 89 85 b8 fd ff ff 	mov    %rax,-0x248(%rbp)
  d8:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # df <cargar_productos+0xdf>
  df:	48 89 c6             	mov    %rax,%rsi
  e2:	bf 00 00 00 00       	mov    $0x0,%edi
  e7:	e8 00 00 00 00       	call   ec <cargar_productos+0xec>
  ec:	48 89 85 c0 fd ff ff 	mov    %rax,-0x240(%rbp)
  f3:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # fa <cargar_productos+0xfa>
  fa:	48 89 c6             	mov    %rax,%rsi
  fd:	bf 00 00 00 00       	mov    $0x0,%edi
 102:	e8 00 00 00 00       	call   107 <cargar_productos+0x107>
 107:	48 89 85 c8 fd ff ff 	mov    %rax,-0x238(%rbp)
 10e:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 115 <cargar_productos+0x115>
 115:	48 89 c6             	mov    %rax,%rsi
 118:	bf 00 00 00 00       	mov    $0x0,%edi
 11d:	e8 00 00 00 00       	call   122 <cargar_productos+0x122>
 122:	48 89 85 d0 fd ff ff 	mov    %rax,-0x230(%rbp)
 129:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 130 <cargar_productos+0x130>
 130:	48 89 c6             	mov    %rax,%rsi
 133:	bf 00 00 00 00       	mov    $0x0,%edi
 138:	e8 00 00 00 00       	call   13d <cargar_productos+0x13d>
 13d:	48 89 85 d8 fd ff ff 	mov    %rax,-0x228(%rbp)
 144:	48 83 bd b8 fd ff ff 	cmpq   $0x0,-0x248(%rbp)
 14b:	00 
 14c:	0f 84 50 02 00 00    	je     3a2 <cargar_productos+0x3a2>
 152:	48 83 bd c0 fd ff ff 	cmpq   $0x0,-0x240(%rbp)
 159:	00 
 15a:	0f 84 42 02 00 00    	je     3a2 <cargar_productos+0x3a2>
 160:	48 83 bd c8 fd ff ff 	cmpq   $0x0,-0x238(%rbp)
 167:	00 
 168:	0f 84 34 02 00 00    	je     3a2 <cargar_productos+0x3a2>
 16e:	48 83 bd d0 fd ff ff 	cmpq   $0x0,-0x230(%rbp)
 175:	00 
 176:	0f 84 26 02 00 00    	je     3a2 <cargar_productos+0x3a2>
 17c:	48 83 bd d8 fd ff ff 	cmpq   $0x0,-0x228(%rbp)
 183:	00 
 184:	75 05                	jne    18b <cargar_productos+0x18b>
 186:	e9 17 02 00 00       	jmp    3a2 <cargar_productos+0x3a2>
 18b:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 191:	83 c0 01             	add    $0x1,%eax
 194:	48 63 d0             	movslq %eax,%rdx
 197:	48 89 d0             	mov    %rdx,%rax
 19a:	48 01 c0             	add    %rax,%rax
 19d:	48 01 d0             	add    %rdx,%rax
 1a0:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 1a7:	00 
 1a8:	48 01 d0             	add    %rdx,%rax
 1ab:	48 c1 e0 03          	shl    $0x3,%rax
 1af:	48 89 c2             	mov    %rax,%rdx
 1b2:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 1b9:	48 89 d6             	mov    %rdx,%rsi
 1bc:	48 89 c7             	mov    %rax,%rdi
 1bf:	e8 00 00 00 00       	call   1c4 <cargar_productos+0x1c4>
 1c4:	48 89 85 a8 fd ff ff 	mov    %rax,-0x258(%rbp)
 1cb:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 1d1:	48 63 d0             	movslq %eax,%rdx
 1d4:	48 89 d0             	mov    %rdx,%rax
 1d7:	48 01 c0             	add    %rax,%rax
 1da:	48 01 d0             	add    %rdx,%rax
 1dd:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 1e4:	00 
 1e5:	48 01 d0             	add    %rdx,%rax
 1e8:	48 c1 e0 03          	shl    $0x3,%rax
 1ec:	48 89 c2             	mov    %rax,%rdx
 1ef:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 1f6:	48 01 d0             	add    %rdx,%rax
 1f9:	48 89 c1             	mov    %rax,%rcx
 1fc:	48 8b 85 b8 fd ff ff 	mov    -0x248(%rbp),%rax
 203:	ba 3f 00 00 00       	mov    $0x3f,%edx
 208:	48 89 c6             	mov    %rax,%rsi
 20b:	48 89 cf             	mov    %rcx,%rdi
 20e:	e8 00 00 00 00       	call   213 <cargar_productos+0x213>
 213:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 219:	48 63 d0             	movslq %eax,%rdx
 21c:	48 89 d0             	mov    %rdx,%rax
 21f:	48 01 c0             	add    %rax,%rax
 222:	48 01 d0             	add    %rdx,%rax
 225:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 22c:	00 
 22d:	48 01 d0             	add    %rdx,%rax
 230:	48 c1 e0 03          	shl    $0x3,%rax
 234:	48 89 c2             	mov    %rax,%rdx
 237:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 23e:	48 01 d0             	add    %rdx,%rax
 241:	c6 40 3f 00          	movb   $0x0,0x3f(%rax)
 245:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 24b:	48 63 d0             	movslq %eax,%rdx
 24e:	48 89 d0             	mov    %rdx,%rax
 251:	48 01 c0             	add    %rax,%rax
 254:	48 01 d0             	add    %rdx,%rax
 257:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 25e:	00 
 25f:	48 01 d0             	add    %rdx,%rax
 262:	48 c1 e0 03          	shl    $0x3,%rax
 266:	48 89 c2             	mov    %rax,%rdx
 269:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 270:	48 01 d0             	add    %rdx,%rax
 273:	48 8d 48 40          	lea    0x40(%rax),%rcx
 277:	48 8b 85 c0 fd ff ff 	mov    -0x240(%rbp),%rax
 27e:	ba 7f 00 00 00       	mov    $0x7f,%edx
 283:	48 89 c6             	mov    %rax,%rsi
 286:	48 89 cf             	mov    %rcx,%rdi
 289:	e8 00 00 00 00       	call   28e <cargar_productos+0x28e>
 28e:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 294:	48 63 d0             	movslq %eax,%rdx
 297:	48 89 d0             	mov    %rdx,%rax
 29a:	48 01 c0             	add    %rax,%rax
 29d:	48 01 d0             	add    %rdx,%rax
 2a0:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 2a7:	00 
 2a8:	48 01 d0             	add    %rdx,%rax
 2ab:	48 c1 e0 03          	shl    $0x3,%rax
 2af:	48 89 c2             	mov    %rax,%rdx
 2b2:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 2b9:	48 01 d0             	add    %rdx,%rax
 2bc:	c6 80 bf 00 00 00 00 	movb   $0x0,0xbf(%rax)
 2c3:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 2c9:	48 63 d0             	movslq %eax,%rdx
 2cc:	48 89 d0             	mov    %rdx,%rax
 2cf:	48 01 c0             	add    %rax,%rax
 2d2:	48 01 d0             	add    %rdx,%rax
 2d5:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 2dc:	00 
 2dd:	48 01 d0             	add    %rdx,%rax
 2e0:	48 c1 e0 03          	shl    $0x3,%rax
 2e4:	48 89 c2             	mov    %rax,%rdx
 2e7:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 2ee:	48 8d 1c 02          	lea    (%rdx,%rax,1),%rbx
 2f2:	48 8b 85 c8 fd ff ff 	mov    -0x238(%rbp),%rax
 2f9:	48 89 c7             	mov    %rax,%rdi
 2fc:	e8 00 00 00 00       	call   301 <cargar_productos+0x301>
 301:	89 83 c0 00 00 00    	mov    %eax,0xc0(%rbx)
 307:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 30d:	48 63 d0             	movslq %eax,%rdx
 310:	48 89 d0             	mov    %rdx,%rax
 313:	48 01 c0             	add    %rax,%rax
 316:	48 01 d0             	add    %rdx,%rax
 319:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 320:	00 
 321:	48 01 d0             	add    %rdx,%rax
 324:	48 c1 e0 03          	shl    $0x3,%rax
 328:	48 89 c2             	mov    %rax,%rdx
 32b:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 332:	48 8d 1c 02          	lea    (%rdx,%rax,1),%rbx
 336:	48 8b 85 d0 fd ff ff 	mov    -0x230(%rbp),%rax
 33d:	48 89 c7             	mov    %rax,%rdi
 340:	e8 00 00 00 00       	call   345 <cargar_productos+0x345>
 345:	66 48 0f 7e c0       	movq   %xmm0,%rax
 34a:	48 89 83 c8 00 00 00 	mov    %rax,0xc8(%rbx)
 351:	8b 85 a4 fd ff ff    	mov    -0x25c(%rbp),%eax
 357:	48 63 d0             	movslq %eax,%rdx
 35a:	48 89 d0             	mov    %rdx,%rax
 35d:	48 01 c0             	add    %rax,%rax
 360:	48 01 d0             	add    %rdx,%rax
 363:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 36a:	00 
 36b:	48 01 d0             	add    %rdx,%rax
 36e:	48 c1 e0 03          	shl    $0x3,%rax
 372:	48 89 c2             	mov    %rax,%rdx
 375:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 37c:	48 8d 1c 02          	lea    (%rdx,%rax,1),%rbx
 380:	48 8b 85 d8 fd ff ff 	mov    -0x228(%rbp),%rax
 387:	48 89 c7             	mov    %rax,%rdi
 38a:	e8 00 00 00 00       	call   38f <cargar_productos+0x38f>
 38f:	66 48 0f 7e c0       	movq   %xmm0,%rax
 394:	48 89 83 d0 00 00 00 	mov    %rax,0xd0(%rbx)
 39b:	83 85 a4 fd ff ff 01 	addl   $0x1,-0x25c(%rbp)
 3a2:	48 8b 95 b0 fd ff ff 	mov    -0x250(%rbp),%rdx
 3a9:	48 8d 85 e0 fd ff ff 	lea    -0x220(%rbp),%rax
 3b0:	be 00 02 00 00       	mov    $0x200,%esi
 3b5:	48 89 c7             	mov    %rax,%rdi
 3b8:	e8 00 00 00 00       	call   3bd <cargar_productos+0x3bd>
 3bd:	48 85 c0             	test   %rax,%rax
 3c0:	0f 85 c2 fc ff ff    	jne    88 <cargar_productos+0x88>
 3c6:	48 8b 85 b0 fd ff ff 	mov    -0x250(%rbp),%rax
 3cd:	48 89 c7             	mov    %rax,%rdi
 3d0:	e8 00 00 00 00       	call   3d5 <cargar_productos+0x3d5>
 3d5:	48 8b 85 90 fd ff ff 	mov    -0x270(%rbp),%rax
 3dc:	8b 95 a4 fd ff ff    	mov    -0x25c(%rbp),%edx
 3e2:	89 10                	mov    %edx,(%rax)
 3e4:	48 8b 85 a8 fd ff ff 	mov    -0x258(%rbp),%rax
 3eb:	48 8b 55 e8          	mov    -0x18(%rbp),%rdx
 3ef:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 3f6:	00 00 
 3f8:	74 05                	je     3ff <cargar_productos+0x3ff>
 3fa:	e8 00 00 00 00       	call   3ff <cargar_productos+0x3ff>
 3ff:	48 8b 5d f8          	mov    -0x8(%rbp),%rbx
 403:	c9                   	leave  
 404:	c3                   	ret    

0000000000000405 <guardar_productos>:
 405:	f3 0f 1e fa          	endbr64 
 409:	55                   	push   %rbp
 40a:	48 89 e5             	mov    %rsp,%rbp
 40d:	48 83 ec 30          	sub    $0x30,%rsp
 411:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 415:	48 89 75 e0          	mov    %rsi,-0x20(%rbp)
 419:	89 55 dc             	mov    %edx,-0x24(%rbp)
 41c:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 420:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 427 <guardar_productos+0x22>
 427:	48 89 d6             	mov    %rdx,%rsi
 42a:	48 89 c7             	mov    %rax,%rdi
 42d:	e8 00 00 00 00       	call   432 <guardar_productos+0x2d>
 432:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 436:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
 43b:	75 14                	jne    451 <guardar_productos+0x4c>
 43d:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 444 <guardar_productos+0x3f>
 444:	48 89 c7             	mov    %rax,%rdi
 447:	e8 00 00 00 00       	call   44c <guardar_productos+0x47>
 44c:	e9 33 01 00 00       	jmp    584 <guardar_productos+0x17f>
 451:	c7 45 f4 00 00 00 00 	movl   $0x0,-0xc(%rbp)
 458:	e9 0f 01 00 00       	jmp    56c <guardar_productos+0x167>
 45d:	8b 45 f4             	mov    -0xc(%rbp),%eax
 460:	48 63 d0             	movslq %eax,%rdx
 463:	48 89 d0             	mov    %rdx,%rax
 466:	48 01 c0             	add    %rax,%rax
 469:	48 01 d0             	add    %rdx,%rax
 46c:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 473:	00 
 474:	48 01 d0             	add    %rdx,%rax
 477:	48 c1 e0 03          	shl    $0x3,%rax
 47b:	48 89 c2             	mov    %rax,%rdx
 47e:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 482:	48 01 d0             	add    %rdx,%rax
 485:	f2 0f 10 80 d0 00 00 	movsd  0xd0(%rax),%xmm0
 48c:	00 
 48d:	8b 45 f4             	mov    -0xc(%rbp),%eax
 490:	48 63 d0             	movslq %eax,%rdx
 493:	48 89 d0             	mov    %rdx,%rax
 496:	48 01 c0             	add    %rax,%rax
 499:	48 01 d0             	add    %rdx,%rax
 49c:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 4a3:	00 
 4a4:	48 01 d0             	add    %rdx,%rax
 4a7:	48 c1 e0 03          	shl    $0x3,%rax
 4ab:	48 89 c2             	mov    %rax,%rdx
 4ae:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4b2:	48 01 d0             	add    %rdx,%rax
 4b5:	48 8b 90 c8 00 00 00 	mov    0xc8(%rax),%rdx
 4bc:	8b 45 f4             	mov    -0xc(%rbp),%eax
 4bf:	48 63 c8             	movslq %eax,%rcx
 4c2:	48 89 c8             	mov    %rcx,%rax
 4c5:	48 01 c0             	add    %rax,%rax
 4c8:	48 01 c8             	add    %rcx,%rax
 4cb:	48 8d 0c c5 00 00 00 	lea    0x0(,%rax,8),%rcx
 4d2:	00 
 4d3:	48 01 c8             	add    %rcx,%rax
 4d6:	48 c1 e0 03          	shl    $0x3,%rax
 4da:	48 89 c1             	mov    %rax,%rcx
 4dd:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 4e1:	48 01 c8             	add    %rcx,%rax
 4e4:	8b b8 c0 00 00 00    	mov    0xc0(%rax),%edi
 4ea:	8b 45 f4             	mov    -0xc(%rbp),%eax
 4ed:	48 63 c8             	movslq %eax,%rcx
 4f0:	48 89 c8             	mov    %rcx,%rax
 4f3:	48 01 c0             	add    %rax,%rax
 4f6:	48 01 c8             	add    %rcx,%rax
 4f9:	48 8d 0c c5 00 00 00 	lea    0x0(,%rax,8),%rcx
 500:	00 
 501:	48 01 c8             	add    %rcx,%rax
 504:	48 c1 e0 03          	shl    $0x3,%rax
 508:	48 89 c1             	mov    %rax,%rcx
 50b:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 50f:	48 01 c8             	add    %rcx,%rax
 512:	48 8d 48 40          	lea    0x40(%rax),%rcx
 516:	8b 45 f4             	mov    -0xc(%rbp),%eax
 519:	48 63 f0             	movslq %eax,%rsi
 51c:	48 89 f0             	mov    %rsi,%rax
 51f:	48 01 c0             	add    %rax,%rax
 522:	48 01 f0             	add    %rsi,%rax
 525:	48 8d 34 c5 00 00 00 	lea    0x0(,%rax,8),%rsi
 52c:	00 
 52d:	48 01 f0             	add    %rsi,%rax
 530:	48 c1 e0 03          	shl    $0x3,%rax
 534:	48 89 c6             	mov    %rax,%rsi
 537:	48 8b 45 e0          	mov    -0x20(%rbp),%rax
 53b:	48 01 f0             	add    %rsi,%rax
 53e:	48 89 c6             	mov    %rax,%rsi
 541:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 545:	66 0f 28 c8          	movapd %xmm0,%xmm1
 549:	66 48 0f 6e c2       	movq   %rdx,%xmm0
 54e:	41 89 f8             	mov    %edi,%r8d
 551:	48 89 f2             	mov    %rsi,%rdx
 554:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # 55b <guardar_productos+0x156>
 55b:	48 89 c7             	mov    %rax,%rdi
 55e:	b8 02 00 00 00       	mov    $0x2,%eax
 563:	e8 00 00 00 00       	call   568 <guardar_productos+0x163>
 568:	83 45 f4 01          	addl   $0x1,-0xc(%rbp)
 56c:	8b 45 f4             	mov    -0xc(%rbp),%eax
 56f:	3b 45 dc             	cmp    -0x24(%rbp),%eax
 572:	0f 8c e5 fe ff ff    	jl     45d <guardar_productos+0x58>
 578:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 57c:	48 89 c7             	mov    %rax,%rdi
 57f:	e8 00 00 00 00       	call   584 <guardar_productos+0x17f>
 584:	c9                   	leave  
 585:	c3                   	ret    

0000000000000586 <buscar_producto_por_codigo>:
 586:	f3 0f 1e fa          	endbr64 
 58a:	55                   	push   %rbp
 58b:	48 89 e5             	mov    %rsp,%rbp
 58e:	48 83 ec 30          	sub    $0x30,%rsp
 592:	48 89 7d e8          	mov    %rdi,-0x18(%rbp)
 596:	89 75 e4             	mov    %esi,-0x1c(%rbp)
 599:	48 89 55 d8          	mov    %rdx,-0x28(%rbp)
 59d:	c7 45 fc 00 00 00 00 	movl   $0x0,-0x4(%rbp)
 5a4:	eb 6c                	jmp    612 <buscar_producto_por_codigo+0x8c>
 5a6:	8b 45 fc             	mov    -0x4(%rbp),%eax
 5a9:	48 63 d0             	movslq %eax,%rdx
 5ac:	48 89 d0             	mov    %rdx,%rax
 5af:	48 01 c0             	add    %rax,%rax
 5b2:	48 01 d0             	add    %rdx,%rax
 5b5:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 5bc:	00 
 5bd:	48 01 d0             	add    %rdx,%rax
 5c0:	48 c1 e0 03          	shl    $0x3,%rax
 5c4:	48 89 c2             	mov    %rax,%rdx
 5c7:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 5cb:	48 01 d0             	add    %rdx,%rax
 5ce:	48 89 c2             	mov    %rax,%rdx
 5d1:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 5d5:	48 89 c6             	mov    %rax,%rsi
 5d8:	48 89 d7             	mov    %rdx,%rdi
 5db:	e8 00 00 00 00       	call   5e0 <buscar_producto_por_codigo+0x5a>
 5e0:	85 c0                	test   %eax,%eax
 5e2:	75 2a                	jne    60e <buscar_producto_por_codigo+0x88>
 5e4:	8b 45 fc             	mov    -0x4(%rbp),%eax
 5e7:	48 63 d0             	movslq %eax,%rdx
 5ea:	48 89 d0             	mov    %rdx,%rax
 5ed:	48 01 c0             	add    %rax,%rax
 5f0:	48 01 d0             	add    %rdx,%rax
 5f3:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 5fa:	00 
 5fb:	48 01 d0             	add    %rdx,%rax
 5fe:	48 c1 e0 03          	shl    $0x3,%rax
 602:	48 89 c2             	mov    %rax,%rdx
 605:	48 8b 45 e8          	mov    -0x18(%rbp),%rax
 609:	48 01 d0             	add    %rdx,%rax
 60c:	eb 11                	jmp    61f <buscar_producto_por_codigo+0x99>
 60e:	83 45 fc 01          	addl   $0x1,-0x4(%rbp)
 612:	8b 45 fc             	mov    -0x4(%rbp),%eax
 615:	3b 45 e4             	cmp    -0x1c(%rbp),%eax
 618:	7c 8c                	jl     5a6 <buscar_producto_por_codigo+0x20>
 61a:	b8 00 00 00 00       	mov    $0x0,%eax
 61f:	c9                   	leave  
 620:	c3                   	ret    

0000000000000621 <liberar_productos>:
 621:	f3 0f 1e fa          	endbr64 
 625:	55                   	push   %rbp
 626:	48 89 e5             	mov    %rsp,%rbp
 629:	48 83 ec 10          	sub    $0x10,%rsp
 62d:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 631:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
 636:	74 0c                	je     644 <liberar_productos+0x23>
 638:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 63c:	48 89 c7             	mov    %rax,%rdi
 63f:	e8 00 00 00 00       	call   644 <liberar_productos+0x23>
 644:	90                   	nop
 645:	c9                   	leave  
 646:	c3                   	ret    
