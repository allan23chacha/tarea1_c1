
obj/usuarios.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <cargar_usuarios>:
   0:	f3 0f 1e fa          	endbr64 
   4:	55                   	push   %rbp
   5:	48 89 e5             	mov    %rsp,%rbp
   8:	48 81 ec 50 01 00 00 	sub    $0x150,%rsp
   f:	48 89 bd b8 fe ff ff 	mov    %rdi,-0x148(%rbp)
  16:	48 89 b5 b0 fe ff ff 	mov    %rsi,-0x150(%rbp)
  1d:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  24:	00 00 
  26:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  2a:	31 c0                	xor    %eax,%eax
  2c:	48 8b 85 b8 fe ff ff 	mov    -0x148(%rbp),%rax
  33:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 3a <cargar_usuarios+0x3a>
  3a:	48 89 d6             	mov    %rdx,%rsi
  3d:	48 89 c7             	mov    %rax,%rdi
  40:	e8 00 00 00 00       	call   45 <cargar_usuarios+0x45>
  45:	48 89 85 d0 fe ff ff 	mov    %rax,-0x130(%rbp)
  4c:	48 83 bd d0 fe ff ff 	cmpq   $0x0,-0x130(%rbp)
  53:	00 
  54:	75 17                	jne    6d <cargar_usuarios+0x6d>
  56:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
  5d:	c7 00 00 00 00 00    	movl   $0x0,(%rax)
  63:	b8 00 00 00 00       	mov    $0x0,%eax
  68:	e9 53 02 00 00       	jmp    2c0 <cargar_usuarios+0x2c0>
  6d:	48 c7 85 c8 fe ff ff 	movq   $0x0,-0x138(%rbp)
  74:	00 00 00 00 
  78:	c7 85 c4 fe ff ff 00 	movl   $0x0,-0x13c(%rbp)
  7f:	00 00 00 
  82:	e9 f0 01 00 00       	jmp    277 <cargar_usuarios+0x277>
  87:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
  8e:	be 0a 00 00 00       	mov    $0xa,%esi
  93:	48 89 c7             	mov    %rax,%rdi
  96:	e8 00 00 00 00       	call   9b <cargar_usuarios+0x9b>
  9b:	48 85 c0             	test   %rax,%rax
  9e:	74 17                	je     b7 <cargar_usuarios+0xb7>
  a0:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
  a7:	be 0a 00 00 00       	mov    $0xa,%esi
  ac:	48 89 c7             	mov    %rax,%rdi
  af:	e8 00 00 00 00       	call   b4 <cargar_usuarios+0xb4>
  b4:	c6 00 00             	movb   $0x0,(%rax)
  b7:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
  be:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # c5 <cargar_usuarios+0xc5>
  c5:	48 89 d6             	mov    %rdx,%rsi
  c8:	48 89 c7             	mov    %rax,%rdi
  cb:	e8 00 00 00 00       	call   d0 <cargar_usuarios+0xd0>
  d0:	48 89 85 d8 fe ff ff 	mov    %rax,-0x128(%rbp)
  d7:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # de <cargar_usuarios+0xde>
  de:	48 89 c6             	mov    %rax,%rsi
  e1:	bf 00 00 00 00       	mov    $0x0,%edi
  e6:	e8 00 00 00 00       	call   eb <cargar_usuarios+0xeb>
  eb:	48 89 85 e0 fe ff ff 	mov    %rax,-0x120(%rbp)
  f2:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # f9 <cargar_usuarios+0xf9>
  f9:	48 89 c6             	mov    %rax,%rsi
  fc:	bf 00 00 00 00       	mov    $0x0,%edi
 101:	e8 00 00 00 00       	call   106 <cargar_usuarios+0x106>
 106:	48 89 85 e8 fe ff ff 	mov    %rax,-0x118(%rbp)
 10d:	48 83 bd d8 fe ff ff 	cmpq   $0x0,-0x128(%rbp)
 114:	00 
 115:	0f 84 5c 01 00 00    	je     277 <cargar_usuarios+0x277>
 11b:	48 83 bd e0 fe ff ff 	cmpq   $0x0,-0x120(%rbp)
 122:	00 
 123:	75 05                	jne    12a <cargar_usuarios+0x12a>
 125:	e9 4d 01 00 00       	jmp    277 <cargar_usuarios+0x277>
 12a:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 130:	83 c0 01             	add    $0x1,%eax
 133:	48 98                	cltq   
 135:	48 c1 e0 07          	shl    $0x7,%rax
 139:	48 89 c2             	mov    %rax,%rdx
 13c:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 143:	48 89 d6             	mov    %rdx,%rsi
 146:	48 89 c7             	mov    %rax,%rdi
 149:	e8 00 00 00 00       	call   14e <cargar_usuarios+0x14e>
 14e:	48 89 85 c8 fe ff ff 	mov    %rax,-0x138(%rbp)
 155:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 15b:	48 98                	cltq   
 15d:	48 c1 e0 07          	shl    $0x7,%rax
 161:	48 89 c2             	mov    %rax,%rdx
 164:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 16b:	48 01 d0             	add    %rdx,%rax
 16e:	48 89 c1             	mov    %rax,%rcx
 171:	48 8b 85 d8 fe ff ff 	mov    -0x128(%rbp),%rax
 178:	ba 1f 00 00 00       	mov    $0x1f,%edx
 17d:	48 89 c6             	mov    %rax,%rsi
 180:	48 89 cf             	mov    %rcx,%rdi
 183:	e8 00 00 00 00       	call   188 <cargar_usuarios+0x188>
 188:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 18e:	48 98                	cltq   
 190:	48 c1 e0 07          	shl    $0x7,%rax
 194:	48 89 c2             	mov    %rax,%rdx
 197:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 19e:	48 01 d0             	add    %rdx,%rax
 1a1:	c6 40 1f 00          	movb   $0x0,0x1f(%rax)
 1a5:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 1ab:	48 98                	cltq   
 1ad:	48 c1 e0 07          	shl    $0x7,%rax
 1b1:	48 89 c2             	mov    %rax,%rdx
 1b4:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 1bb:	48 01 d0             	add    %rdx,%rax
 1be:	48 8d 48 20          	lea    0x20(%rax),%rcx
 1c2:	48 8b 85 e0 fe ff ff 	mov    -0x120(%rbp),%rax
 1c9:	ba 1f 00 00 00       	mov    $0x1f,%edx
 1ce:	48 89 c6             	mov    %rax,%rsi
 1d1:	48 89 cf             	mov    %rcx,%rdi
 1d4:	e8 00 00 00 00       	call   1d9 <cargar_usuarios+0x1d9>
 1d9:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 1df:	48 98                	cltq   
 1e1:	48 c1 e0 07          	shl    $0x7,%rax
 1e5:	48 89 c2             	mov    %rax,%rdx
 1e8:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 1ef:	48 01 d0             	add    %rdx,%rax
 1f2:	c6 40 3f 00          	movb   $0x0,0x3f(%rax)
 1f6:	48 83 bd e8 fe ff ff 	cmpq   $0x0,-0x118(%rbp)
 1fd:	00 
 1fe:	74 36                	je     236 <cargar_usuarios+0x236>
 200:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 206:	48 98                	cltq   
 208:	48 c1 e0 07          	shl    $0x7,%rax
 20c:	48 89 c2             	mov    %rax,%rdx
 20f:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 216:	48 01 d0             	add    %rdx,%rax
 219:	48 8d 48 40          	lea    0x40(%rax),%rcx
 21d:	48 8b 85 e8 fe ff ff 	mov    -0x118(%rbp),%rax
 224:	ba 3f 00 00 00       	mov    $0x3f,%edx
 229:	48 89 c6             	mov    %rax,%rsi
 22c:	48 89 cf             	mov    %rcx,%rdi
 22f:	e8 00 00 00 00       	call   234 <cargar_usuarios+0x234>
 234:	eb 1d                	jmp    253 <cargar_usuarios+0x253>
 236:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 23c:	48 98                	cltq   
 23e:	48 c1 e0 07          	shl    $0x7,%rax
 242:	48 89 c2             	mov    %rax,%rdx
 245:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 24c:	48 01 d0             	add    %rdx,%rax
 24f:	c6 40 40 00          	movb   $0x0,0x40(%rax)
 253:	8b 85 c4 fe ff ff    	mov    -0x13c(%rbp),%eax
 259:	48 98                	cltq   
 25b:	48 c1 e0 07          	shl    $0x7,%rax
 25f:	48 89 c2             	mov    %rax,%rdx
 262:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 269:	48 01 d0             	add    %rdx,%rax
 26c:	c6 40 7f 00          	movb   $0x0,0x7f(%rax)
 270:	83 85 c4 fe ff ff 01 	addl   $0x1,-0x13c(%rbp)
 277:	48 8b 95 d0 fe ff ff 	mov    -0x130(%rbp),%rdx
 27e:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 285:	be 00 01 00 00       	mov    $0x100,%esi
 28a:	48 89 c7             	mov    %rax,%rdi
 28d:	e8 00 00 00 00       	call   292 <cargar_usuarios+0x292>
 292:	48 85 c0             	test   %rax,%rax
 295:	0f 85 ec fd ff ff    	jne    87 <cargar_usuarios+0x87>
 29b:	48 8b 85 d0 fe ff ff 	mov    -0x130(%rbp),%rax
 2a2:	48 89 c7             	mov    %rax,%rdi
 2a5:	e8 00 00 00 00       	call   2aa <cargar_usuarios+0x2aa>
 2aa:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 2b1:	8b 95 c4 fe ff ff    	mov    -0x13c(%rbp),%edx
 2b7:	89 10                	mov    %edx,(%rax)
 2b9:	48 8b 85 c8 fe ff ff 	mov    -0x138(%rbp),%rax
 2c0:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 2c4:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 2cb:	00 00 
 2cd:	74 05                	je     2d4 <cargar_usuarios+0x2d4>
 2cf:	e8 00 00 00 00       	call   2d4 <cargar_usuarios+0x2d4>
 2d4:	c9                   	leave  
 2d5:	c3                   	ret    

00000000000002d6 <liberar_usuarios>:
 2d6:	f3 0f 1e fa          	endbr64 
 2da:	55                   	push   %rbp
 2db:	48 89 e5             	mov    %rsp,%rbp
 2de:	48 83 ec 10          	sub    $0x10,%rsp
 2e2:	48 89 7d f8          	mov    %rdi,-0x8(%rbp)
 2e6:	48 83 7d f8 00       	cmpq   $0x0,-0x8(%rbp)
 2eb:	74 0c                	je     2f9 <liberar_usuarios+0x23>
 2ed:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 2f1:	48 89 c7             	mov    %rax,%rdi
 2f4:	e8 00 00 00 00       	call   2f9 <liberar_usuarios+0x23>
 2f9:	90                   	nop
 2fa:	c9                   	leave  
 2fb:	c3                   	ret    

00000000000002fc <autenticar>:
 2fc:	f3 0f 1e fa          	endbr64 
 300:	55                   	push   %rbp
 301:	48 89 e5             	mov    %rsp,%rbp
 304:	48 83 ec 70          	sub    $0x70,%rsp
 308:	48 89 7d 98          	mov    %rdi,-0x68(%rbp)
 30c:	89 75 94             	mov    %esi,-0x6c(%rbp)
 30f:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
 316:	00 00 
 318:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 31c:	31 c0                	xor    %eax,%eax
 31e:	48 83 7d 98 00       	cmpq   $0x0,-0x68(%rbp)
 323:	74 06                	je     32b <autenticar+0x2f>
 325:	83 7d 94 00          	cmpl   $0x0,-0x6c(%rbp)
 329:	75 19                	jne    344 <autenticar+0x48>
 32b:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 332 <autenticar+0x36>
 332:	48 89 c7             	mov    %rax,%rdi
 335:	e8 00 00 00 00       	call   33a <autenticar+0x3e>
 33a:	b8 00 00 00 00       	mov    $0x0,%eax
 33f:	e9 b5 01 00 00       	jmp    4f9 <autenticar+0x1fd>
 344:	c7 45 a8 01 00 00 00 	movl   $0x1,-0x58(%rbp)
 34b:	e9 8b 01 00 00       	jmp    4db <autenticar+0x1df>
 350:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 357 <autenticar+0x5b>
 357:	48 89 c7             	mov    %rax,%rdi
 35a:	b8 00 00 00 00       	mov    $0x0,%eax
 35f:	e8 00 00 00 00       	call   364 <autenticar+0x68>
 364:	48 8b 15 00 00 00 00 	mov    0x0(%rip),%rdx        # 36b <autenticar+0x6f>
 36b:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
 36f:	be 20 00 00 00       	mov    $0x20,%esi
 374:	48 89 c7             	mov    %rax,%rdi
 377:	e8 00 00 00 00       	call   37c <autenticar+0x80>
 37c:	48 85 c0             	test   %rax,%rax
 37f:	75 0a                	jne    38b <autenticar+0x8f>
 381:	b8 00 00 00 00       	mov    $0x0,%eax
 386:	e9 6e 01 00 00       	jmp    4f9 <autenticar+0x1fd>
 38b:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
 38f:	be 0a 00 00 00       	mov    $0xa,%esi
 394:	48 89 c7             	mov    %rax,%rdi
 397:	e8 00 00 00 00       	call   39c <autenticar+0xa0>
 39c:	48 85 c0             	test   %rax,%rax
 39f:	74 14                	je     3b5 <autenticar+0xb9>
 3a1:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
 3a5:	be 0a 00 00 00       	mov    $0xa,%esi
 3aa:	48 89 c7             	mov    %rax,%rdi
 3ad:	e8 00 00 00 00       	call   3b2 <autenticar+0xb6>
 3b2:	c6 00 00             	movb   $0x0,(%rax)
 3b5:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 3bc <autenticar+0xc0>
 3bc:	48 89 c7             	mov    %rax,%rdi
 3bf:	b8 00 00 00 00       	mov    $0x0,%eax
 3c4:	e8 00 00 00 00       	call   3c9 <autenticar+0xcd>
 3c9:	48 8b 15 00 00 00 00 	mov    0x0(%rip),%rdx        # 3d0 <autenticar+0xd4>
 3d0:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 3d4:	be 20 00 00 00       	mov    $0x20,%esi
 3d9:	48 89 c7             	mov    %rax,%rdi
 3dc:	e8 00 00 00 00       	call   3e1 <autenticar+0xe5>
 3e1:	48 85 c0             	test   %rax,%rax
 3e4:	75 0a                	jne    3f0 <autenticar+0xf4>
 3e6:	b8 00 00 00 00       	mov    $0x0,%eax
 3eb:	e9 09 01 00 00       	jmp    4f9 <autenticar+0x1fd>
 3f0:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 3f4:	be 0a 00 00 00       	mov    $0xa,%esi
 3f9:	48 89 c7             	mov    %rax,%rdi
 3fc:	e8 00 00 00 00       	call   401 <autenticar+0x105>
 401:	48 85 c0             	test   %rax,%rax
 404:	74 14                	je     41a <autenticar+0x11e>
 406:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 40a:	be 0a 00 00 00       	mov    $0xa,%esi
 40f:	48 89 c7             	mov    %rax,%rdi
 412:	e8 00 00 00 00       	call   417 <autenticar+0x11b>
 417:	c6 00 00             	movb   $0x0,(%rax)
 41a:	c7 45 ac 00 00 00 00 	movl   $0x0,-0x54(%rbp)
 421:	e9 8c 00 00 00       	jmp    4b2 <autenticar+0x1b6>
 426:	8b 45 ac             	mov    -0x54(%rbp),%eax
 429:	48 98                	cltq   
 42b:	48 c1 e0 07          	shl    $0x7,%rax
 42f:	48 89 c2             	mov    %rax,%rdx
 432:	48 8b 45 98          	mov    -0x68(%rbp),%rax
 436:	48 01 d0             	add    %rdx,%rax
 439:	48 89 c2             	mov    %rax,%rdx
 43c:	48 8d 45 b0          	lea    -0x50(%rbp),%rax
 440:	48 89 d6             	mov    %rdx,%rsi
 443:	48 89 c7             	mov    %rax,%rdi
 446:	e8 00 00 00 00       	call   44b <autenticar+0x14f>
 44b:	85 c0                	test   %eax,%eax
 44d:	75 5f                	jne    4ae <autenticar+0x1b2>
 44f:	8b 45 ac             	mov    -0x54(%rbp),%eax
 452:	48 98                	cltq   
 454:	48 c1 e0 07          	shl    $0x7,%rax
 458:	48 89 c2             	mov    %rax,%rdx
 45b:	48 8b 45 98          	mov    -0x68(%rbp),%rax
 45f:	48 01 d0             	add    %rdx,%rax
 462:	48 8d 50 20          	lea    0x20(%rax),%rdx
 466:	48 8d 45 d0          	lea    -0x30(%rbp),%rax
 46a:	48 89 d6             	mov    %rdx,%rsi
 46d:	48 89 c7             	mov    %rax,%rdi
 470:	e8 00 00 00 00       	call   475 <autenticar+0x179>
 475:	85 c0                	test   %eax,%eax
 477:	75 35                	jne    4ae <autenticar+0x1b2>
 479:	8b 45 ac             	mov    -0x54(%rbp),%eax
 47c:	48 98                	cltq   
 47e:	48 c1 e0 07          	shl    $0x7,%rax
 482:	48 89 c2             	mov    %rax,%rdx
 485:	48 8b 45 98          	mov    -0x68(%rbp),%rax
 489:	48 01 d0             	add    %rdx,%rax
 48c:	48 83 c0 40          	add    $0x40,%rax
 490:	48 89 c6             	mov    %rax,%rsi
 493:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 49a <autenticar+0x19e>
 49a:	48 89 c7             	mov    %rax,%rdi
 49d:	b8 00 00 00 00       	mov    $0x0,%eax
 4a2:	e8 00 00 00 00       	call   4a7 <autenticar+0x1ab>
 4a7:	b8 01 00 00 00       	mov    $0x1,%eax
 4ac:	eb 4b                	jmp    4f9 <autenticar+0x1fd>
 4ae:	83 45 ac 01          	addl   $0x1,-0x54(%rbp)
 4b2:	8b 45 ac             	mov    -0x54(%rbp),%eax
 4b5:	3b 45 94             	cmp    -0x6c(%rbp),%eax
 4b8:	0f 8c 68 ff ff ff    	jl     426 <autenticar+0x12a>
 4be:	8b 45 a8             	mov    -0x58(%rbp),%eax
 4c1:	89 c6                	mov    %eax,%esi
 4c3:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 4ca <autenticar+0x1ce>
 4ca:	48 89 c7             	mov    %rax,%rdi
 4cd:	b8 00 00 00 00       	mov    $0x0,%eax
 4d2:	e8 00 00 00 00       	call   4d7 <autenticar+0x1db>
 4d7:	83 45 a8 01          	addl   $0x1,-0x58(%rbp)
 4db:	83 7d a8 03          	cmpl   $0x3,-0x58(%rbp)
 4df:	0f 8e 6b fe ff ff    	jle    350 <autenticar+0x54>
 4e5:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 4ec <autenticar+0x1f0>
 4ec:	48 89 c7             	mov    %rax,%rdi
 4ef:	e8 00 00 00 00       	call   4f4 <autenticar+0x1f8>
 4f4:	b8 00 00 00 00       	mov    $0x0,%eax
 4f9:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 4fd:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 504:	00 00 
 506:	74 05                	je     50d <autenticar+0x211>
 508:	e8 00 00 00 00       	call   50d <autenticar+0x211>
 50d:	c9                   	leave  
 50e:	c3                   	ret    
