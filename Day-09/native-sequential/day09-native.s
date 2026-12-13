	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 0	sdk_version 15, 4
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ## -- Begin function main
LCPI0_0:
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.byte	35                              ## 0x23
	.space	1
	.space	1
	.space	1
	.space	1
	.space	1
	.space	1
	.space	1
	.space	1
	.section	__TEXT,__literal4,4byte_literals
	.p2align	2, 0x0
LCPI0_1:
	.long	1                               ## 0x1
	.section	__TEXT,__literal8,8byte_literals
	.p2align	3, 0x0
LCPI0_2:
	.quad	0x41cdcd6500000000              ## double 1.0E+9
	.section	__TEXT,__const
LCPI0_3:
	.byte	35                              ## 0x23
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	4, 0x90
_main:                                  ## @main
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$600, %rsp                      ## imm = 0x258
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	movq	___stack_chk_guard@GOTPCREL(%rip), %rax
	movq	(%rax), %rax
	movq	%rax, -48(%rbp)
	leaq	L_.str(%rip), %rdi
	leaq	L_.str.1(%rip), %rsi
	callq	_fopen
	testq	%rax, %rax
	je	LBB0_160
## %bb.1:
	movq	%rax, %r14
	leaq	_grid(%rip), %rdi
	movl	$65536, %edx                    ## imm = 0x10000
	movl	$46, %esi
	callq	_memset
	movl	$0, _rows(%rip)
	movl	$0, _cols(%rip)
	leaq	-560(%rbp), %rdi
	movl	$512, %esi                      ## imm = 0x200
	movq	%r14, %rdx
	callq	_fgets
	testq	%rax, %rax
	je	LBB0_6
## %bb.2:
	leaq	L_.str.2(%rip), %r15
	leaq	-560(%rbp), %r12
	jmp	LBB0_4
	.p2align	4, 0x90
LBB0_3:                                 ##   in Loop: Header=BB0_4 Depth=1
	movslq	_rows(%rip), %rbx
	movq	%rbx, %rdi
	shlq	$8, %rdi
	leaq	_grid(%rip), %rcx
	addq	%rcx, %rdi
	movslq	%eax, %rdx
	movq	%r12, %rsi
	callq	_memcpy
	leal	1(%rbx), %eax
	movl	%eax, _rows(%rip)
	movq	%r12, %rdi
	movl	$512, %esi                      ## imm = 0x200
	movq	%r14, %rdx
	callq	_fgets
	testq	%rax, %rax
	je	LBB0_6
LBB0_4:                                 ## =>This Inner Loop Header: Depth=1
	movq	%r12, %rdi
	movq	%r15, %rsi
	callq	_strcspn
	movb	$0, -560(%rbp,%rax)
	movq	%r12, %rdi
	callq	_strlen
	cmpl	$0, _cols(%rip)
	jne	LBB0_3
## %bb.5:                               ##   in Loop: Header=BB0_4 Depth=1
	movl	%eax, _cols(%rip)
	jmp	LBB0_3
LBB0_6:
	movq	%r14, %rdi
	callq	_fclose
	movslq	_rows(%rip), %rsi
	testq	%rsi, %rsi
	setg	%al
	movl	_cols(%rip), %edx
	movslq	%edx, %r8
	testl	%edx, %edx
	setg	%cl
	andb	%al, %cl
	xorl	%r14d, %r14d
	movl	$0, %r11d
	cmpb	$1, %cl
	jne	LBB0_16
## %bb.7:
	movl	%edx, %eax
	movl	%eax, %ecx
	andl	$2147483616, %ecx               ## imm = 0x7FFFFFE0
	xorl	%edi, %edi
	leaq	_grid+24(%rip), %r9
	leaq	_grid(%rip), %r10
	vpbroadcastb	LCPI0_3(%rip), %xmm0    ## xmm0 = [35,35,35,35,35,35,35,35,35,35,35,35,35,35,35,35]
	vpbroadcastd	LCPI0_1(%rip), %ymm1    ## ymm1 = [1,1,1,1,1,1,1,1]
	xorl	%r11d, %r11d
	jmp	LBB0_9
	.p2align	4, 0x90
LBB0_8:                                 ##   in Loop: Header=BB0_9 Depth=1
	incq	%rdi
	addq	$256, %r9                       ## imm = 0x100
	addq	$256, %r10                      ## imm = 0x100
	cmpq	%rsi, %rdi
	je	LBB0_16
LBB0_9:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_12 Depth 2
                                        ##     Child Loop BB0_15 Depth 2
	cmpl	$32, %eax
	jae	LBB0_11
## %bb.10:                              ##   in Loop: Header=BB0_9 Depth=1
	xorl	%ebx, %ebx
	jmp	LBB0_14
	.p2align	4, 0x90
LBB0_11:                                ##   in Loop: Header=BB0_9 Depth=1
	vmovd	%r11d, %xmm2
	vpxor	%xmm3, %xmm3, %xmm3
	xorl	%r11d, %r11d
	vpxor	%xmm4, %xmm4, %xmm4
	vpxor	%xmm5, %xmm5, %xmm5
	.p2align	4, 0x90
LBB0_12:                                ##   Parent Loop BB0_9 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	vmovq	-24(%r9,%r11), %xmm6            ## xmm6 = mem[0],zero
	vmovq	-16(%r9,%r11), %xmm7            ## xmm7 = mem[0],zero
	vmovq	-8(%r9,%r11), %xmm8             ## xmm8 = mem[0],zero
	vmovq	(%r9,%r11), %xmm9               ## xmm9 = mem[0],zero
	vpcmpeqb	%xmm0, %xmm6, %xmm6
	vpmovzxbd	%xmm6, %ymm6            ## ymm6 = xmm6[0],zero,zero,zero,xmm6[1],zero,zero,zero,xmm6[2],zero,zero,zero,xmm6[3],zero,zero,zero,xmm6[4],zero,zero,zero,xmm6[5],zero,zero,zero,xmm6[6],zero,zero,zero,xmm6[7],zero,zero,zero
	vpand	%ymm1, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm2, %ymm2
	vpcmpeqb	%xmm0, %xmm7, %xmm6
	vpmovzxbd	%xmm6, %ymm6            ## ymm6 = xmm6[0],zero,zero,zero,xmm6[1],zero,zero,zero,xmm6[2],zero,zero,zero,xmm6[3],zero,zero,zero,xmm6[4],zero,zero,zero,xmm6[5],zero,zero,zero,xmm6[6],zero,zero,zero,xmm6[7],zero,zero,zero
	vpand	%ymm1, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm3, %ymm3
	vpcmpeqb	%xmm0, %xmm8, %xmm6
	vpmovzxbd	%xmm6, %ymm6            ## ymm6 = xmm6[0],zero,zero,zero,xmm6[1],zero,zero,zero,xmm6[2],zero,zero,zero,xmm6[3],zero,zero,zero,xmm6[4],zero,zero,zero,xmm6[5],zero,zero,zero,xmm6[6],zero,zero,zero,xmm6[7],zero,zero,zero
	vpand	%ymm1, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm4, %ymm4
	vpcmpeqb	%xmm0, %xmm9, %xmm6
	vpmovzxbd	%xmm6, %ymm6            ## ymm6 = xmm6[0],zero,zero,zero,xmm6[1],zero,zero,zero,xmm6[2],zero,zero,zero,xmm6[3],zero,zero,zero,xmm6[4],zero,zero,zero,xmm6[5],zero,zero,zero,xmm6[6],zero,zero,zero,xmm6[7],zero,zero,zero
	vpand	%ymm1, %ymm6, %ymm6
	vpaddd	%ymm6, %ymm5, %ymm5
	addq	$32, %r11
	cmpq	%r11, %rcx
	jne	LBB0_12
## %bb.13:                              ##   in Loop: Header=BB0_9 Depth=1
	vpaddd	%ymm2, %ymm3, %ymm2
	vpaddd	%ymm2, %ymm4, %ymm2
	vpaddd	%ymm2, %ymm5, %ymm2
	vextracti128	$1, %ymm2, %xmm3
	vpaddd	%xmm3, %xmm2, %xmm2
	vpshufd	$238, %xmm2, %xmm3              ## xmm3 = xmm2[2,3,2,3]
	vpaddd	%xmm3, %xmm2, %xmm2
	vpshufd	$85, %xmm2, %xmm3               ## xmm3 = xmm2[1,1,1,1]
	vpaddd	%xmm3, %xmm2, %xmm2
	vmovd	%xmm2, %r11d
	movq	%rcx, %rbx
	cmpl	%eax, %ecx
	je	LBB0_8
LBB0_14:                                ##   in Loop: Header=BB0_9 Depth=1
	movq	%rax, %r15
	subq	%rbx, %r15
	addq	%r10, %rbx
	xorl	%r12d, %r12d
	.p2align	4, 0x90
LBB0_15:                                ##   Parent Loop BB0_9 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	xorl	%r13d, %r13d
	cmpb	$35, (%rbx,%r12)
	sete	%r13b
	addl	%r13d, %r11d
	incq	%r12
	cmpq	%r12, %r15
	jne	LBB0_15
	jmp	LBB0_8
LBB0_16:
	imulq	%rsi, %r8
	movslq	%r11d, %rcx
	subq	%rcx, %r8
	movq	%r8, _total_tile_count(%rip)
	leaq	L_.str.3(%rip), %rdi
                                        ## kill: def $esi killed $esi killed $rsi
                                        ## kill: def $ecx killed $ecx killed $rcx
	xorl	%eax, %eax
	vzeroupper
	callq	_printf
	movl	$0, _damaged_count(%rip)
	movslq	_rows(%rip), %rax
	testq	%rax, %rax
	jle	LBB0_29
## %bb.17:
	movslq	_cols(%rip), %rcx
	testq	%rcx, %rcx
	jle	LBB0_29
## %bb.18:
	movl	%ecx, %edx
	andl	$2147483646, %edx               ## imm = 0x7FFFFFFE
	xorl	%esi, %esi
	leaq	_grid+1(%rip), %rdi
	leaq	_grid(%rip), %r8
	leaq	_damaged_row(%rip), %r9
	leaq	_damaged_col(%rip), %r10
	xorl	%r14d, %r14d
	jmp	LBB0_20
	.p2align	4, 0x90
LBB0_19:                                ##   in Loop: Header=BB0_20 Depth=1
	incq	%rsi
	addq	$256, %rdi                      ## imm = 0x100
	cmpq	%rax, %rsi
	je	LBB0_29
LBB0_20:                                ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_25 Depth 2
	xorl	%r11d, %r11d
	cmpl	$1, %ecx
	jne	LBB0_25
LBB0_21:                                ##   in Loop: Header=BB0_20 Depth=1
	testb	$1, %cl
	je	LBB0_19
## %bb.22:                              ##   in Loop: Header=BB0_20 Depth=1
	movq	%rsi, %rbx
	shlq	$8, %rbx
	addq	%r8, %rbx
	cmpb	$46, (%r11,%rbx)
	jne	LBB0_19
## %bb.23:                              ##   in Loop: Header=BB0_20 Depth=1
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	movl	%r11d, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	jmp	LBB0_19
	.p2align	4, 0x90
LBB0_24:                                ##   in Loop: Header=BB0_25 Depth=2
	addq	$2, %r11
	cmpq	%r11, %rdx
	je	LBB0_21
LBB0_25:                                ##   Parent Loop BB0_20 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	cmpb	$46, -1(%rdi,%r11)
	jne	LBB0_26
## %bb.27:                              ##   in Loop: Header=BB0_25 Depth=2
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	movl	%r11d, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_24
	jmp	LBB0_28
	.p2align	4, 0x90
LBB0_26:                                ##   in Loop: Header=BB0_25 Depth=2
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_24
LBB0_28:                                ##   in Loop: Header=BB0_25 Depth=2
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	leal	1(%r11), %ebx
	movl	%ebx, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	jmp	LBB0_24
LBB0_29:
	leaq	L_.str.4(%rip), %rdi
	xorl	%r12d, %r12d
	movl	%r14d, %esi
	xorl	%eax, %eax
	callq	_printf
	movslq	_rows(%rip), %rax
	movq	%rax, -624(%rbp)                ## 8-byte Spill
	testq	%rax, %rax
	setle	%cl
	movl	_cols(%rip), %eax
	testl	%eax, %eax
	setle	%dl
	orb	%cl, %dl
	je	LBB0_67
LBB0_30:
	leaq	L_.str.5(%rip), %rdi
	xorl	%ebx, %ebx
	movl	%r12d, %esi
	xorl	%eax, %eax
	callq	_printf
	movslq	_rows(%rip), %rax
	movq	%rax, -576(%rbp)                ## 8-byte Spill
	testq	%rax, %rax
	jle	LBB0_92
## %bb.31:
	movslq	_cols(%rip), %rcx
	testq	%rcx, %rcx
	jle	LBB0_92
## %bb.32:
	movl	%ecx, %edx
	andl	$2147483646, %edx               ## imm = 0x7FFFFFFE
	leaq	_grid+1(%rip), %rdi
	movl	$1001, %r8d                     ## imm = 0x3E9
	xorl	%r9d, %r9d
	leaq	LJTI0_1(%rip), %r11
	leaq	LJTI0_0(%rip), %r14
	xorl	%r15d, %r15d
	jmp	LBB0_36
LBB0_33:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$3, %r9d
	.p2align	4, 0x90
LBB0_34:                                ##   in Loop: Header=BB0_36 Depth=1
	imulq	$1000, %r12, %rsi               ## imm = 0x3E8
	addq	%r13, %rsi
	imulq	%r9, %rsi
	addq	%r15, %rsi
	movq	%rsi, %r15
LBB0_35:                                ##   in Loop: Header=BB0_36 Depth=1
	addq	$256, %rdi                      ## imm = 0x100
	incq	%r8
	movq	%r13, %r9
	cmpq	-576(%rbp), %r13                ## 8-byte Folded Reload
	je	LBB0_93
LBB0_36:                                ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_45 Depth 2
	cmpl	$1, %ecx
	jne	LBB0_42
## %bb.37:                              ##   in Loop: Header=BB0_36 Depth=1
	xorl	%r12d, %r12d
LBB0_38:                                ##   in Loop: Header=BB0_36 Depth=1
	leaq	1(%r9), %r13
	movq	%r15, %rsi
	testb	$1, %cl
	je	LBB0_35
## %bb.39:                              ##   in Loop: Header=BB0_36 Depth=1
	shlq	$8, %r9
	leaq	_grid(%rip), %rax
	addq	%rax, %r9
	movzbl	(%r12,%r9), %eax
	leal	-45(%rax), %esi
	cmpl	$31, %esi
	ja	LBB0_62
## %bb.40:                              ##   in Loop: Header=BB0_36 Depth=1
	leaq	LJTI0_2(%rip), %r9
	movslq	(%r9,%rsi,4), %rax
	addq	%r9, %rax
	jmpq	*%rax
LBB0_41:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$7, %r9d
	jmp	LBB0_34
	.p2align	4, 0x90
LBB0_42:                                ##   in Loop: Header=BB0_36 Depth=1
	movq	%r8, %rsi
	xorl	%r12d, %r12d
	jmp	LBB0_45
LBB0_43:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$3, %r10d
	.p2align	4, 0x90
LBB0_44:                                ##   in Loop: Header=BB0_45 Depth=2
	leaq	-1000(%rsi), %rax
	imulq	%rax, %r13
	addq	%r13, %r15
	imulq	%rsi, %r10
	addq	%r10, %r15
	addq	$2, %r12
	addq	$2000, %rsi                     ## imm = 0x7D0
	cmpq	%r12, %rdx
	je	LBB0_38
LBB0_45:                                ##   Parent Loop BB0_36 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	movzbl	-1(%rdi,%r12), %r10d
	leal	-45(%r10), %eax
	cmpl	$31, %eax
	ja	LBB0_48
## %bb.46:                              ##   in Loop: Header=BB0_45 Depth=2
	movslq	(%r14,%rax,4), %rax
	addq	%r14, %rax
	jmpq	*%rax
LBB0_47:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$3, %r13d
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	jbe	LBB0_54
	jmp	LBB0_59
	.p2align	4, 0x90
LBB0_48:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$2, %r13d
	cmpl	$124, %r10d
	je	LBB0_53
LBB0_49:                                ##   in Loop: Header=BB0_45 Depth=2
	xorl	%r13d, %r13d
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	jbe	LBB0_54
	.p2align	4, 0x90
LBB0_59:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$2, %r10d
	cmpl	$124, %eax
	je	LBB0_44
	jmp	LBB0_60
LBB0_50:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$11, %r13d
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	jbe	LBB0_54
	jmp	LBB0_59
LBB0_51:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$5, %r13d
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	jbe	LBB0_54
	jmp	LBB0_59
LBB0_52:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$7, %r13d
	.p2align	4, 0x90
LBB0_53:                                ##   in Loop: Header=BB0_45 Depth=2
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	ja	LBB0_59
LBB0_54:                                ##   in Loop: Header=BB0_45 Depth=2
	movslq	(%r11,%r10,4), %rax
	addq	%r11, %rax
	jmpq	*%rax
LBB0_55:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$7, %r10d
	jmp	LBB0_44
LBB0_60:                                ##   in Loop: Header=BB0_45 Depth=2
	xorl	%r10d, %r10d
	jmp	LBB0_44
LBB0_56:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$11, %r10d
	jmp	LBB0_44
LBB0_57:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$5, %r10d
	jmp	LBB0_44
LBB0_58:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$13, %r13d
	movzbl	(%rdi,%r12), %eax
	leal	-45(%rax), %r10d
	cmpl	$31, %r10d
	jbe	LBB0_54
	jmp	LBB0_59
LBB0_61:                                ##   in Loop: Header=BB0_45 Depth=2
	movl	$13, %r10d
	jmp	LBB0_44
LBB0_62:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$2, %r9d
	cmpl	$124, %eax
	je	LBB0_34
LBB0_63:                                ##   in Loop: Header=BB0_36 Depth=1
	xorl	%r9d, %r9d
	jmp	LBB0_34
LBB0_64:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$11, %r9d
	jmp	LBB0_34
LBB0_65:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$5, %r9d
	jmp	LBB0_34
LBB0_66:                                ##   in Loop: Header=BB0_36 Depth=1
	movl	$13, %r9d
	jmp	LBB0_34
LBB0_92:
	xorl	%esi, %esi
LBB0_93:
	leaq	L_.str.6(%rip), %rdi
	xorl	%eax, %eax
	callq	_printf
	movl	$0, _damaged_count(%rip)
	movslq	_rows(%rip), %rax
	testq	%rax, %rax
	jle	LBB0_106
## %bb.94:
	movslq	_cols(%rip), %rcx
	testq	%rcx, %rcx
	jle	LBB0_106
## %bb.95:
	movl	%ecx, %edx
	andl	$2147483646, %edx               ## imm = 0x7FFFFFFE
	xorl	%esi, %esi
	leaq	_grid+1(%rip), %rdi
	leaq	_grid(%rip), %r8
	leaq	_damaged_row(%rip), %r9
	leaq	_damaged_col(%rip), %r10
	xorl	%ebx, %ebx
	jmp	LBB0_97
	.p2align	4, 0x90
LBB0_96:                                ##   in Loop: Header=BB0_97 Depth=1
	incq	%rsi
	addq	$256, %rdi                      ## imm = 0x100
	cmpq	%rax, %rsi
	je	LBB0_106
LBB0_97:                                ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_102 Depth 2
	xorl	%r11d, %r11d
	cmpl	$1, %ecx
	jne	LBB0_102
LBB0_98:                                ##   in Loop: Header=BB0_97 Depth=1
	testb	$1, %cl
	je	LBB0_96
## %bb.99:                              ##   in Loop: Header=BB0_97 Depth=1
	movq	%rsi, %r14
	shlq	$8, %r14
	addq	%r8, %r14
	cmpb	$46, (%r11,%r14)
	jne	LBB0_96
## %bb.100:                             ##   in Loop: Header=BB0_97 Depth=1
	movslq	%ebx, %rbx
	movl	%esi, (%r9,%rbx,4)
	movl	%r11d, (%r10,%rbx,4)
	incl	%ebx
	movl	%ebx, _damaged_count(%rip)
	jmp	LBB0_96
	.p2align	4, 0x90
LBB0_101:                               ##   in Loop: Header=BB0_102 Depth=2
	addq	$2, %r11
	cmpq	%r11, %rdx
	je	LBB0_98
LBB0_102:                               ##   Parent Loop BB0_97 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	cmpb	$46, -1(%rdi,%r11)
	jne	LBB0_103
## %bb.104:                             ##   in Loop: Header=BB0_102 Depth=2
	movslq	%ebx, %rbx
	movl	%esi, (%r9,%rbx,4)
	movl	%r11d, (%r10,%rbx,4)
	incl	%ebx
	movl	%ebx, _damaged_count(%rip)
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_101
	jmp	LBB0_105
	.p2align	4, 0x90
LBB0_103:                               ##   in Loop: Header=BB0_102 Depth=2
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_101
LBB0_105:                               ##   in Loop: Header=BB0_102 Depth=2
	movslq	%ebx, %rbx
	movl	%esi, (%r9,%rbx,4)
	leal	1(%r11), %r14d
	movl	%r14d, (%r10,%rbx,4)
	incl	%ebx
	movl	%ebx, _damaged_count(%rip)
	jmp	LBB0_101
LBB0_106:
	leaq	L_.str.4(%rip), %rdi
	xorl	%r14d, %r14d
	movl	%ebx, %esi
	xorl	%eax, %eax
	callq	_printf
	leaq	-608(%rbp), %rsi
	movl	$6, %edi
	callq	_clock_gettime
	xorl	%edi, %edi
	callq	_pass2
	leaq	-640(%rbp), %rsi
	movl	$6, %edi
	callq	_clock_gettime
	movl	$0, _damaged_count(%rip)
	movslq	_rows(%rip), %rax
	testq	%rax, %rax
	jle	LBB0_119
## %bb.107:
	movslq	_cols(%rip), %rcx
	testq	%rcx, %rcx
	jle	LBB0_119
## %bb.108:
	movl	%ecx, %edx
	andl	$2147483646, %edx               ## imm = 0x7FFFFFFE
	xorl	%esi, %esi
	leaq	_grid+1(%rip), %rdi
	leaq	_grid(%rip), %r8
	leaq	_damaged_row(%rip), %r9
	leaq	_damaged_col(%rip), %r10
	xorl	%r14d, %r14d
	jmp	LBB0_110
	.p2align	4, 0x90
LBB0_109:                               ##   in Loop: Header=BB0_110 Depth=1
	incq	%rsi
	addq	$256, %rdi                      ## imm = 0x100
	cmpq	%rax, %rsi
	je	LBB0_119
LBB0_110:                               ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_115 Depth 2
	xorl	%r11d, %r11d
	cmpl	$1, %ecx
	jne	LBB0_115
LBB0_111:                               ##   in Loop: Header=BB0_110 Depth=1
	testb	$1, %cl
	je	LBB0_109
## %bb.112:                             ##   in Loop: Header=BB0_110 Depth=1
	movq	%rsi, %rbx
	shlq	$8, %rbx
	addq	%r8, %rbx
	cmpb	$46, (%r11,%rbx)
	jne	LBB0_109
## %bb.113:                             ##   in Loop: Header=BB0_110 Depth=1
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	movl	%r11d, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	jmp	LBB0_109
	.p2align	4, 0x90
LBB0_114:                               ##   in Loop: Header=BB0_115 Depth=2
	addq	$2, %r11
	cmpq	%r11, %rdx
	je	LBB0_111
LBB0_115:                               ##   Parent Loop BB0_110 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	cmpb	$46, -1(%rdi,%r11)
	jne	LBB0_116
## %bb.117:                             ##   in Loop: Header=BB0_115 Depth=2
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	movl	%r11d, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_114
	jmp	LBB0_118
	.p2align	4, 0x90
LBB0_116:                               ##   in Loop: Header=BB0_115 Depth=2
	cmpb	$46, (%rdi,%r11)
	jne	LBB0_114
LBB0_118:                               ##   in Loop: Header=BB0_115 Depth=2
	movslq	%r14d, %r14
	movl	%esi, (%r9,%r14,4)
	leal	1(%r11), %ebx
	movl	%ebx, (%r10,%r14,4)
	incl	%r14d
	movl	%r14d, _damaged_count(%rip)
	jmp	LBB0_114
LBB0_119:
	leaq	L_.str.4(%rip), %rdi
	movl	%r14d, %esi
	xorl	%eax, %eax
	callq	_printf
	movslq	_rows(%rip), %rax
	testq	%rax, %rax
	jle	LBB0_157
## %bb.120:
	movslq	_cols(%rip), %rcx
	testq	%rcx, %rcx
	jle	LBB0_157
## %bb.121:
	movl	%ecx, %edx
	andl	$2147483646, %edx               ## imm = 0x7FFFFFFE
	leaq	_grid+1(%rip), %rdi
	movl	$1001, %r8d                     ## imm = 0x3E9
	xorl	%ebx, %ebx
	leaq	LJTI0_4(%rip), %r11
	leaq	LJTI0_3(%rip), %r14
	xorl	%r15d, %r15d
	jmp	LBB0_125
LBB0_122:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$3, %r9d
	.p2align	4, 0x90
LBB0_123:                               ##   in Loop: Header=BB0_125 Depth=1
	imulq	$1000, %r12, %rsi               ## imm = 0x3E8
	addq	%r13, %rsi
	imulq	%r9, %rsi
	addq	%r15, %rsi
	movq	%rsi, %r15
LBB0_124:                               ##   in Loop: Header=BB0_125 Depth=1
	addq	$256, %rdi                      ## imm = 0x100
	incq	%r8
	movq	%r13, %rbx
	cmpq	%rax, %r13
	je	LBB0_158
LBB0_125:                               ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_134 Depth 2
	cmpl	$1, %ecx
	jne	LBB0_131
## %bb.126:                             ##   in Loop: Header=BB0_125 Depth=1
	xorl	%r12d, %r12d
LBB0_127:                               ##   in Loop: Header=BB0_125 Depth=1
	leaq	1(%rbx), %r13
	movq	%r15, %rsi
	testb	$1, %cl
	je	LBB0_124
## %bb.128:                             ##   in Loop: Header=BB0_125 Depth=1
	shlq	$8, %rbx
	leaq	_grid(%rip), %rsi
	addq	%rsi, %rbx
	movzbl	(%r12,%rbx), %esi
	leal	-45(%rsi), %r9d
	cmpl	$31, %r9d
	ja	LBB0_151
## %bb.129:                             ##   in Loop: Header=BB0_125 Depth=1
	leaq	LJTI0_5(%rip), %r10
	movslq	(%r10,%r9,4), %rsi
	addq	%r10, %rsi
	jmpq	*%rsi
LBB0_130:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$7, %r9d
	jmp	LBB0_123
	.p2align	4, 0x90
LBB0_131:                               ##   in Loop: Header=BB0_125 Depth=1
	movq	%r8, %rsi
	xorl	%r12d, %r12d
	jmp	LBB0_134
LBB0_132:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$3, %r9d
	.p2align	4, 0x90
LBB0_133:                               ##   in Loop: Header=BB0_134 Depth=2
	leaq	-1000(%rsi), %r10
	imulq	%r10, %r13
	addq	%r13, %r15
	imulq	%rsi, %r9
	addq	%r9, %r15
	addq	$2, %r12
	addq	$2000, %rsi                     ## imm = 0x7D0
	cmpq	%r12, %rdx
	je	LBB0_127
LBB0_134:                               ##   Parent Loop BB0_125 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	movzbl	-1(%rdi,%r12), %r9d
	leal	-45(%r9), %r10d
	cmpl	$31, %r10d
	ja	LBB0_137
## %bb.135:                             ##   in Loop: Header=BB0_134 Depth=2
	movslq	(%r14,%r10,4), %r9
	addq	%r14, %r9
	jmpq	*%r9
LBB0_136:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$3, %r13d
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	jbe	LBB0_143
	jmp	LBB0_148
	.p2align	4, 0x90
LBB0_137:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$2, %r13d
	cmpl	$124, %r9d
	je	LBB0_142
LBB0_138:                               ##   in Loop: Header=BB0_134 Depth=2
	xorl	%r13d, %r13d
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	jbe	LBB0_143
	.p2align	4, 0x90
LBB0_148:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$2, %r9d
	cmpl	$124, %r10d
	je	LBB0_133
	jmp	LBB0_149
LBB0_139:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$11, %r13d
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	jbe	LBB0_143
	jmp	LBB0_148
LBB0_140:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$5, %r13d
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	jbe	LBB0_143
	jmp	LBB0_148
LBB0_141:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$7, %r13d
	.p2align	4, 0x90
LBB0_142:                               ##   in Loop: Header=BB0_134 Depth=2
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	ja	LBB0_148
LBB0_143:                               ##   in Loop: Header=BB0_134 Depth=2
	movslq	(%r11,%r9,4), %r9
	addq	%r11, %r9
	jmpq	*%r9
LBB0_144:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$7, %r9d
	jmp	LBB0_133
LBB0_149:                               ##   in Loop: Header=BB0_134 Depth=2
	xorl	%r9d, %r9d
	jmp	LBB0_133
LBB0_145:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$11, %r9d
	jmp	LBB0_133
LBB0_146:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$5, %r9d
	jmp	LBB0_133
LBB0_147:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$13, %r13d
	movzbl	(%rdi,%r12), %r10d
	leal	-45(%r10), %r9d
	cmpl	$31, %r9d
	jbe	LBB0_143
	jmp	LBB0_148
LBB0_150:                               ##   in Loop: Header=BB0_134 Depth=2
	movl	$13, %r9d
	jmp	LBB0_133
LBB0_151:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$2, %r9d
	cmpl	$124, %esi
	je	LBB0_123
LBB0_152:                               ##   in Loop: Header=BB0_125 Depth=1
	xorl	%r9d, %r9d
	jmp	LBB0_123
LBB0_153:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$11, %r9d
	jmp	LBB0_123
LBB0_154:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$5, %r9d
	jmp	LBB0_123
LBB0_155:                               ##   in Loop: Header=BB0_125 Depth=1
	movl	$13, %r9d
	jmp	LBB0_123
LBB0_157:
	xorl	%esi, %esi
LBB0_158:
	leaq	L_.str.7(%rip), %rdi
	xorl	%eax, %eax
	callq	_printf
	movq	-640(%rbp), %rax
	movq	-632(%rbp), %rcx
	subq	-608(%rbp), %rax
	vcvtsi2sd	%rax, %xmm10, %xmm0
	subq	-600(%rbp), %rcx
	vcvtsi2sd	%rcx, %xmm10, %xmm1
	vdivsd	LCPI0_2(%rip), %xmm1, %xmm1
	vaddsd	%xmm0, %xmm1, %xmm0
	leaq	L_.str.8(%rip), %rdi
	movb	$1, %al
	callq	_printf
	xorl	%eax, %eax
	movq	___stack_chk_guard@GOTPCREL(%rip), %rcx
	movq	(%rcx), %rcx
	cmpq	-48(%rbp), %rcx
	jne	LBB0_161
LBB0_159:
                                        ## kill: def $eax killed $eax killed $rax
	addq	$600, %rsp                      ## imm = 0x258
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
LBB0_67:
	movl	%eax, %r15d
	xorl	%r12d, %r12d
	jmp	LBB0_69
	.p2align	4, 0x90
LBB0_68:                                ##   in Loop: Header=BB0_69 Depth=1
	movq	-616(%rbp), %r12                ## 8-byte Reload
	addl	%ebx, %r12d
	testl	%ebx, %ebx
	je	LBB0_30
LBB0_69:                                ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB0_71 Depth 2
                                        ##       Child Loop BB0_75 Depth 3
	movq	%r12, -616(%rbp)                ## 8-byte Spill
	leaq	_grid(%rip), %r14
	movq	$0, -576(%rbp)                  ## 8-byte Folded Spill
	xorl	%ebx, %ebx
	leaq	-608(%rbp), %r12
	jmp	LBB0_71
	.p2align	4, 0x90
LBB0_70:                                ##   in Loop: Header=BB0_71 Depth=2
	movq	-576(%rbp), %rcx                ## 8-byte Reload
	incq	%rcx
	addq	$256, %r14                      ## imm = 0x100
	movq	%rcx, -576(%rbp)                ## 8-byte Spill
	cmpq	-624(%rbp), %rcx                ## 8-byte Folded Reload
	je	LBB0_68
LBB0_71:                                ##   Parent Loop BB0_69 Depth=1
                                        ## =>  This Loop Header: Depth=2
                                        ##       Child Loop BB0_75 Depth 3
	xorl	%r13d, %r13d
	jmp	LBB0_75
	.p2align	4, 0x90
LBB0_72:                                ##   in Loop: Header=BB0_75 Depth=3
	xorl	%edi, %edi
LBB0_73:                                ##   in Loop: Header=BB0_75 Depth=3
	leaq	_pass2.order(%rip), %rax
	movzbl	(%rdi,%rax), %eax
	movb	%al, (%r14,%r13)
	incl	%ebx
LBB0_74:                                ##   in Loop: Header=BB0_75 Depth=3
	incq	%r13
	cmpq	%r13, %r15
	je	LBB0_70
LBB0_75:                                ##   Parent Loop BB0_69 Depth=1
                                        ##     Parent Loop BB0_71 Depth=2
                                        ## =>    This Inner Loop Header: Depth=3
	cmpb	$46, (%r14,%r13)
	jne	LBB0_74
## %bb.76:                              ##   in Loop: Header=BB0_75 Depth=3
	movq	%r12, %rdi
	movq	-576(%rbp), %rsi                ## 8-byte Reload
                                        ## kill: def $esi killed $esi killed $rsi
	movl	%r13d, %edx
	callq	_get_chunk
	movzbl	-585(%rbp), %r8d
	movzbl	-604(%rbp), %eax
	movl	%eax, %ecx
	andb	%r8b, %cl
	testb	$1, %cl
	jne	LBB0_72
## %bb.77:                              ##   in Loop: Header=BB0_75 Depth=3
	movzbl	-601(%rbp), %edx
	movzbl	-593(%rbp), %esi
	movzbl	-592(%rbp), %ecx
	movzbl	-603(%rbp), %r9d
	cmpb	$46, %r9b
	sete	%dil
	cmpb	$46, %sil
	sete	%r10b
	orb	%dl, %dil
	orb	%cl, %r10b
	orb	%dil, %r10b
	testb	$1, %r10b
	je	LBB0_72
## %bb.78:                              ##   in Loop: Header=BB0_75 Depth=3
	movl	%edx, %r10d
	andb	%cl, %r10b
	movl	$1, %edi
	testb	$1, %r10b
	jne	LBB0_73
## %bb.79:                              ##   in Loop: Header=BB0_75 Depth=3
	movzbl	-588(%rbp), %r10d
	movb	%r10b, -561(%rbp)               ## 1-byte Spill
	cmpb	$46, %r10b
	sete	%r10b
	cmpb	$46, -608(%rbp)
	sete	%r11b
	orb	%al, %r11b
	orb	%r8b, %r10b
	orb	%r11b, %r10b
	testb	$1, %r10b
	je	LBB0_73
## %bb.80:                              ##   in Loop: Header=BB0_75 Depth=3
	cmpb	$46, %r9b
	sete	%r10b
	movl	%ecx, %r12d
	andb	%r8b, %r12b
	movl	$2, %edi
	testb	$1, %r12b
	jne	LBB0_90
## %bb.81:                              ##   in Loop: Header=BB0_75 Depth=3
	orb	%dl, %r10b
	orb	%r11b, %r10b
	testb	$1, %r10b
	leaq	-608(%rbp), %r12
	je	LBB0_73
## %bb.82:                              ##   in Loop: Header=BB0_75 Depth=3
	cmpb	$46, %sil
	sete	%r10b
	movl	%edx, %r12d
	andb	%r8b, %r12b
	movl	$3, %edi
	testb	$1, %r12b
	jne	LBB0_90
## %bb.83:                              ##   in Loop: Header=BB0_75 Depth=3
	orb	%cl, %r10b
	orb	%r10b, %r11b
	testb	$1, %r11b
	leaq	-608(%rbp), %r12
	je	LBB0_73
## %bb.84:                              ##   in Loop: Header=BB0_75 Depth=3
	movl	%eax, %r10d
	andb	%cl, %r10b
	movl	$4, %edi
	testb	$1, %r10b
	jne	LBB0_73
## %bb.85:                              ##   in Loop: Header=BB0_75 Depth=3
	cmpb	$46, %r9b
	sete	%r10b
	cmpb	$46, -561(%rbp)                 ## 1-byte Folded Reload
	sete	%r9b
	orb	%r8b, %r9b
	orb	%dl, %r10b
	orb	%r9b, %r10b
	testb	$1, %r10b
	je	LBB0_73
## %bb.86:                              ##   in Loop: Header=BB0_75 Depth=3
	cmpb	$46, %sil
	sete	%sil
	andb	%al, %dl
	movl	$5, %edi
	testb	$1, %dl
	jne	LBB0_73
## %bb.87:                              ##   in Loop: Header=BB0_75 Depth=3
	orb	%cl, %sil
	orb	%sil, %r9b
	testb	$1, %r9b
	jne	LBB0_74
	jmp	LBB0_73
LBB0_90:                                ##   in Loop: Header=BB0_75 Depth=3
	leaq	-608(%rbp), %r12
	jmp	LBB0_73
LBB0_160:
	leaq	L_.str(%rip), %rdi
	callq	_perror
	movl	$1, %eax
	movq	___stack_chk_guard@GOTPCREL(%rip), %rcx
	movq	(%rcx), %rcx
	cmpq	-48(%rbp), %rcx
	je	LBB0_159
LBB0_161:
	callq	___stack_chk_fail
	.cfi_endproc
	.p2align	2, 0x90
	.data_region jt32
.set L0_0_set_47, LBB0_47-LJTI0_0
.set L0_0_set_49, LBB0_49-LJTI0_0
.set L0_0_set_52, LBB0_52-LJTI0_0
.set L0_0_set_51, LBB0_51-LJTI0_0
.set L0_0_set_58, LBB0_58-LJTI0_0
.set L0_0_set_50, LBB0_50-LJTI0_0
LJTI0_0:
	.long	L0_0_set_47
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_52
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_51
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_49
	.long	L0_0_set_58
	.long	L0_0_set_49
	.long	L0_0_set_50
.set L0_1_set_43, LBB0_43-LJTI0_1
.set L0_1_set_60, LBB0_60-LJTI0_1
.set L0_1_set_55, LBB0_55-LJTI0_1
.set L0_1_set_57, LBB0_57-LJTI0_1
.set L0_1_set_61, LBB0_61-LJTI0_1
.set L0_1_set_56, LBB0_56-LJTI0_1
LJTI0_1:
	.long	L0_1_set_43
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_55
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_57
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_60
	.long	L0_1_set_61
	.long	L0_1_set_60
	.long	L0_1_set_56
.set L0_2_set_33, LBB0_33-LJTI0_2
.set L0_2_set_63, LBB0_63-LJTI0_2
.set L0_2_set_41, LBB0_41-LJTI0_2
.set L0_2_set_65, LBB0_65-LJTI0_2
.set L0_2_set_66, LBB0_66-LJTI0_2
.set L0_2_set_64, LBB0_64-LJTI0_2
LJTI0_2:
	.long	L0_2_set_33
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_41
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_65
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_63
	.long	L0_2_set_66
	.long	L0_2_set_63
	.long	L0_2_set_64
.set L0_3_set_136, LBB0_136-LJTI0_3
.set L0_3_set_138, LBB0_138-LJTI0_3
.set L0_3_set_141, LBB0_141-LJTI0_3
.set L0_3_set_140, LBB0_140-LJTI0_3
.set L0_3_set_147, LBB0_147-LJTI0_3
.set L0_3_set_139, LBB0_139-LJTI0_3
LJTI0_3:
	.long	L0_3_set_136
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_141
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_140
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_138
	.long	L0_3_set_147
	.long	L0_3_set_138
	.long	L0_3_set_139
.set L0_4_set_132, LBB0_132-LJTI0_4
.set L0_4_set_149, LBB0_149-LJTI0_4
.set L0_4_set_144, LBB0_144-LJTI0_4
.set L0_4_set_146, LBB0_146-LJTI0_4
.set L0_4_set_150, LBB0_150-LJTI0_4
.set L0_4_set_145, LBB0_145-LJTI0_4
LJTI0_4:
	.long	L0_4_set_132
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_144
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_146
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_149
	.long	L0_4_set_150
	.long	L0_4_set_149
	.long	L0_4_set_145
.set L0_5_set_122, LBB0_122-LJTI0_5
.set L0_5_set_152, LBB0_152-LJTI0_5
.set L0_5_set_130, LBB0_130-LJTI0_5
.set L0_5_set_154, LBB0_154-LJTI0_5
.set L0_5_set_155, LBB0_155-LJTI0_5
.set L0_5_set_153, LBB0_153-LJTI0_5
LJTI0_5:
	.long	L0_5_set_122
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_130
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_154
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_152
	.long	L0_5_set_155
	.long	L0_5_set_152
	.long	L0_5_set_153
	.end_data_region
                                        ## -- End function
	.p2align	4, 0x90                         ## -- Begin function pass2
_pass2:                                 ## @pass2
	.cfi_startproc
## %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$104, %rsp
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	movb	$1, %r13b
	cmpl	%edi, _damaged_count(%rip)
	je	LBB1_31
## %bb.1:
	movslq	%edi, %rbx
	leaq	_damaged_row(%rip), %rax
	movl	(%rax,%rbx,4), %esi
	movl	%esi, -56(%rbp)                 ## 4-byte Spill
	leaq	_damaged_col(%rip), %rax
	movl	(%rax,%rbx,4), %r15d
	leaq	-112(%rbp), %rdi
	movl	%r15d, %edx
	callq	_get_chunk
	movzbl	-108(%rbp), %ecx
	cmpb	$46, -112(%rbp)
	sete	%r12b
	setne	%dil
	orb	%cl, %r12b
	cmpb	$46, -92(%rbp)
	setne	%r13b
	movzbl	-89(%rbp), %edx
	movb	%dl, -52(%rbp)                  ## 1-byte Spill
	sete	%al
	andb	%cl, %dil
	andb	%dl, %r13b
	cmpb	$46, -107(%rbp)
	sete	%dl
	movzbl	-105(%rbp), %r8d
	setne	%cl
	cmpb	$46, -97(%rbp)
	sete	%r11b
	movzbl	-96(%rbp), %r14d
	setne	%r9b
	andb	%r14b, %r9b
	movslq	-56(%rbp), %rsi                 ## 4-byte Folded Reload
	movl	%r15d, -68(%rbp)                ## 4-byte Spill
	movslq	%r15d, %r10
	movq	%rsi, -136(%rbp)                ## 8-byte Spill
	movq	%rsi, %r15
	shlq	$8, %r15
	leaq	_grid(%rip), %rsi
	addq	%r10, %rsi
	addq	%r15, %rsi
	movq	%rsi, -64(%rbp)                 ## 8-byte Spill
	leaq	_visited(%rip), %rsi
	movq	%r10, -128(%rbp)                ## 8-byte Spill
	addq	%r10, %rsi
	addq	%rsi, %r15
	movq	%r15, -80(%rbp)                 ## 8-byte Spill
	incl	%ebx
	movq	%rbx, -120(%rbp)                ## 8-byte Spill
	movl	%r8d, %r10d
	xorb	$1, %r10b
	orb	%dl, %r10b
	movl	%r11d, %ebx
	orb	%r14b, %bl
	andb	%bl, %r10b
	movl	%r12d, %esi
	xorb	$1, %sil
	orb	%r8b, %dl
	xorb	$1, %r14b
	orb	%r11b, %r14b
	andb	%dl, %r14b
	orb	-52(%rbp), %al                  ## 1-byte Folded Reload
	andb	%bl, %dl
	andb	%al, %r12b
	andb	%r8b, %cl
	orb	%r9b, %cl
	movl	%r14d, %r8d
	andb	%al, %r8b
	andb	%r10b, %al
	xorb	$1, %r10b
	orb	%r13b, %sil
	orb	%sil, %r10b
	movb	%r10b, -41(%rbp)                ## 1-byte Spill
	xorb	$1, %r8b
	orb	%dil, %r8b
	movb	%r8b, -42(%rbp)                 ## 1-byte Spill
	xorb	$1, %al
	orb	%dil, %al
	movb	%al, -44(%rbp)                  ## 1-byte Spill
	xorb	$1, %dl
	orb	%dil, %r13b
	orb	%dl, %r13b
	movb	%r13b, -45(%rbp)                ## 1-byte Spill
	xorb	$1, %r12b
	orb	%cl, %r12b
	movb	%r12b, -46(%rbp)                ## 1-byte Spill
	xorb	$1, %r14b
	orb	%sil, %r14b
	movb	%r14b, -43(%rbp)                ## 1-byte Spill
	movb	$1, %r13b
	xorl	%r15d, %r15d
	leaq	_pass2.order(%rip), %rdx
	jmp	LBB1_2
	.p2align	4, 0x90
LBB1_10:                                ##   in Loop: Header=BB1_2 Depth=1
	movq	-64(%rbp), %rcx                 ## 8-byte Reload
	movb	%al, (%rcx)
	movl	$65536, %esi                    ## imm = 0x10000
	leaq	_visited(%rip), %rdi
	callq	___bzero
	movq	-80(%rbp), %rax                 ## 8-byte Reload
	cmpb	$0, (%rax)
	je	LBB1_11
LBB1_28:                                ##   in Loop: Header=BB1_2 Depth=1
	movq	-64(%rbp), %rax                 ## 8-byte Reload
	movb	$46, (%rax)
	leaq	_pass2.order(%rip), %rdx
LBB1_29:                                ##   in Loop: Header=BB1_2 Depth=1
	cmpq	$5, %r15
	leaq	1(%r15), %rax
	setb	%r13b
	movq	%rax, %r15
	cmpq	$6, %rax
	je	LBB1_30
LBB1_2:                                 ## =>This Loop Header: Depth=1
                                        ##     Child Loop BB1_12 Depth 2
	movzbl	(%r15,%rdx), %eax
	cmpl	$4, %r15d
	ja	LBB1_9
## %bb.3:                               ##   in Loop: Header=BB1_2 Depth=1
	movl	%r15d, %ecx
	leaq	LJTI1_0(%rip), %rsi
	movslq	(%rsi,%rcx,4), %rcx
	addq	%rsi, %rcx
	jmpq	*%rcx
LBB1_4:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -46(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_11:                                ##   in Loop: Header=BB1_2 Depth=1
	movq	_total_tile_count(%rip), %rax
	movl	_cols(%rip), %ecx
	movl	%ecx, -72(%rbp)                 ## 4-byte Spill
	movl	$-1, %r8d
	movl	_rows(%rip), %ecx
	movl	%ecx, -52(%rbp)                 ## 4-byte Spill
	movq	-80(%rbp), %r10                 ## 8-byte Reload
	movq	-128(%rbp), %rcx                ## 8-byte Reload
	movq	-136(%rbp), %r9                 ## 8-byte Reload
	movl	-56(%rbp), %esi                 ## 4-byte Reload
	movl	-68(%rbp), %edi                 ## 4-byte Reload
	jmp	LBB1_12
LBB1_22:                                ##   in Loop: Header=BB1_12 Depth=2
	incl	%edi
	movl	$2, %r8d
	cmpl	-72(%rbp), %edi                 ## 4-byte Folded Reload
	jge	LBB1_23
	.p2align	4, 0x90
LBB1_27:                                ##   in Loop: Header=BB1_12 Depth=2
	movslq	%esi, %r9
	movslq	%edi, %rcx
	movq	%r9, %rdx
	shlq	$8, %rdx
	leaq	_visited(%rip), %r10
	addq	%r10, %rdx
	leaq	(%rdx,%rcx), %r10
	cmpb	$0, (%rcx,%rdx)
	jne	LBB1_28
LBB1_12:                                ##   Parent Loop BB1_2 Depth=1
                                        ## =>  This Inner Loop Header: Depth=2
	movb	$1, (%r10)
	decq	%rax
	je	LBB1_23
## %bb.13:                              ##   in Loop: Header=BB1_12 Depth=2
	shlq	$8, %r9
	leaq	_grid(%rip), %rdx
	addq	%rdx, %r9
	movzbl	(%rcx,%r9), %r12d
	cmpb	$46, %r12b
	je	LBB1_23
## %bb.14:                              ##   in Loop: Header=BB1_12 Depth=2
	cmpb	$124, %r12b
	sete	%dl
	cmpb	$45, %r12b
	sete	%r9b
	cmpb	$70, %r12b
	sete	%bl
	cmpb	$55, %r12b
	sete	%r10b
	cmpb	$76, %r12b
	sete	%cl
	cmpb	$74, %r12b
	sete	%r11b
	cmpl	$1, %r8d
	je	LBB1_18
## %bb.15:                              ##   in Loop: Header=BB1_12 Depth=2
	movl	%r11d, %r14d
	orb	%cl, %r14b
	orb	%r14b, %dl
	je	LBB1_18
## %bb.16:                              ##   in Loop: Header=BB1_12 Depth=2
	testl	%esi, %esi
	je	LBB1_23
## %bb.17:                              ##   in Loop: Header=BB1_12 Depth=2
	decl	%esi
	xorl	%r8d, %r8d
	jmp	LBB1_27
	.p2align	4, 0x90
LBB1_18:                                ##   in Loop: Header=BB1_12 Depth=2
	cmpb	$55, %r12b
	sete	%dl
	cmpb	$70, %r12b
	sete	%r14b
	cmpb	$124, %r12b
	sete	%r12b
	testl	%r8d, %r8d
	je	LBB1_21
## %bb.19:                              ##   in Loop: Header=BB1_12 Depth=2
	orb	%r14b, %dl
	orb	%dl, %r12b
	je	LBB1_21
## %bb.20:                              ##   in Loop: Header=BB1_12 Depth=2
	incl	%esi
	movl	$1, %r8d
	cmpl	-52(%rbp), %esi                 ## 4-byte Folded Reload
	jl	LBB1_27
	jmp	LBB1_23
	.p2align	4, 0x90
LBB1_21:                                ##   in Loop: Header=BB1_12 Depth=2
	orb	%bl, %cl
	orb	%r9b, %cl
	cmpl	$3, %r8d
	sete	%dl
	xorb	$1, %cl
	orb	%dl, %cl
	je	LBB1_22
## %bb.24:                              ##   in Loop: Header=BB1_12 Depth=2
	cmpl	$2, %r8d
	setne	%cl
	testl	%edi, %edi
	je	LBB1_23
## %bb.25:                              ##   in Loop: Header=BB1_12 Depth=2
	orb	%r10b, %r11b
	orb	%r11b, %r9b
	andb	%r9b, %cl
	je	LBB1_23
## %bb.26:                              ##   in Loop: Header=BB1_12 Depth=2
	decl	%edi
	movl	$3, %r8d
	jmp	LBB1_27
LBB1_8:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -41(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_6:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -44(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_7:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -42(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_5:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -45(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_9:                                 ##   in Loop: Header=BB1_2 Depth=1
	testb	$1, -43(%rbp)                   ## 1-byte Folded Reload
	je	LBB1_10
	jmp	LBB1_29
LBB1_23:                                ##   in Loop: Header=BB1_2 Depth=1
	movq	-120(%rbp), %rdi                ## 8-byte Reload
                                        ## kill: def $edi killed $edi killed $rdi
	callq	_pass2
	testb	%al, %al
	leaq	_pass2.order(%rip), %rdx
	je	LBB1_29
	jmp	LBB1_31
LBB1_30:
	movq	-64(%rbp), %rax                 ## 8-byte Reload
	movb	$46, (%rax)
	xorl	%r13d, %r13d
LBB1_31:
	andb	$1, %r13b
	movl	%r13d, %eax
	addq	$104, %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
	.cfi_endproc
	.p2align	2, 0x90
	.data_region jt32
.set L1_0_set_4, LBB1_4-LJTI1_0
.set L1_0_set_5, LBB1_5-LJTI1_0
.set L1_0_set_6, LBB1_6-LJTI1_0
.set L1_0_set_7, LBB1_7-LJTI1_0
.set L1_0_set_8, LBB1_8-LJTI1_0
LJTI1_0:
	.long	L1_0_set_4
	.long	L1_0_set_5
	.long	L1_0_set_6
	.long	L1_0_set_7
	.long	L1_0_set_8
	.end_data_region
                                        ## -- End function
	.p2align	4, 0x90                         ## -- Begin function get_chunk
_get_chunk:                             ## @get_chunk
	.cfi_startproc
## %bb.0:
                                        ## kill: def $edx killed $edx def $rdx
                                        ## kill: def $esi killed $esi def $rsi
	movb	$35, %r8b
	movb	$35, %r11b
	testl	%esi, %esi
	jle	LBB2_2
## %bb.1:
	leal	-1(%rsi), %eax
	movslq	%edx, %rcx
	shlq	$8, %rax
	leaq	_grid(%rip), %r9
	addq	%rax, %r9
	movzbl	(%rcx,%r9), %r11d
LBB2_2:
	movslq	%esi, %r9
	testl	%edx, %edx
	jle	LBB2_4
## %bb.3:
	leal	-1(%rdx), %eax
	movq	%r9, %rcx
	shlq	$8, %rcx
	leaq	_grid(%rip), %r8
	addq	%rcx, %r8
	movzbl	(%rax,%r8), %r8d
LBB2_4:
	leal	1(%rdx), %eax
	movb	$35, %cl
	leaq	_grid(%rip), %r10
	cmpl	_cols(%rip), %eax
	jge	LBB2_6
## %bb.5:
	cltq
	movq	%r9, %rcx
	shlq	$8, %rcx
	addq	%r10, %rcx
	movzbl	(%rax,%rcx), %ecx
LBB2_6:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	incl	%esi
	cmpl	_rows(%rip), %esi
	jge	LBB2_7
## %bb.8:
	movslq	%esi, %rax
	movslq	%edx, %rdx
	shlq	$8, %rax
	addq	%r10, %rax
	movq	%rdx, -48(%rbp)                 ## 8-byte Spill
	movzbl	(%rdx,%rax), %eax
	jmp	LBB2_9
LBB2_7:
	movslq	%edx, %rax
	movq	%rax, -48(%rbp)                 ## 8-byte Spill
	movb	$35, %al
LBB2_9:
	cmpb	$124, %r11b
	sete	%r12b
	cmpb	$45, %r11b
	sete	%sil
	cmpb	$70, %r11b
	sete	%r14b
	cmpb	$55, %r11b
	sete	%bl
	movl	%ebx, %r13d
	orb	%r14b, %r13b
	cmpb	$76, %r11b
	sete	%dl
	orb	%dl, %r14b
	cmpb	$74, %r11b
	sete	%r15b
	orb	%r15b, %bl
	orb	%sil, %bl
	orb	%dl, %r15b
	orb	%r12b, %r15b
	orb	%r12b, %r13b
	movzbl	%r13b, %r12d
	movb	%r12b, 4(%rdi)
	shlq	$32, %r12
	movzbl	%r15b, %edx
	shll	$24, %edx
	orb	%sil, %r14b
	movzbl	%r14b, %esi
	shll	$16, %esi
	movzbl	%bl, %ebx
	shll	$8, %ebx
	movzbl	%r11b, %r11d
	orq	%rdx, %r11
	orq	%r12, %r11
	orq	%rsi, %r11
	orq	%rbx, %r11
	movl	%r11d, (%rdi)
	cmpb	$124, %r8b
	sete	%dl
	cmpb	$45, %r8b
	sete	%sil
	cmpb	$70, %r8b
	sete	%bl
	cmpb	$55, %r8b
	sete	%r11b
	movl	%r11d, %r15d
	orb	%bl, %r15b
	cmpb	$76, %r8b
	sete	%r12b
	orb	%r12b, %bl
	cmpb	$74, %r8b
	sete	%r14b
	orb	%r14b, %r11b
	orb	%sil, %r11b
	orb	%r12b, %r14b
	orb	%dl, %r14b
	orb	%dl, %r15b
	movzbl	%r15b, %r15d
	movb	%r15b, 9(%rdi)
	shlq	$32, %r15
	movzbl	%r14b, %edx
	shll	$24, %edx
	orb	%sil, %bl
	movzbl	%bl, %esi
	shll	$16, %esi
	movzbl	%r11b, %r11d
	shll	$8, %r11d
	movzbl	%r8b, %r8d
	orq	%rdx, %r8
	orq	%r15, %r8
	orq	%rsi, %r8
	orq	%r11, %r8
	movl	%r8d, 5(%rdi)
	shlq	$8, %r9
	addq	%r9, %r10
	movq	-48(%rbp), %rdx                 ## 8-byte Reload
	movzbl	(%rdx,%r10), %edx
	cmpq	$124, %rdx
	sete	%r11b
	cmpq	$45, %rdx
	sete	%sil
	cmpq	$74, %rdx
	sete	%r8b
	cmpq	$76, %rdx
	sete	%bl
	cmpq	$70, %rdx
	sete	%r9b
	cmpq	$55, %rdx
	sete	%r14b
	movl	%r8d, %r10d
	orb	%r14b, %r10b
	orb	%r9b, %r14b
	orb	%bl, %r9b
	orb	%sil, %r10b
	orb	%bl, %r8b
	orb	%r11b, %r8b
	orb	%r11b, %r14b
	movzbl	%r14b, %r11d
	movb	%r11b, 14(%rdi)
	shlq	$32, %r11
	movzbl	%r8b, %r8d
	shll	$24, %r8d
	orb	%sil, %r9b
	movzbl	%r9b, %esi
	shll	$16, %esi
	movzbl	%r10b, %r9d
	shll	$8, %r9d
	orq	%rdx, %r8
	orq	%r11, %r8
	orq	%rsi, %r8
	orq	%r9, %r8
	movl	%r8d, 10(%rdi)
	cmpb	$124, %cl
	sete	%r10b
	cmpb	$45, %cl
	sete	%dl
	cmpb	$70, %cl
	sete	%r8b
	cmpb	$55, %cl
	sete	%sil
	movl	%esi, %r11d
	orb	%r8b, %r11b
	cmpb	$76, %cl
	sete	%bl
	orb	%bl, %r8b
	cmpb	$74, %cl
	sete	%r9b
	orb	%r9b, %sil
	orb	%dl, %sil
	orb	%bl, %r9b
	orb	%r10b, %r9b
	orb	%r10b, %r11b
	movzbl	%r11b, %r10d
	movb	%r10b, 19(%rdi)
	shlq	$32, %r10
	movzbl	%r9b, %r9d
	shll	$24, %r9d
	orb	%dl, %r8b
	movzbl	%r8b, %edx
	shll	$16, %edx
	movzbl	%sil, %esi
	shll	$8, %esi
	movzbl	%cl, %ecx
	orq	%r9, %rcx
	orq	%r10, %rcx
	orq	%rdx, %rcx
	orq	%rsi, %rcx
	movl	%ecx, 15(%rdi)
	cmpb	$124, %al
	sete	%r9b
	cmpb	$45, %al
	sete	%cl
	cmpb	$70, %al
	sete	%sil
	cmpb	$55, %al
	sete	%dl
	movl	%edx, %r10d
	orb	%sil, %r10b
	cmpb	$76, %al
	sete	%r11b
	orb	%r11b, %sil
	cmpb	$74, %al
	sete	%r8b
	orb	%r8b, %dl
	orb	%cl, %dl
	orb	%r11b, %r8b
	orb	%r9b, %r8b
	orb	%r9b, %r10b
	movzbl	%r10b, %r9d
	movb	%r9b, 24(%rdi)
	shlq	$32, %r9
	movzbl	%r8b, %r8d
	shll	$24, %r8d
	orb	%cl, %sil
	movzbl	%sil, %ecx
	shll	$16, %ecx
	movzbl	%dl, %edx
	shll	$8, %edx
	movzbl	%al, %eax
	orq	%r8, %rax
	orq	%r9, %rax
	orq	%rcx, %rax
	orq	%rdx, %rax
	movl	%eax, 20(%rdi)
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	retq
	.cfi_endproc
                                        ## -- End function
	.section	__TEXT,__cstring,cstring_literals
L_.str:                                 ## @.str
	.asciz	"../data.txt"

L_.str.1:                               ## @.str.1
	.asciz	"r"

.zerofill __DATA,__bss,_grid,65536,4    ## @grid
.zerofill __DATA,__bss,_rows,4,2        ## @rows
.zerofill __DATA,__bss,_cols,4,2        ## @cols
L_.str.2:                               ## @.str.2
	.asciz	"\r\n"

.zerofill __DATA,__bss,_total_tile_count,8,3 ## @total_tile_count
L_.str.3:                               ## @.str.3
	.asciz	"Rows: %d Cols: %d Obstructions: %d Tiles: %lld\n"

L_.str.4:                               ## @.str.4
	.asciz	"All Damaged: %d\n"

.zerofill __DATA,__bss,_damaged_count,4,2 ## @damaged_count
L_.str.5:                               ## @.str.5
	.asciz	"Changes: %d\n"

L_.str.6:                               ## @.str.6
	.asciz	"Part 1: %lld\n"

L_.str.7:                               ## @.str.7
	.asciz	"Part 2: %lld\n"

L_.str.8:                               ## @.str.8
	.asciz	"Part 2 Time: %.6f seconds\n"

.zerofill __DATA,__bss,_damaged_row,16384,4 ## @damaged_row
.zerofill __DATA,__bss,_damaged_col,16384,4 ## @damaged_col
	.section	__TEXT,__const
_pass2.order:                           ## @pass2.order
	.ascii	"|-F7LJ"

.zerofill __DATA,__bss,_visited,65536,4 ## @visited
.subsections_via_symbols
