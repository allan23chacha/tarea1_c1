	.file	"main.c"
	.text
	.section	.rodata
.LC0:
	.string	"r"
.LC1:
	.string	","
	.text
	.globl	obtener_ultimo_num_factura
	.type	obtener_ultimo_num_factura, @function
obtener_ultimo_num_factura:
.LFB6:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$576, %rsp
	movq	%rdi, -568(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	-568(%rbp), %rax
	leaq	.LC0(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -544(%rbp)
	cmpq	$0, -544(%rbp)
	jne	.L2
	movl	$0, %eax
	jmp	.L7
.L2:
	movl	$0, -552(%rbp)
	jmp	.L4
.L6:
	leaq	-528(%rbp), %rax
	movq	%rax, %rdi
	call	strlen@PLT
	cmpq	$1, %rax
	ja	.L5
	jmp	.L4
.L5:
	leaq	-528(%rbp), %rax
	leaq	.LC1(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strtok@PLT
	movq	%rax, -536(%rbp)
	cmpq	$0, -536(%rbp)
	je	.L4
	movq	-536(%rbp), %rax
	movq	%rax, %rdi
	call	atoi@PLT
	movl	%eax, -548(%rbp)
	movl	-548(%rbp), %eax
	cmpl	-552(%rbp), %eax
	jle	.L4
	movl	-548(%rbp), %eax
	movl	%eax, -552(%rbp)
.L4:
	movq	-544(%rbp), %rdx
	leaq	-528(%rbp), %rax
	movl	$512, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L6
	movq	-544(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
	movl	-552(%rbp), %eax
.L7:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L8
	call	__stack_chk_fail@PLT
.L8:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	obtener_ultimo_num_factura, .-obtener_ultimo_num_factura
	.section	.rodata
.LC2:
	.string	"%Y-%m-%d"
	.text
	.globl	fecha_actual
	.type	fecha_actual, @function
fecha_actual:
.LFB7:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$0, %edi
	call	time@PLT
	movq	%rax, -24(%rbp)
	leaq	-24(%rbp), %rax
	movq	%rax, %rdi
	call	localtime@PLT
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rdx
	movq	-48(%rbp), %rsi
	movq	-40(%rbp), %rax
	movq	%rdx, %rcx
	leaq	.LC2(%rip), %rdx
	movq	%rax, %rdi
	call	strftime@PLT
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L10
	call	__stack_chk_fail@PLT
.L10:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	fecha_actual, .-fecha_actual
	.section	.rodata
.LC3:
	.string	"data/vendedores.txt"
.LC4:
	.string	"data/producto.txt"
.LC5:
	.string	"No hay productos cargados."
	.align 8
.LC6:
	.string	"\nIngrese c\303\263digo del producto (o 'fin' para terminar): "
.LC7:
	.string	"fin"
.LC8:
	.string	"Producto no encontrado."
	.align 8
.LC9:
	.string	"Producto: %s | Stock: %d | Precio: %.2f\n"
.LC10:
	.string	"Cantidad a vender: "
.LC11:
	.string	"Cantidad inv\303\241lida."
.LC12:
	.string	"Stock insuficiente."
.LC13:
	.string	"Producto agregado."
.LC14:
	.string	"No se ingresaron productos."
.LC15:
	.string	"data/ventas.txt"
.LC16:
	.string	"\n=== FACTURA %d ===\n"
.LC17:
	.string	"Fecha: %s\n"
.LC19:
	.string	"%s | %s | %d x %.2f = %.2f\n"
.LC20:
	.string	"TOTAL: %.2f\n"
.LC21:
	.string	"\nConfirmar venta? (s/n): "
.LC22:
	.string	"Venta cancelada."
.LC23:
	.string	"a"
.LC24:
	.string	"Error abriendo ventas.txt"
.LC25:
	.string	"%d,%s,%s,%d,%.2f,%.2f,%s\n"
	.align 8
.LC26:
	.string	"\nVenta registrada correctamente."
	.text
	.globl	main
	.type	main, @function
main:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$416, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	leaq	-404(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	call	cargar_usuarios@PLT
	movq	%rax, -352(%rbp)
	movl	-404(%rbp), %edx
	movq	-352(%rbp), %rax
	movl	%edx, %esi
	movq	%rax, %rdi
	call	autenticar@PLT
	testl	%eax, %eax
	jne	.L12
	movq	-352(%rbp), %rax
	movq	%rax, %rdi
	call	liberar_usuarios@PLT
	movl	$0, %eax
	jmp	.L37
.L12:
	movq	-352(%rbp), %rax
	movq	%rax, %rdi
	call	liberar_usuarios@PLT
	leaq	-400(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	call	cargar_productos@PLT
	movq	%rax, -344(%rbp)
	cmpq	$0, -344(%rbp)
	jne	.L14
	leaq	.LC5(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movl	$1, %eax
	jmp	.L37
.L14:
	movq	$0, -368(%rbp)
	movl	$0, -396(%rbp)
.L24:
	leaq	.LC6(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	leaq	-272(%rbp), %rax
	movl	$256, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L39
	leaq	-272(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	testq	%rax, %rax
	je	.L17
	leaq	-272(%rbp), %rax
	movl	$10, %esi
	movq	%rax, %rdi
	call	strchr@PLT
	movb	$0, (%rax)
.L17:
	leaq	-272(%rbp), %rax
	leaq	.LC7(%rip), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	strcmp@PLT
	testl	%eax, %eax
	je	.L40
	movl	-400(%rbp), %ecx
	leaq	-272(%rbp), %rdx
	movq	-344(%rbp), %rax
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	buscar_producto_por_codigo@PLT
	movq	%rax, -336(%rbp)
	cmpq	$0, -336(%rbp)
	jne	.L19
	leaq	.LC8(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L20
.L19:
	movq	-336(%rbp), %rax
	movq	208(%rax), %rdx
	movq	-336(%rbp), %rax
	movl	192(%rax), %eax
	movq	-336(%rbp), %rcx
	addq	$64, %rcx
	movq	%rdx, %xmm0
	movl	%eax, %edx
	movq	%rcx, %rsi
	leaq	.LC9(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	leaq	.LC10(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	leaq	-272(%rbp), %rax
	movl	$256, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	je	.L41
	leaq	-272(%rbp), %rax
	movq	%rax, %rdi
	call	atoi@PLT
	movl	%eax, -380(%rbp)
	cmpl	$0, -380(%rbp)
	jg	.L22
	leaq	.LC11(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L20
.L22:
	movq	-336(%rbp), %rax
	movl	192(%rax), %eax
	cmpl	%eax, -380(%rbp)
	jle	.L23
	leaq	.LC12(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	jmp	.L20
.L23:
	movl	-396(%rbp), %eax
	addl	$1, %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	realloc@PLT
	movq	%rax, -368(%rbp)
	movq	-336(%rbp), %rcx
	movl	-396(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movl	$64, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	strncpy@PLT
	movq	-336(%rbp), %rax
	leaq	64(%rax), %rcx
	movl	-396(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	addq	$64, %rax
	movl	$128, %edx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	strncpy@PLT
	movl	-396(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rax, %rdx
	movl	-380(%rbp), %eax
	movl	%eax, 192(%rdx)
	movl	-396(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rax, %rdx
	movq	-336(%rbp), %rax
	movsd	200(%rax), %xmm0
	movsd	%xmm0, 200(%rdx)
	movl	-396(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rax, %rdx
	movq	-336(%rbp), %rax
	movsd	208(%rax), %xmm0
	movsd	%xmm0, 208(%rdx)
	addl	$1, -396(%rbp)
	leaq	.LC13(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
.L20:
	jmp	.L24
.L39:
	nop
	jmp	.L16
.L40:
	nop
	jmp	.L16
.L41:
	nop
.L16:
	cmpl	$0, -396(%rbp)
	jne	.L25
	leaq	.LC14(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movq	-344(%rbp), %rax
	movq	%rax, %rdi
	call	liberar_productos@PLT
	movl	$0, %eax
	jmp	.L37
.L25:
	leaq	.LC15(%rip), %rax
	movq	%rax, %rdi
	call	obtener_ultimo_num_factura
	movl	%eax, -376(%rbp)
	movl	-376(%rbp), %eax
	addl	$1, %eax
	movl	%eax, -372(%rbp)
	leaq	-304(%rbp), %rax
	movl	$32, %esi
	movq	%rax, %rdi
	call	fecha_actual
	movl	-372(%rbp), %eax
	movl	%eax, %esi
	leaq	.LC16(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	-304(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC17(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	pxor	%xmm0, %xmm0
	movsd	%xmm0, -360(%rbp)
	movl	$0, -392(%rbp)
	jmp	.L26
.L27:
	movl	-392(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movl	192(%rax), %eax
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%eax, %xmm1
	movl	-392(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movsd	208(%rax), %xmm0
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, -312(%rbp)
	movsd	-360(%rbp), %xmm0
	addsd	-312(%rbp), %xmm0
	movsd	%xmm0, -360(%rbp)
	movl	-392(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movq	208(%rax), %rcx
	movl	-392(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movl	192(%rax), %edx
	movl	-392(%rbp), %eax
	movslq	%eax, %rsi
	movq	%rsi, %rax
	addq	%rax, %rax
	addq	%rsi, %rax
	leaq	0(,%rax,8), %rsi
	addq	%rsi, %rax
	salq	$3, %rax
	movq	%rax, %rsi
	movq	-368(%rbp), %rax
	addq	%rsi, %rax
	leaq	64(%rax), %rsi
	movl	-392(%rbp), %eax
	movslq	%eax, %rdi
	movq	%rdi, %rax
	addq	%rax, %rax
	addq	%rdi, %rax
	leaq	0(,%rax,8), %rdi
	addq	%rdi, %rax
	salq	$3, %rax
	movq	%rax, %rdi
	movq	-368(%rbp), %rax
	addq	%rdi, %rax
	movsd	-312(%rbp), %xmm0
	movapd	%xmm0, %xmm1
	movq	%rcx, %xmm0
	movl	%edx, %ecx
	movq	%rsi, %rdx
	movq	%rax, %rsi
	leaq	.LC19(%rip), %rax
	movq	%rax, %rdi
	movl	$2, %eax
	call	printf@PLT
	addl	$1, -392(%rbp)
.L26:
	movl	-392(%rbp), %eax
	cmpl	-396(%rbp), %eax
	jl	.L27
	movq	-360(%rbp), %rax
	movq	%rax, %xmm0
	leaq	.LC20(%rip), %rax
	movq	%rax, %rdi
	movl	$1, %eax
	call	printf@PLT
	leaq	.LC21(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	stdin(%rip), %rdx
	leaq	-272(%rbp), %rax
	movl	$256, %esi
	movq	%rax, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L28
	movl	$0, %eax
	jmp	.L37
.L28:
	movzbl	-272(%rbp), %eax
	cmpb	$115, %al
	je	.L29
	movzbl	-272(%rbp), %eax
	cmpb	$83, %al
	je	.L29
	leaq	.LC22(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movq	-344(%rbp), %rax
	movq	%rax, %rdi
	call	liberar_productos@PLT
	movq	-368(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	movl	$0, %eax
	jmp	.L37
.L29:
	movl	$0, -388(%rbp)
	jmp	.L30
.L32:
	movl	-388(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdx
	movl	-400(%rbp), %ecx
	movq	-344(%rbp), %rax
	movl	%ecx, %esi
	movq	%rax, %rdi
	call	buscar_producto_por_codigo@PLT
	movq	%rax, -320(%rbp)
	cmpq	$0, -320(%rbp)
	je	.L31
	movq	-320(%rbp), %rax
	movl	192(%rax), %ecx
	movl	-388(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movl	192(%rax), %eax
	subl	%eax, %ecx
	movl	%ecx, %edx
	movq	-320(%rbp), %rax
	movl	%edx, 192(%rax)
.L31:
	addl	$1, -388(%rbp)
.L30:
	movl	-388(%rbp), %eax
	cmpl	-396(%rbp), %eax
	jl	.L32
	movl	-400(%rbp), %edx
	movq	-344(%rbp), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	call	guardar_productos@PLT
	leaq	.LC23(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC15(%rip), %rax
	movq	%rax, %rdi
	call	fopen@PLT
	movq	%rax, -328(%rbp)
	cmpq	$0, -328(%rbp)
	jne	.L33
	leaq	.LC24(%rip), %rax
	movq	%rax, %rdi
	call	perror@PLT
	jmp	.L34
.L33:
	movl	$0, -384(%rbp)
	jmp	.L35
.L36:
	movl	-384(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movsd	208(%rax), %xmm0
	movl	-384(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movq	200(%rax), %rcx
	movl	-384(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movl	192(%rax), %edi
	movl	-384(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	leaq	64(%rax), %r8
	movl	-384(%rbp), %eax
	movslq	%eax, %rdx
	movq	%rdx, %rax
	addq	%rax, %rax
	addq	%rdx, %rax
	leaq	0(,%rax,8), %rdx
	addq	%rdx, %rax
	salq	$3, %rax
	movq	%rax, %rdx
	movq	-368(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %r10
	movl	-372(%rbp), %edx
	movq	-328(%rbp), %rax
	subq	$8, %rsp
	leaq	-304(%rbp), %rsi
	pushq	%rsi
	movapd	%xmm0, %xmm1
	movq	%rcx, %xmm0
	movl	%edi, %r9d
	movq	%r10, %rcx
	leaq	.LC25(%rip), %rsi
	movq	%rax, %rdi
	movl	$2, %eax
	call	fprintf@PLT
	addq	$16, %rsp
	addl	$1, -384(%rbp)
.L35:
	movl	-384(%rbp), %eax
	cmpl	-396(%rbp), %eax
	jl	.L36
	movq	-328(%rbp), %rax
	movq	%rax, %rdi
	call	fclose@PLT
.L34:
	leaq	.LC26(%rip), %rax
	movq	%rax, %rdi
	call	puts@PLT
	movq	-344(%rbp), %rax
	movq	%rax, %rdi
	call	liberar_productos@PLT
	movq	-368(%rbp), %rax
	movq	%rax, %rdi
	call	free@PLT
	movl	$0, %eax
.L37:
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L38
	call	__stack_chk_fail@PLT
.L38:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	main, .-main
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
