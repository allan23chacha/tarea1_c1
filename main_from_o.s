
obj/main.o:     file format elf64-x86-64


Disassembly of section .text:

0000000000000000 <obtener_ultimo_num_factura>:
   0:	f3 0f 1e fa          	endbr64 
   4:	55                   	push   %rbp
   5:	48 89 e5             	mov    %rsp,%rbp
   8:	48 81 ec 40 02 00 00 	sub    $0x240,%rsp
   f:	48 89 bd c8 fd ff ff 	mov    %rdi,-0x238(%rbp)
  16:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
  1d:	00 00 
  1f:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
  23:	31 c0                	xor    %eax,%eax
  25:	48 8b 85 c8 fd ff ff 	mov    -0x238(%rbp),%rax
  2c:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 33 <obtener_ultimo_num_factura+0x33>
  33:	48 89 d6             	mov    %rdx,%rsi
  36:	48 89 c7             	mov    %rax,%rdi
  39:	e8 00 00 00 00       	call   3e <obtener_ultimo_num_factura+0x3e>
  3e:	48 89 85 e0 fd ff ff 	mov    %rax,-0x220(%rbp)
  45:	48 83 bd e0 fd ff ff 	cmpq   $0x0,-0x220(%rbp)
  4c:	00 
  4d:	75 0a                	jne    59 <obtener_ultimo_num_factura+0x59>
  4f:	b8 00 00 00 00       	mov    $0x0,%eax
  54:	e9 b5 00 00 00       	jmp    10e <obtener_ultimo_num_factura+0x10e>
  59:	c7 85 d8 fd ff ff 00 	movl   $0x0,-0x228(%rbp)
  60:	00 00 00 
  63:	eb 70                	jmp    d5 <obtener_ultimo_num_factura+0xd5>
  65:	48 8d 85 f0 fd ff ff 	lea    -0x210(%rbp),%rax
  6c:	48 89 c7             	mov    %rax,%rdi
  6f:	e8 00 00 00 00       	call   74 <obtener_ultimo_num_factura+0x74>
  74:	48 83 f8 01          	cmp    $0x1,%rax
  78:	77 02                	ja     7c <obtener_ultimo_num_factura+0x7c>
  7a:	eb 59                	jmp    d5 <obtener_ultimo_num_factura+0xd5>
  7c:	48 8d 85 f0 fd ff ff 	lea    -0x210(%rbp),%rax
  83:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 8a <obtener_ultimo_num_factura+0x8a>
  8a:	48 89 d6             	mov    %rdx,%rsi
  8d:	48 89 c7             	mov    %rax,%rdi
  90:	e8 00 00 00 00       	call   95 <obtener_ultimo_num_factura+0x95>
  95:	48 89 85 e8 fd ff ff 	mov    %rax,-0x218(%rbp)
  9c:	48 83 bd e8 fd ff ff 	cmpq   $0x0,-0x218(%rbp)
  a3:	00 
  a4:	74 2f                	je     d5 <obtener_ultimo_num_factura+0xd5>
  a6:	48 8b 85 e8 fd ff ff 	mov    -0x218(%rbp),%rax
  ad:	48 89 c7             	mov    %rax,%rdi
  b0:	e8 00 00 00 00       	call   b5 <obtener_ultimo_num_factura+0xb5>
  b5:	89 85 dc fd ff ff    	mov    %eax,-0x224(%rbp)
  bb:	8b 85 dc fd ff ff    	mov    -0x224(%rbp),%eax
  c1:	3b 85 d8 fd ff ff    	cmp    -0x228(%rbp),%eax
  c7:	7e 0c                	jle    d5 <obtener_ultimo_num_factura+0xd5>
  c9:	8b 85 dc fd ff ff    	mov    -0x224(%rbp),%eax
  cf:	89 85 d8 fd ff ff    	mov    %eax,-0x228(%rbp)
  d5:	48 8b 95 e0 fd ff ff 	mov    -0x220(%rbp),%rdx
  dc:	48 8d 85 f0 fd ff ff 	lea    -0x210(%rbp),%rax
  e3:	be 00 02 00 00       	mov    $0x200,%esi
  e8:	48 89 c7             	mov    %rax,%rdi
  eb:	e8 00 00 00 00       	call   f0 <obtener_ultimo_num_factura+0xf0>
  f0:	48 85 c0             	test   %rax,%rax
  f3:	0f 85 6c ff ff ff    	jne    65 <obtener_ultimo_num_factura+0x65>
  f9:	48 8b 85 e0 fd ff ff 	mov    -0x220(%rbp),%rax
 100:	48 89 c7             	mov    %rax,%rdi
 103:	e8 00 00 00 00       	call   108 <obtener_ultimo_num_factura+0x108>
 108:	8b 85 d8 fd ff ff    	mov    -0x228(%rbp),%eax
 10e:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 112:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 119:	00 00 
 11b:	74 05                	je     122 <obtener_ultimo_num_factura+0x122>
 11d:	e8 00 00 00 00       	call   122 <obtener_ultimo_num_factura+0x122>
 122:	c9                   	leave  
 123:	c3                   	ret    

0000000000000124 <fecha_actual>:
 124:	f3 0f 1e fa          	endbr64 
 128:	55                   	push   %rbp
 129:	48 89 e5             	mov    %rsp,%rbp
 12c:	48 83 ec 30          	sub    $0x30,%rsp
 130:	48 89 7d d8          	mov    %rdi,-0x28(%rbp)
 134:	48 89 75 d0          	mov    %rsi,-0x30(%rbp)
 138:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
 13f:	00 00 
 141:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 145:	31 c0                	xor    %eax,%eax
 147:	bf 00 00 00 00       	mov    $0x0,%edi
 14c:	e8 00 00 00 00       	call   151 <fecha_actual+0x2d>
 151:	48 89 45 e8          	mov    %rax,-0x18(%rbp)
 155:	48 8d 45 e8          	lea    -0x18(%rbp),%rax
 159:	48 89 c7             	mov    %rax,%rdi
 15c:	e8 00 00 00 00       	call   161 <fecha_actual+0x3d>
 161:	48 89 45 f0          	mov    %rax,-0x10(%rbp)
 165:	48 8b 55 f0          	mov    -0x10(%rbp),%rdx
 169:	48 8b 75 d0          	mov    -0x30(%rbp),%rsi
 16d:	48 8b 45 d8          	mov    -0x28(%rbp),%rax
 171:	48 89 d1             	mov    %rdx,%rcx
 174:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 17b <fecha_actual+0x57>
 17b:	48 89 c7             	mov    %rax,%rdi
 17e:	e8 00 00 00 00       	call   183 <fecha_actual+0x5f>
 183:	90                   	nop
 184:	48 8b 45 f8          	mov    -0x8(%rbp),%rax
 188:	64 48 2b 04 25 28 00 	sub    %fs:0x28,%rax
 18f:	00 00 
 191:	74 05                	je     198 <fecha_actual+0x74>
 193:	e8 00 00 00 00       	call   198 <fecha_actual+0x74>
 198:	c9                   	leave  
 199:	c3                   	ret    

000000000000019a <main>:
 19a:	f3 0f 1e fa          	endbr64 
 19e:	55                   	push   %rbp
 19f:	48 89 e5             	mov    %rsp,%rbp
 1a2:	48 81 ec a0 01 00 00 	sub    $0x1a0,%rsp
 1a9:	64 48 8b 04 25 28 00 	mov    %fs:0x28,%rax
 1b0:	00 00 
 1b2:	48 89 45 f8          	mov    %rax,-0x8(%rbp)
 1b6:	31 c0                	xor    %eax,%eax
 1b8:	48 8d 85 6c fe ff ff 	lea    -0x194(%rbp),%rax
 1bf:	48 89 c6             	mov    %rax,%rsi
 1c2:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 1c9 <main+0x2f>
 1c9:	48 89 c7             	mov    %rax,%rdi
 1cc:	e8 00 00 00 00       	call   1d1 <main+0x37>
 1d1:	48 89 85 a0 fe ff ff 	mov    %rax,-0x160(%rbp)
 1d8:	8b 95 6c fe ff ff    	mov    -0x194(%rbp),%edx
 1de:	48 8b 85 a0 fe ff ff 	mov    -0x160(%rbp),%rax
 1e5:	89 d6                	mov    %edx,%esi
 1e7:	48 89 c7             	mov    %rax,%rdi
 1ea:	e8 00 00 00 00       	call   1ef <main+0x55>
 1ef:	85 c0                	test   %eax,%eax
 1f1:	75 19                	jne    20c <main+0x72>
 1f3:	48 8b 85 a0 fe ff ff 	mov    -0x160(%rbp),%rax
 1fa:	48 89 c7             	mov    %rax,%rdi
 1fd:	e8 00 00 00 00       	call   202 <main+0x68>
 202:	b8 00 00 00 00       	mov    $0x0,%eax
 207:	e9 ab 09 00 00       	jmp    bb7 <main+0xa1d>
 20c:	48 8b 85 a0 fe ff ff 	mov    -0x160(%rbp),%rax
 213:	48 89 c7             	mov    %rax,%rdi
 216:	e8 00 00 00 00       	call   21b <main+0x81>
 21b:	48 8d 85 70 fe ff ff 	lea    -0x190(%rbp),%rax
 222:	48 89 c6             	mov    %rax,%rsi
 225:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 22c <main+0x92>
 22c:	48 89 c7             	mov    %rax,%rdi
 22f:	e8 00 00 00 00       	call   234 <main+0x9a>
 234:	48 89 85 a8 fe ff ff 	mov    %rax,-0x158(%rbp)
 23b:	48 83 bd a8 fe ff ff 	cmpq   $0x0,-0x158(%rbp)
 242:	00 
 243:	75 19                	jne    25e <main+0xc4>
 245:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 24c <main+0xb2>
 24c:	48 89 c7             	mov    %rax,%rdi
 24f:	e8 00 00 00 00       	call   254 <main+0xba>
 254:	b8 01 00 00 00       	mov    $0x1,%eax
 259:	e9 59 09 00 00       	jmp    bb7 <main+0xa1d>
 25e:	48 c7 85 90 fe ff ff 	movq   $0x0,-0x170(%rbp)
 265:	00 00 00 00 
 269:	c7 85 74 fe ff ff 00 	movl   $0x0,-0x18c(%rbp)
 270:	00 00 00 
 273:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 27a <main+0xe0>
 27a:	48 89 c7             	mov    %rax,%rdi
 27d:	b8 00 00 00 00       	mov    $0x0,%eax
 282:	e8 00 00 00 00       	call   287 <main+0xed>
 287:	48 8b 15 00 00 00 00 	mov    0x0(%rip),%rdx        # 28e <main+0xf4>
 28e:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 295:	be 00 01 00 00       	mov    $0x100,%esi
 29a:	48 89 c7             	mov    %rax,%rdi
 29d:	e8 00 00 00 00       	call   2a2 <main+0x108>
 2a2:	48 85 c0             	test   %rax,%rax
 2a5:	0f 84 1c 03 00 00    	je     5c7 <main+0x42d>
 2ab:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 2b2:	be 0a 00 00 00       	mov    $0xa,%esi
 2b7:	48 89 c7             	mov    %rax,%rdi
 2ba:	e8 00 00 00 00       	call   2bf <main+0x125>
 2bf:	48 85 c0             	test   %rax,%rax
 2c2:	74 17                	je     2db <main+0x141>
 2c4:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 2cb:	be 0a 00 00 00       	mov    $0xa,%esi
 2d0:	48 89 c7             	mov    %rax,%rdi
 2d3:	e8 00 00 00 00       	call   2d8 <main+0x13e>
 2d8:	c6 00 00             	movb   $0x0,(%rax)
 2db:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 2e2:	48 8d 15 00 00 00 00 	lea    0x0(%rip),%rdx        # 2e9 <main+0x14f>
 2e9:	48 89 d6             	mov    %rdx,%rsi
 2ec:	48 89 c7             	mov    %rax,%rdi
 2ef:	e8 00 00 00 00       	call   2f4 <main+0x15a>
 2f4:	85 c0                	test   %eax,%eax
 2f6:	0f 84 ce 02 00 00    	je     5ca <main+0x430>
 2fc:	8b 8d 70 fe ff ff    	mov    -0x190(%rbp),%ecx
 302:	48 8d 95 f0 fe ff ff 	lea    -0x110(%rbp),%rdx
 309:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 310:	89 ce                	mov    %ecx,%esi
 312:	48 89 c7             	mov    %rax,%rdi
 315:	e8 00 00 00 00       	call   31a <main+0x180>
 31a:	48 89 85 b0 fe ff ff 	mov    %rax,-0x150(%rbp)
 321:	48 83 bd b0 fe ff ff 	cmpq   $0x0,-0x150(%rbp)
 328:	00 
 329:	75 14                	jne    33f <main+0x1a5>
 32b:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 332 <main+0x198>
 332:	48 89 c7             	mov    %rax,%rdi
 335:	e8 00 00 00 00       	call   33a <main+0x1a0>
 33a:	e9 83 02 00 00       	jmp    5c2 <main+0x428>
 33f:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 346:	48 8b 90 d0 00 00 00 	mov    0xd0(%rax),%rdx
 34d:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 354:	8b 80 c0 00 00 00    	mov    0xc0(%rax),%eax
 35a:	48 8b 8d b0 fe ff ff 	mov    -0x150(%rbp),%rcx
 361:	48 83 c1 40          	add    $0x40,%rcx
 365:	66 48 0f 6e c2       	movq   %rdx,%xmm0
 36a:	89 c2                	mov    %eax,%edx
 36c:	48 89 ce             	mov    %rcx,%rsi
 36f:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 376 <main+0x1dc>
 376:	48 89 c7             	mov    %rax,%rdi
 379:	b8 01 00 00 00       	mov    $0x1,%eax
 37e:	e8 00 00 00 00       	call   383 <main+0x1e9>
 383:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 38a <main+0x1f0>
 38a:	48 89 c7             	mov    %rax,%rdi
 38d:	b8 00 00 00 00       	mov    $0x0,%eax
 392:	e8 00 00 00 00       	call   397 <main+0x1fd>
 397:	48 8b 15 00 00 00 00 	mov    0x0(%rip),%rdx        # 39e <main+0x204>
 39e:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 3a5:	be 00 01 00 00       	mov    $0x100,%esi
 3aa:	48 89 c7             	mov    %rax,%rdi
 3ad:	e8 00 00 00 00       	call   3b2 <main+0x218>
 3b2:	48 85 c0             	test   %rax,%rax
 3b5:	0f 84 12 02 00 00    	je     5cd <main+0x433>
 3bb:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 3c2:	48 89 c7             	mov    %rax,%rdi
 3c5:	e8 00 00 00 00       	call   3ca <main+0x230>
 3ca:	89 85 84 fe ff ff    	mov    %eax,-0x17c(%rbp)
 3d0:	83 bd 84 fe ff ff 00 	cmpl   $0x0,-0x17c(%rbp)
 3d7:	7f 14                	jg     3ed <main+0x253>
 3d9:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 3e0 <main+0x246>
 3e0:	48 89 c7             	mov    %rax,%rdi
 3e3:	e8 00 00 00 00       	call   3e8 <main+0x24e>
 3e8:	e9 d5 01 00 00       	jmp    5c2 <main+0x428>
 3ed:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 3f4:	8b 80 c0 00 00 00    	mov    0xc0(%rax),%eax
 3fa:	39 85 84 fe ff ff    	cmp    %eax,-0x17c(%rbp)
 400:	7e 14                	jle    416 <main+0x27c>
 402:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 409 <main+0x26f>
 409:	48 89 c7             	mov    %rax,%rdi
 40c:	e8 00 00 00 00       	call   411 <main+0x277>
 411:	e9 ac 01 00 00       	jmp    5c2 <main+0x428>
 416:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 41c:	83 c0 01             	add    $0x1,%eax
 41f:	48 63 d0             	movslq %eax,%rdx
 422:	48 89 d0             	mov    %rdx,%rax
 425:	48 01 c0             	add    %rax,%rax
 428:	48 01 d0             	add    %rdx,%rax
 42b:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 432:	00 
 433:	48 01 d0             	add    %rdx,%rax
 436:	48 c1 e0 03          	shl    $0x3,%rax
 43a:	48 89 c2             	mov    %rax,%rdx
 43d:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 444:	48 89 d6             	mov    %rdx,%rsi
 447:	48 89 c7             	mov    %rax,%rdi
 44a:	e8 00 00 00 00       	call   44f <main+0x2b5>
 44f:	48 89 85 90 fe ff ff 	mov    %rax,-0x170(%rbp)
 456:	48 8b 8d b0 fe ff ff 	mov    -0x150(%rbp),%rcx
 45d:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 463:	48 63 d0             	movslq %eax,%rdx
 466:	48 89 d0             	mov    %rdx,%rax
 469:	48 01 c0             	add    %rax,%rax
 46c:	48 01 d0             	add    %rdx,%rax
 46f:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 476:	00 
 477:	48 01 d0             	add    %rdx,%rax
 47a:	48 c1 e0 03          	shl    $0x3,%rax
 47e:	48 89 c2             	mov    %rax,%rdx
 481:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 488:	48 01 d0             	add    %rdx,%rax
 48b:	ba 40 00 00 00       	mov    $0x40,%edx
 490:	48 89 ce             	mov    %rcx,%rsi
 493:	48 89 c7             	mov    %rax,%rdi
 496:	e8 00 00 00 00       	call   49b <main+0x301>
 49b:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 4a2:	48 8d 48 40          	lea    0x40(%rax),%rcx
 4a6:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 4ac:	48 63 d0             	movslq %eax,%rdx
 4af:	48 89 d0             	mov    %rdx,%rax
 4b2:	48 01 c0             	add    %rax,%rax
 4b5:	48 01 d0             	add    %rdx,%rax
 4b8:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 4bf:	00 
 4c0:	48 01 d0             	add    %rdx,%rax
 4c3:	48 c1 e0 03          	shl    $0x3,%rax
 4c7:	48 89 c2             	mov    %rax,%rdx
 4ca:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 4d1:	48 01 d0             	add    %rdx,%rax
 4d4:	48 83 c0 40          	add    $0x40,%rax
 4d8:	ba 80 00 00 00       	mov    $0x80,%edx
 4dd:	48 89 ce             	mov    %rcx,%rsi
 4e0:	48 89 c7             	mov    %rax,%rdi
 4e3:	e8 00 00 00 00       	call   4e8 <main+0x34e>
 4e8:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 4ee:	48 63 d0             	movslq %eax,%rdx
 4f1:	48 89 d0             	mov    %rdx,%rax
 4f4:	48 01 c0             	add    %rax,%rax
 4f7:	48 01 d0             	add    %rdx,%rax
 4fa:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 501:	00 
 502:	48 01 d0             	add    %rdx,%rax
 505:	48 c1 e0 03          	shl    $0x3,%rax
 509:	48 89 c2             	mov    %rax,%rdx
 50c:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 513:	48 01 c2             	add    %rax,%rdx
 516:	8b 85 84 fe ff ff    	mov    -0x17c(%rbp),%eax
 51c:	89 82 c0 00 00 00    	mov    %eax,0xc0(%rdx)
 522:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 528:	48 63 d0             	movslq %eax,%rdx
 52b:	48 89 d0             	mov    %rdx,%rax
 52e:	48 01 c0             	add    %rax,%rax
 531:	48 01 d0             	add    %rdx,%rax
 534:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 53b:	00 
 53c:	48 01 d0             	add    %rdx,%rax
 53f:	48 c1 e0 03          	shl    $0x3,%rax
 543:	48 89 c2             	mov    %rax,%rdx
 546:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 54d:	48 01 c2             	add    %rax,%rdx
 550:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 557:	f2 0f 10 80 c8 00 00 	movsd  0xc8(%rax),%xmm0
 55e:	00 
 55f:	f2 0f 11 82 c8 00 00 	movsd  %xmm0,0xc8(%rdx)
 566:	00 
 567:	8b 85 74 fe ff ff    	mov    -0x18c(%rbp),%eax
 56d:	48 63 d0             	movslq %eax,%rdx
 570:	48 89 d0             	mov    %rdx,%rax
 573:	48 01 c0             	add    %rax,%rax
 576:	48 01 d0             	add    %rdx,%rax
 579:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 580:	00 
 581:	48 01 d0             	add    %rdx,%rax
 584:	48 c1 e0 03          	shl    $0x3,%rax
 588:	48 89 c2             	mov    %rax,%rdx
 58b:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 592:	48 01 c2             	add    %rax,%rdx
 595:	48 8b 85 b0 fe ff ff 	mov    -0x150(%rbp),%rax
 59c:	f2 0f 10 80 d0 00 00 	movsd  0xd0(%rax),%xmm0
 5a3:	00 
 5a4:	f2 0f 11 82 d0 00 00 	movsd  %xmm0,0xd0(%rdx)
 5ab:	00 
 5ac:	83 85 74 fe ff ff 01 	addl   $0x1,-0x18c(%rbp)
 5b3:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 5ba <main+0x420>
 5ba:	48 89 c7             	mov    %rax,%rdi
 5bd:	e8 00 00 00 00       	call   5c2 <main+0x428>
 5c2:	e9 ac fc ff ff       	jmp    273 <main+0xd9>
 5c7:	90                   	nop
 5c8:	eb 04                	jmp    5ce <main+0x434>
 5ca:	90                   	nop
 5cb:	eb 01                	jmp    5ce <main+0x434>
 5cd:	90                   	nop
 5ce:	83 bd 74 fe ff ff 00 	cmpl   $0x0,-0x18c(%rbp)
 5d5:	75 28                	jne    5ff <main+0x465>
 5d7:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 5de <main+0x444>
 5de:	48 89 c7             	mov    %rax,%rdi
 5e1:	e8 00 00 00 00       	call   5e6 <main+0x44c>
 5e6:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 5ed:	48 89 c7             	mov    %rax,%rdi
 5f0:	e8 00 00 00 00       	call   5f5 <main+0x45b>
 5f5:	b8 00 00 00 00       	mov    $0x0,%eax
 5fa:	e9 b8 05 00 00       	jmp    bb7 <main+0xa1d>
 5ff:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 606 <main+0x46c>
 606:	48 89 c7             	mov    %rax,%rdi
 609:	e8 00 00 00 00       	call   60e <main+0x474>
 60e:	89 85 88 fe ff ff    	mov    %eax,-0x178(%rbp)
 614:	8b 85 88 fe ff ff    	mov    -0x178(%rbp),%eax
 61a:	83 c0 01             	add    $0x1,%eax
 61d:	89 85 8c fe ff ff    	mov    %eax,-0x174(%rbp)
 623:	48 8d 85 d0 fe ff ff 	lea    -0x130(%rbp),%rax
 62a:	be 20 00 00 00       	mov    $0x20,%esi
 62f:	48 89 c7             	mov    %rax,%rdi
 632:	e8 00 00 00 00       	call   637 <main+0x49d>
 637:	8b 85 8c fe ff ff    	mov    -0x174(%rbp),%eax
 63d:	89 c6                	mov    %eax,%esi
 63f:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 646 <main+0x4ac>
 646:	48 89 c7             	mov    %rax,%rdi
 649:	b8 00 00 00 00       	mov    $0x0,%eax
 64e:	e8 00 00 00 00       	call   653 <main+0x4b9>
 653:	48 8d 85 d0 fe ff ff 	lea    -0x130(%rbp),%rax
 65a:	48 89 c6             	mov    %rax,%rsi
 65d:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 664 <main+0x4ca>
 664:	48 89 c7             	mov    %rax,%rdi
 667:	b8 00 00 00 00       	mov    $0x0,%eax
 66c:	e8 00 00 00 00       	call   671 <main+0x4d7>
 671:	66 0f ef c0          	pxor   %xmm0,%xmm0
 675:	f2 0f 11 85 98 fe ff 	movsd  %xmm0,-0x168(%rbp)
 67c:	ff 
 67d:	c7 85 78 fe ff ff 00 	movl   $0x0,-0x188(%rbp)
 684:	00 00 00 
 687:	e9 93 01 00 00       	jmp    81f <main+0x685>
 68c:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 692:	48 63 d0             	movslq %eax,%rdx
 695:	48 89 d0             	mov    %rdx,%rax
 698:	48 01 c0             	add    %rax,%rax
 69b:	48 01 d0             	add    %rdx,%rax
 69e:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 6a5:	00 
 6a6:	48 01 d0             	add    %rdx,%rax
 6a9:	48 c1 e0 03          	shl    $0x3,%rax
 6ad:	48 89 c2             	mov    %rax,%rdx
 6b0:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 6b7:	48 01 d0             	add    %rdx,%rax
 6ba:	8b 80 c0 00 00 00    	mov    0xc0(%rax),%eax
 6c0:	66 0f ef c9          	pxor   %xmm1,%xmm1
 6c4:	f2 0f 2a c8          	cvtsi2sd %eax,%xmm1
 6c8:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 6ce:	48 63 d0             	movslq %eax,%rdx
 6d1:	48 89 d0             	mov    %rdx,%rax
 6d4:	48 01 c0             	add    %rax,%rax
 6d7:	48 01 d0             	add    %rdx,%rax
 6da:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 6e1:	00 
 6e2:	48 01 d0             	add    %rdx,%rax
 6e5:	48 c1 e0 03          	shl    $0x3,%rax
 6e9:	48 89 c2             	mov    %rax,%rdx
 6ec:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 6f3:	48 01 d0             	add    %rdx,%rax
 6f6:	f2 0f 10 80 d0 00 00 	movsd  0xd0(%rax),%xmm0
 6fd:	00 
 6fe:	f2 0f 59 c1          	mulsd  %xmm1,%xmm0
 702:	f2 0f 11 85 c8 fe ff 	movsd  %xmm0,-0x138(%rbp)
 709:	ff 
 70a:	f2 0f 10 85 98 fe ff 	movsd  -0x168(%rbp),%xmm0
 711:	ff 
 712:	f2 0f 58 85 c8 fe ff 	addsd  -0x138(%rbp),%xmm0
 719:	ff 
 71a:	f2 0f 11 85 98 fe ff 	movsd  %xmm0,-0x168(%rbp)
 721:	ff 
 722:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 728:	48 63 d0             	movslq %eax,%rdx
 72b:	48 89 d0             	mov    %rdx,%rax
 72e:	48 01 c0             	add    %rax,%rax
 731:	48 01 d0             	add    %rdx,%rax
 734:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 73b:	00 
 73c:	48 01 d0             	add    %rdx,%rax
 73f:	48 c1 e0 03          	shl    $0x3,%rax
 743:	48 89 c2             	mov    %rax,%rdx
 746:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 74d:	48 01 d0             	add    %rdx,%rax
 750:	48 8b 88 d0 00 00 00 	mov    0xd0(%rax),%rcx
 757:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 75d:	48 63 d0             	movslq %eax,%rdx
 760:	48 89 d0             	mov    %rdx,%rax
 763:	48 01 c0             	add    %rax,%rax
 766:	48 01 d0             	add    %rdx,%rax
 769:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 770:	00 
 771:	48 01 d0             	add    %rdx,%rax
 774:	48 c1 e0 03          	shl    $0x3,%rax
 778:	48 89 c2             	mov    %rax,%rdx
 77b:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 782:	48 01 d0             	add    %rdx,%rax
 785:	8b 90 c0 00 00 00    	mov    0xc0(%rax),%edx
 78b:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 791:	48 63 f0             	movslq %eax,%rsi
 794:	48 89 f0             	mov    %rsi,%rax
 797:	48 01 c0             	add    %rax,%rax
 79a:	48 01 f0             	add    %rsi,%rax
 79d:	48 8d 34 c5 00 00 00 	lea    0x0(,%rax,8),%rsi
 7a4:	00 
 7a5:	48 01 f0             	add    %rsi,%rax
 7a8:	48 c1 e0 03          	shl    $0x3,%rax
 7ac:	48 89 c6             	mov    %rax,%rsi
 7af:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 7b6:	48 01 f0             	add    %rsi,%rax
 7b9:	48 8d 70 40          	lea    0x40(%rax),%rsi
 7bd:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 7c3:	48 63 f8             	movslq %eax,%rdi
 7c6:	48 89 f8             	mov    %rdi,%rax
 7c9:	48 01 c0             	add    %rax,%rax
 7cc:	48 01 f8             	add    %rdi,%rax
 7cf:	48 8d 3c c5 00 00 00 	lea    0x0(,%rax,8),%rdi
 7d6:	00 
 7d7:	48 01 f8             	add    %rdi,%rax
 7da:	48 c1 e0 03          	shl    $0x3,%rax
 7de:	48 89 c7             	mov    %rax,%rdi
 7e1:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 7e8:	48 01 f8             	add    %rdi,%rax
 7eb:	f2 0f 10 85 c8 fe ff 	movsd  -0x138(%rbp),%xmm0
 7f2:	ff 
 7f3:	66 0f 28 c8          	movapd %xmm0,%xmm1
 7f7:	66 48 0f 6e c1       	movq   %rcx,%xmm0
 7fc:	89 d1                	mov    %edx,%ecx
 7fe:	48 89 f2             	mov    %rsi,%rdx
 801:	48 89 c6             	mov    %rax,%rsi
 804:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 80b <main+0x671>
 80b:	48 89 c7             	mov    %rax,%rdi
 80e:	b8 02 00 00 00       	mov    $0x2,%eax
 813:	e8 00 00 00 00       	call   818 <main+0x67e>
 818:	83 85 78 fe ff ff 01 	addl   $0x1,-0x188(%rbp)
 81f:	8b 85 78 fe ff ff    	mov    -0x188(%rbp),%eax
 825:	3b 85 74 fe ff ff    	cmp    -0x18c(%rbp),%eax
 82b:	0f 8c 5b fe ff ff    	jl     68c <main+0x4f2>
 831:	48 8b 85 98 fe ff ff 	mov    -0x168(%rbp),%rax
 838:	66 48 0f 6e c0       	movq   %rax,%xmm0
 83d:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 844 <main+0x6aa>
 844:	48 89 c7             	mov    %rax,%rdi
 847:	b8 01 00 00 00       	mov    $0x1,%eax
 84c:	e8 00 00 00 00       	call   851 <main+0x6b7>
 851:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 858 <main+0x6be>
 858:	48 89 c7             	mov    %rax,%rdi
 85b:	b8 00 00 00 00       	mov    $0x0,%eax
 860:	e8 00 00 00 00       	call   865 <main+0x6cb>
 865:	48 8b 15 00 00 00 00 	mov    0x0(%rip),%rdx        # 86c <main+0x6d2>
 86c:	48 8d 85 f0 fe ff ff 	lea    -0x110(%rbp),%rax
 873:	be 00 01 00 00       	mov    $0x100,%esi
 878:	48 89 c7             	mov    %rax,%rdi
 87b:	e8 00 00 00 00       	call   880 <main+0x6e6>
 880:	48 85 c0             	test   %rax,%rax
 883:	75 0a                	jne    88f <main+0x6f5>
 885:	b8 00 00 00 00       	mov    $0x0,%eax
 88a:	e9 28 03 00 00       	jmp    bb7 <main+0xa1d>
 88f:	0f b6 85 f0 fe ff ff 	movzbl -0x110(%rbp),%eax
 896:	3c 73                	cmp    $0x73,%al
 898:	74 42                	je     8dc <main+0x742>
 89a:	0f b6 85 f0 fe ff ff 	movzbl -0x110(%rbp),%eax
 8a1:	3c 53                	cmp    $0x53,%al
 8a3:	74 37                	je     8dc <main+0x742>
 8a5:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 8ac <main+0x712>
 8ac:	48 89 c7             	mov    %rax,%rdi
 8af:	e8 00 00 00 00       	call   8b4 <main+0x71a>
 8b4:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 8bb:	48 89 c7             	mov    %rax,%rdi
 8be:	e8 00 00 00 00       	call   8c3 <main+0x729>
 8c3:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 8ca:	48 89 c7             	mov    %rax,%rdi
 8cd:	e8 00 00 00 00       	call   8d2 <main+0x738>
 8d2:	b8 00 00 00 00       	mov    $0x0,%eax
 8d7:	e9 db 02 00 00       	jmp    bb7 <main+0xa1d>
 8dc:	c7 85 7c fe ff ff 00 	movl   $0x0,-0x184(%rbp)
 8e3:	00 00 00 
 8e6:	e9 b2 00 00 00       	jmp    99d <main+0x803>
 8eb:	8b 85 7c fe ff ff    	mov    -0x184(%rbp),%eax
 8f1:	48 63 d0             	movslq %eax,%rdx
 8f4:	48 89 d0             	mov    %rdx,%rax
 8f7:	48 01 c0             	add    %rax,%rax
 8fa:	48 01 d0             	add    %rdx,%rax
 8fd:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 904:	00 
 905:	48 01 d0             	add    %rdx,%rax
 908:	48 c1 e0 03          	shl    $0x3,%rax
 90c:	48 89 c2             	mov    %rax,%rdx
 90f:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 916:	48 01 d0             	add    %rdx,%rax
 919:	48 89 c2             	mov    %rax,%rdx
 91c:	8b 8d 70 fe ff ff    	mov    -0x190(%rbp),%ecx
 922:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 929:	89 ce                	mov    %ecx,%esi
 92b:	48 89 c7             	mov    %rax,%rdi
 92e:	e8 00 00 00 00       	call   933 <main+0x799>
 933:	48 89 85 c0 fe ff ff 	mov    %rax,-0x140(%rbp)
 93a:	48 83 bd c0 fe ff ff 	cmpq   $0x0,-0x140(%rbp)
 941:	00 
 942:	74 52                	je     996 <main+0x7fc>
 944:	48 8b 85 c0 fe ff ff 	mov    -0x140(%rbp),%rax
 94b:	8b 88 c0 00 00 00    	mov    0xc0(%rax),%ecx
 951:	8b 85 7c fe ff ff    	mov    -0x184(%rbp),%eax
 957:	48 63 d0             	movslq %eax,%rdx
 95a:	48 89 d0             	mov    %rdx,%rax
 95d:	48 01 c0             	add    %rax,%rax
 960:	48 01 d0             	add    %rdx,%rax
 963:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 96a:	00 
 96b:	48 01 d0             	add    %rdx,%rax
 96e:	48 c1 e0 03          	shl    $0x3,%rax
 972:	48 89 c2             	mov    %rax,%rdx
 975:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 97c:	48 01 d0             	add    %rdx,%rax
 97f:	8b 80 c0 00 00 00    	mov    0xc0(%rax),%eax
 985:	29 c1                	sub    %eax,%ecx
 987:	89 ca                	mov    %ecx,%edx
 989:	48 8b 85 c0 fe ff ff 	mov    -0x140(%rbp),%rax
 990:	89 90 c0 00 00 00    	mov    %edx,0xc0(%rax)
 996:	83 85 7c fe ff ff 01 	addl   $0x1,-0x184(%rbp)
 99d:	8b 85 7c fe ff ff    	mov    -0x184(%rbp),%eax
 9a3:	3b 85 74 fe ff ff    	cmp    -0x18c(%rbp),%eax
 9a9:	0f 8c 3c ff ff ff    	jl     8eb <main+0x751>
 9af:	8b 95 70 fe ff ff    	mov    -0x190(%rbp),%edx
 9b5:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 9bc:	48 89 c6             	mov    %rax,%rsi
 9bf:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 9c6 <main+0x82c>
 9c6:	48 89 c7             	mov    %rax,%rdi
 9c9:	e8 00 00 00 00       	call   9ce <main+0x834>
 9ce:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 9d5 <main+0x83b>
 9d5:	48 89 c6             	mov    %rax,%rsi
 9d8:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 9df <main+0x845>
 9df:	48 89 c7             	mov    %rax,%rdi
 9e2:	e8 00 00 00 00       	call   9e7 <main+0x84d>
 9e7:	48 89 85 b8 fe ff ff 	mov    %rax,-0x148(%rbp)
 9ee:	48 83 bd b8 fe ff ff 	cmpq   $0x0,-0x148(%rbp)
 9f5:	00 
 9f6:	75 14                	jne    a0c <main+0x872>
 9f8:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # 9ff <main+0x865>
 9ff:	48 89 c7             	mov    %rax,%rdi
 a02:	e8 00 00 00 00       	call   a07 <main+0x86d>
 a07:	e9 79 01 00 00       	jmp    b85 <main+0x9eb>
 a0c:	c7 85 80 fe ff ff 00 	movl   $0x0,-0x180(%rbp)
 a13:	00 00 00 
 a16:	e9 49 01 00 00       	jmp    b64 <main+0x9ca>
 a1b:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 a21:	48 63 d0             	movslq %eax,%rdx
 a24:	48 89 d0             	mov    %rdx,%rax
 a27:	48 01 c0             	add    %rax,%rax
 a2a:	48 01 d0             	add    %rdx,%rax
 a2d:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 a34:	00 
 a35:	48 01 d0             	add    %rdx,%rax
 a38:	48 c1 e0 03          	shl    $0x3,%rax
 a3c:	48 89 c2             	mov    %rax,%rdx
 a3f:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 a46:	48 01 d0             	add    %rdx,%rax
 a49:	f2 0f 10 80 d0 00 00 	movsd  0xd0(%rax),%xmm0
 a50:	00 
 a51:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 a57:	48 63 d0             	movslq %eax,%rdx
 a5a:	48 89 d0             	mov    %rdx,%rax
 a5d:	48 01 c0             	add    %rax,%rax
 a60:	48 01 d0             	add    %rdx,%rax
 a63:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 a6a:	00 
 a6b:	48 01 d0             	add    %rdx,%rax
 a6e:	48 c1 e0 03          	shl    $0x3,%rax
 a72:	48 89 c2             	mov    %rax,%rdx
 a75:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 a7c:	48 01 d0             	add    %rdx,%rax
 a7f:	48 8b 88 c8 00 00 00 	mov    0xc8(%rax),%rcx
 a86:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 a8c:	48 63 d0             	movslq %eax,%rdx
 a8f:	48 89 d0             	mov    %rdx,%rax
 a92:	48 01 c0             	add    %rax,%rax
 a95:	48 01 d0             	add    %rdx,%rax
 a98:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 a9f:	00 
 aa0:	48 01 d0             	add    %rdx,%rax
 aa3:	48 c1 e0 03          	shl    $0x3,%rax
 aa7:	48 89 c2             	mov    %rax,%rdx
 aaa:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 ab1:	48 01 d0             	add    %rdx,%rax
 ab4:	8b b8 c0 00 00 00    	mov    0xc0(%rax),%edi
 aba:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 ac0:	48 63 d0             	movslq %eax,%rdx
 ac3:	48 89 d0             	mov    %rdx,%rax
 ac6:	48 01 c0             	add    %rax,%rax
 ac9:	48 01 d0             	add    %rdx,%rax
 acc:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 ad3:	00 
 ad4:	48 01 d0             	add    %rdx,%rax
 ad7:	48 c1 e0 03          	shl    $0x3,%rax
 adb:	48 89 c2             	mov    %rax,%rdx
 ade:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 ae5:	48 01 d0             	add    %rdx,%rax
 ae8:	4c 8d 40 40          	lea    0x40(%rax),%r8
 aec:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 af2:	48 63 d0             	movslq %eax,%rdx
 af5:	48 89 d0             	mov    %rdx,%rax
 af8:	48 01 c0             	add    %rax,%rax
 afb:	48 01 d0             	add    %rdx,%rax
 afe:	48 8d 14 c5 00 00 00 	lea    0x0(,%rax,8),%rdx
 b05:	00 
 b06:	48 01 d0             	add    %rdx,%rax
 b09:	48 c1 e0 03          	shl    $0x3,%rax
 b0d:	48 89 c2             	mov    %rax,%rdx
 b10:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 b17:	48 01 d0             	add    %rdx,%rax
 b1a:	49 89 c2             	mov    %rax,%r10
 b1d:	8b 95 8c fe ff ff    	mov    -0x174(%rbp),%edx
 b23:	48 8b 85 b8 fe ff ff 	mov    -0x148(%rbp),%rax
 b2a:	48 83 ec 08          	sub    $0x8,%rsp
 b2e:	48 8d b5 d0 fe ff ff 	lea    -0x130(%rbp),%rsi
 b35:	56                   	push   %rsi
 b36:	66 0f 28 c8          	movapd %xmm0,%xmm1
 b3a:	66 48 0f 6e c1       	movq   %rcx,%xmm0
 b3f:	41 89 f9             	mov    %edi,%r9d
 b42:	4c 89 d1             	mov    %r10,%rcx
 b45:	48 8d 35 00 00 00 00 	lea    0x0(%rip),%rsi        # b4c <main+0x9b2>
 b4c:	48 89 c7             	mov    %rax,%rdi
 b4f:	b8 02 00 00 00       	mov    $0x2,%eax
 b54:	e8 00 00 00 00       	call   b59 <main+0x9bf>
 b59:	48 83 c4 10          	add    $0x10,%rsp
 b5d:	83 85 80 fe ff ff 01 	addl   $0x1,-0x180(%rbp)
 b64:	8b 85 80 fe ff ff    	mov    -0x180(%rbp),%eax
 b6a:	3b 85 74 fe ff ff    	cmp    -0x18c(%rbp),%eax
 b70:	0f 8c a5 fe ff ff    	jl     a1b <main+0x881>
 b76:	48 8b 85 b8 fe ff ff 	mov    -0x148(%rbp),%rax
 b7d:	48 89 c7             	mov    %rax,%rdi
 b80:	e8 00 00 00 00       	call   b85 <main+0x9eb>
 b85:	48 8d 05 00 00 00 00 	lea    0x0(%rip),%rax        # b8c <main+0x9f2>
 b8c:	48 89 c7             	mov    %rax,%rdi
 b8f:	e8 00 00 00 00       	call   b94 <main+0x9fa>
 b94:	48 8b 85 a8 fe ff ff 	mov    -0x158(%rbp),%rax
 b9b:	48 89 c7             	mov    %rax,%rdi
 b9e:	e8 00 00 00 00       	call   ba3 <main+0xa09>
 ba3:	48 8b 85 90 fe ff ff 	mov    -0x170(%rbp),%rax
 baa:	48 89 c7             	mov    %rax,%rdi
 bad:	e8 00 00 00 00       	call   bb2 <main+0xa18>
 bb2:	b8 00 00 00 00       	mov    $0x0,%eax
 bb7:	48 8b 55 f8          	mov    -0x8(%rbp),%rdx
 bbb:	64 48 2b 14 25 28 00 	sub    %fs:0x28,%rdx
 bc2:	00 00 
 bc4:	74 05                	je     bcb <main+0xa31>
 bc6:	e8 00 00 00 00       	call   bcb <main+0xa31>
 bcb:	c9                   	leave  
 bcc:	c3                   	ret    
