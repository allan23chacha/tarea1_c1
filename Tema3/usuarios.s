	.file	"usuarios.c"
	.text
	.section	.rodata
.LC0:
	.string	"r"
.LC1:
	.string	","
	.text
	.globl	cargar_usuarios
	.type	cargar_usuarios, @function
cargar_usuarios:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$336, %rsp
	movq	%rdi, -328(%rbp)
	movq	%rsi, -336(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	-328(%rbp), %rax
	leaq	.LC0(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -304(%rbp)
	cmpq	$0, -304(%rbp)
	jne	.L2
	movq	-336(%rbp), %rax
	movl	$0, (%rax)
	movl	$0, %eax
	jmp	.L11
.L2:
	movq	$0, -312(%rbp)
	movl	$0, -316(%rbp)
	jmp	.L4
.L10:
	leaq	-272(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	testq	%rax, %rax
	je	.L5
	leaq	-272(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	movb	$0, (%rax)
.L5:
	leaq	-272(%rbp), %rax
	leaq	.LC1(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strtok@PLT
	movq	%rax, -296(%rbp)
	leaq	.LC1(%rip), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	strtok@PLT
	movq	%rax, -288(%rbp)
	leaq	.LC1(%rip), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	strtok@PLT
	movq	%rax, -280(%rbp)
	cmpq	$0, -296(%rbp)
	je	.L4
	cmpq	$0, -288(%rbp)
	jne	.L7
	jmp	.L4
.L7:
	movl	-316(%rbp), %eax
	addl	$1, %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	realloc@PLT
	movq	%rax, -312(%rbp)
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rcx
	movq	-296(%rbp), %rax
	movl	$31, %edx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	strncpy@PLT
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	movb	$0, 31(%rax)
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	leaq	32(%rax), %rcx
	movq	-288(%rbp), %rax
	movl	$31, %edx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	strncpy@PLT
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	movb	$0, 63(%rax)
	cmpq	$0, -280(%rbp)
	je	.L8
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	leaq	64(%rax), %rcx
	movq	-280(%rbp), %rax
	movl	$63, %edx
	movq	%rax, %rsi
	movq	%rcx, %rdi
	call	strncpy@PLT
	jmp	.L9
.L8:
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	movb	$0, 64(%rax)
.L9:
	movl	-316(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-312(%rbp), %rax
	addq	%rdx, %rax
	movb	$0, 127(%rax)
	addl	$1, -316(%rbp)
.L4:
	movq	-304(%rbp), %rdx
	leaq	-272(%rbp), %rax
	movl	$256, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L10
	movq	-304(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	movq	-336(%rbp), %rax
	movl	-316(%rbp), %edx
	movl	%edx, (%rax)
	movq	-312(%rbp), %rax
.L11:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L12
	call	__stack_chk_fail@PLT
.L12:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	cargar_usuarios, .-cargar_usuarios
	.globl	liberar_usuarios
	.type	liberar_usuarios, @function
liberar_usuarios:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	cmpq	$0, -8(%rbp)
	je	.L15
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
.L15:
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	liberar_usuarios, .-liberar_usuarios
	.section	.rodata
.LC2:
	.string	"No hay usuarios cargados."
.LC3:
	.string	"Usuario: "
.LC4:
	.string	"Clave: "
.LC5:
	.string	"Bienvenido, %s\n"
	.align 8
.LC6:
	.string	"Credenciales incorrectas. Intento %d/3\n"
	.align 8
.LC7:
	.string	"Demasiados intentos. Cerrando programa."
	.text
	.globl	autenticar
	.type	autenticar, @function
autenticar:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$112, %rsp
	movq	%rdi, -104(%rbp)
	movl	%esi, -108(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	cmpq	$0, -104(%rbp)
	je	.L17
	cmpl	$0, -108(%rbp)
	jne	.L18
.L17:
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$0, %eax
	jmp	.L29
.L18:
	movl	$1, -88(%rbp)
	jmp	.L20
.L28:
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	leaq	-80(%rbp), %rax
	movl	$32, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L21
	movl	$0, %eax
	jmp	.L29
.L21:
	leaq	-80(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	testq	%rax, %rax
	je	.L22
	leaq	-80(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	movb	$0, (%rax)
.L22:
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	leaq	-48(%rbp), %rax
	movl	$32, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L23
	movl	$0, %eax
	jmp	.L29
.L23:
	leaq	-48(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	testq	%rax, %rax
	je	.L24
	leaq	-48(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	movb	$0, (%rax)
.L24:
	movl	$0, -84(%rbp)
	jmp	.L25
.L27:
	movl	-84(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-104(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdx
	leaq	-80(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L26
	movl	-84(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-104(%rbp), %rax
	addq	%rdx, %rax
	leaq	32(%rax), %rdx
	leaq	-48(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	jne	.L26
	movl	-84(%rbp), %eax
	cltq
	salq	$7, %rax
	movq	%rax, %rdx
	movq	-104(%rbp), %rax
	addq	%rdx, %rax
	addq	$64, %rax
	movq	%rax, %rsi
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$1, %eax
	jmp	.L29
.L26:
	addl	$1, -84(%rbp)
.L25:
	movl	-84(%rbp), %eax
	cmpl	-108(%rbp), %eax
	jl	.L27
	movl	-88(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	addl	$1, -88(%rbp)
.L20:
	cmpl	$3, -88(%rbp)
	jle	.L28
	leaq	.LC7(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$0, %eax
.L29:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L30
	call	__stack_chk_fail@PLT
.L30:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	autenticar, .-autenticar
	.ident	"GCC: (Ubuntu 11.4.0-1ubuntu1~22.04.2) 11.4.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
