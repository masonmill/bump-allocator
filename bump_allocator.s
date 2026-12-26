	.build_version macos, 27, 3	sdk_version 27, 3
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	stp	d11, d10, [sp, #-128]!          ; 16-byte Folded Spill
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x28, x27, [sp, #32]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	sub	sp, sp, #2592
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	.cfi_offset b10, -120
	.cfi_offset b11, -128
	sub	x20, x29, #152
	mov	w19, #16960                     ; =0x4240
	movk	w19, #15, lsl #16
	mov	x8, #4617315517961601024        ; =0x4014000000000000
	stp	x19, x8, [sp]
Lloh0:
	adrp	x0, l_.str@PAGE
Lloh1:
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	mov	w8, #12345                      ; =0x3039
	str	w8, [sp, #48]
	mov	w9, #1                          ; =0x1
	mov	w10, #35173                     ; =0x8965
	movk	w10, #27655, lsl #16
	add	x11, sp, #48
LBB0_1:                                 ; =>This Inner Loop Header: Depth=1
	eor	w8, w8, w8, lsr #30
	madd	w8, w8, w10, w9
	str	w8, [x11, x9, lsl #2]
	add	x9, x9, #1
	cmp	x9, #624
	b.ne	LBB0_1
; %bb.2:
	mov	x8, #0                          ; =0x0
	mov	x9, #0                          ; =0x0
	add	x21, sp, #48
	stp	xzr, xzr, [sp, #24]
	str	xzr, [sp, #40]
	mov	w26, #-272236544                ; =0xefc60000
	mov	w27, #33437                     ; =0x829d
	movk	w27, #21399, lsl #16
	mov	w28, #49                        ; =0x31
	sub	x22, x29, #128
	add	x23, sp, #20
	add	x24, sp, #24
LBB0_3:                                 ; =>This Inner Loop Header: Depth=1
	add	x10, x9, #1
	cmp	x10, #624
	csinc	x25, xzr, x9, eq
	ldr	w10, [x21, x9, lsl #2]
	and	w10, w10, #0x80000000
	ldr	w11, [x21, x25, lsl #2]
	and	w12, w11, #0x7ffffffe
	orr	w10, w12, w10
	add	x12, x9, #397
	lsr	x13, x12, #4
	mov	x14, #3361                      ; =0xd21
	movk	x14, #8402, lsl #16
	movk	x14, #53773, lsl #32
	movk	x14, #3360, lsl #48
	umulh	x13, x13, x14
	lsr	x13, x13, #1
	mov	w14, #624                       ; =0x270
	msub	x12, x13, x14, x12
	ldr	w12, [x21, x12, lsl #2]
	tst	w11, #0x1
	mov	w11, #45279                     ; =0xb0df
	movk	w11, #39176, lsl #16
	csel	w11, w11, wzr, ne
	eor	w11, w11, w12
	eor	w10, w11, w10, lsr #1
	str	w10, [x21, x9, lsl #2]
	eor	w9, w10, w10, lsr #11
	mov	w10, #22144                     ; =0x5680
	movk	w10, #40236, lsl #16
	and	w10, w10, w9, lsl #7
	eor	w9, w10, w9
	and	w10, w26, w9, lsl #15
	eor	w9, w10, w9
	eor	w9, w9, w9, lsr #18
	umull	x10, w9, w27
	lsr	x10, x10, #36
	msub	w9, w10, w28, w9
	add	w9, w9, #16
	str	w9, [sp, #20]
	ldr	x10, [sp, #40]
	stp	x22, x23, [x20]
	stp	x24, x8, [x20, #16]
	cmp	x8, x10
	b.hs	LBB0_5
; %bb.4:                                ;   in Loop: Header=BB0_3 Depth=1
	str	w9, [x8], #4
	str	x8, [sp, #32]
	mov	x9, x25
	subs	w19, w19, #1
	b.ne	LBB0_3
	b	LBB0_7
LBB0_5:                                 ;   in Loop: Header=BB0_3 Depth=1
Ltmp0:
	sub	x0, x29, #152
	bl	__ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv
Ltmp1:
; %bb.6:                                ;   in Loop: Header=BB0_3 Depth=1
	ldr	x8, [x20, #24]
	str	x8, [sp, #32]
	mov	x9, x25
	subs	w19, w19, #1
	b.ne	LBB0_3
LBB0_7:
Ltmp3:
	mov	w0, #16                         ; =0x10
	bl	__Znwm
Ltmp4:
; %bb.8:
	mov	x19, x0
	mov	w0, #67108864                   ; =0x4000000
	bl	_malloc
	str	x19, [x20]
	stp	x0, x0, [x19]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x20, x0
	ldp	x8, x9, [sp, #24]
	cmp	x8, x9
	b.eq	LBB0_13
; %bb.9:
	mov	x22, #0                         ; =0x0
	ldp	x10, x13, [x19]
	mov	w11, #16                        ; =0x10
	mov	w12, #67108864                  ; =0x4000000
LBB0_10:                                ; =>This Inner Loop Header: Depth=1
	ands	x14, x13, #0xf
	sub	x15, x11, x14
	tst	x13, #0xf
	ldr	w14, [x8], #4
	csel	x15, xzr, x15, eq
	add	x15, x15, x13
	sub	x13, x15, x10
	sub	x16, x12, x13
	cmp	x13, x12
	ccmp	x16, x14, #0, ls
	b.lo	LBB0_19
; %bb.11:                               ;   in Loop: Header=BB0_10 Depth=1
	add	x13, x15, x14
	str	x13, [x19, #8]
	cbz	x15, LBB0_19
; %bb.12:                               ;   in Loop: Header=BB0_10 Depth=1
	add	x22, x15, x22
	str	w14, [x15]
	cmp	x8, x9
	b.ne	LBB0_10
	b	LBB0_14
LBB0_13:
	mov	x22, #0                         ; =0x0
LBB0_14:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x21, x0
	adrp	x8, __ZL18address_sum_result@PAGE
	str	x22, [x8, __ZL18address_sum_result@PAGEOFF]
Ltmp9:
	add	x1, sp, #24
	mov	x0, x19
	mov	w2, #1                          ; =0x1
	bl	__ZL11median_timeR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
Ltmp10:
; %bb.15:
Ltmp12:
	mov.16b	v9, v0
	add	x1, sp, #24
	mov	x0, x19
	mov	w2, #0                          ; =0x0
	bl	__ZL11median_timeR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
Ltmp13:
; %bb.16:
	mov.16b	v8, v0
	sub	x8, x21, x20
	scvtf	d0, x8
	mov	x8, #145685290680320            ; =0x848000000000
	movk	x8, #16686, lsl #48
	fmov	d1, x8
Lloh2:
	adrp	x8, l_.str.2@PAGE
Lloh3:
	add	x8, x8, l_.str.2@PAGEOFF
	fdiv	d11, d0, d1
Lloh4:
	adrp	x9, l_.str.3@PAGE
Lloh5:
	add	x9, x9, l_.str.3@PAGEOFF
	fmov	d10, #5.00000000
	fcmp	d8, d10
	csel	x8, x9, x8, pl
	str	d8, [sp]
	str	x8, [sp, #8]
Lloh6:
	adrp	x0, l_.str.1@PAGE
Lloh7:
	add	x0, x0, l_.str.1@PAGEOFF
	bl	_printf
Lloh8:
	adrp	x0, l_str@PAGE
Lloh9:
	add	x0, x0, l_str@PAGEOFF
	bl	_puts
	str	d9, [sp]
Lloh10:
	adrp	x0, l_.str.5@PAGE
Lloh11:
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	str	d11, [sp]
Lloh12:
	adrp	x0, l_.str.6@PAGE
Lloh13:
	add	x0, x0, l_.str.6@PAGEOFF
	bl	_printf
	ldr	x0, [x19]
	bl	_free
	mov	x0, x19
	bl	__ZdlPv
	ldr	x0, [sp, #24]
	cbz	x0, LBB0_18
; %bb.17:
	str	x0, [sp, #32]
	bl	__ZdlPv
LBB0_18:
	fcmp	d8, d10
	cset	w0, pl
	add	sp, sp, #2592
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	ldp	d11, d10, [sp], #128            ; 16-byte Folded Reload
	ret
LBB0_19:
Lloh14:
	adrp	x0, l_str.9@PAGE
Lloh15:
	add	x0, x0, l_str.9@PAGEOFF
	bl	_puts
Ltmp6:
	mov	w0, #1                          ; =0x1
	bl	_exit
Ltmp7:
; %bb.20:
	brk	#0x1
LBB0_21:
Ltmp2:
	mov	x19, x0
	b	LBB0_27
LBB0_22:
Ltmp14:
	b	LBB0_26
LBB0_23:
Ltmp11:
	b	LBB0_26
LBB0_24:
Ltmp5:
	mov	x19, x0
	b	LBB0_27
LBB0_25:
Ltmp8:
LBB0_26:
	mov	x19, x0
	sub	x0, x29, #152
	bl	__ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev
LBB0_27:
	ldr	x0, [sp, #24]
	cbz	x0, LBB0_29
; %bb.28:
	str	x0, [sp, #32]
	bl	__ZdlPv
LBB0_29:
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh0, Lloh1
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpAdd	Lloh8, Lloh9
	.loh AdrpAdd	Lloh6, Lloh7
	.loh AdrpAdd	Lloh4, Lloh5
	.loh AdrpAdd	Lloh2, Lloh3
	.loh AdrpAdd	Lloh14, Lloh15
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 1 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp3-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp5-Lfunc_begin0             ;     jumps to Ltmp5
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp9-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Ltmp10-Ltmp9                   ;   Call between Ltmp9 and Ltmp10
	.uleb128 Ltmp11-Lfunc_begin0            ;     jumps to Ltmp11
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp12-Lfunc_begin0            ; >> Call Site 4 <<
	.uleb128 Ltmp13-Ltmp12                  ;   Call between Ltmp12 and Ltmp13
	.uleb128 Ltmp14-Lfunc_begin0            ;     jumps to Ltmp14
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin0             ; >> Call Site 5 <<
	.uleb128 Ltmp7-Ltmp6                    ;   Call between Ltmp6 and Ltmp7
	.uleb128 Ltmp8-Lfunc_begin0             ;     jumps to Ltmp8
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp7-Lfunc_begin0             ; >> Call Site 6 <<
	.uleb128 Lfunc_end0-Ltmp7               ;   Call between Ltmp7 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
__ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb: ; @_ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x21, x2
	mov	x22, x1
	mov	x20, x0
	ldr	x8, [x0]
	str	x8, [x0, #8]
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x19, x0
	ldp	x8, x9, [x22]
	cmp	x8, x9
	b.eq	LBB1_6
; %bb.1:
	ldp	x10, x11, [x20]
	tbz	w21, #0, LBB1_7
; %bb.2:
	mov	x21, #0                         ; =0x0
	mov	w12, #16                        ; =0x10
	mov	w13, #67108864                  ; =0x4000000
LBB1_3:                                 ; =>This Inner Loop Header: Depth=1
	ands	x14, x11, #0xf
	sub	x15, x12, x14
	tst	x11, #0xf
	ldr	w14, [x8], #4
	csel	x15, xzr, x15, eq
	add	x15, x15, x11
	sub	x11, x15, x10
	sub	x16, x13, x11
	cmp	x11, x13
	ccmp	x16, x14, #0, ls
	b.lo	LBB1_12
; %bb.4:                                ;   in Loop: Header=BB1_3 Depth=1
	add	x11, x15, x14
	str	x11, [x20, #8]
	cbz	x15, LBB1_12
; %bb.5:                                ;   in Loop: Header=BB1_3 Depth=1
	add	x21, x15, x21
	str	w14, [x15]
	cmp	x8, x9
	b.ne	LBB1_3
	b	LBB1_11
LBB1_6:
	mov	x21, #0                         ; =0x0
	b	LBB1_11
LBB1_7:
	mov	x21, #0                         ; =0x0
	mov	w12, #16                        ; =0x10
	mov	w13, #67108864                  ; =0x4000000
LBB1_8:                                 ; =>This Inner Loop Header: Depth=1
	ands	x14, x11, #0xf
	sub	x14, x12, x14
	tst	x11, #0xf
	ldr	w15, [x8], #4
	csel	x14, xzr, x14, eq
	add	x14, x14, x11
	sub	x11, x14, x10
	sub	x16, x13, x11
	cmp	x11, x13
	ccmp	x16, x15, #0, ls
	b.lo	LBB1_12
; %bb.9:                                ;   in Loop: Header=BB1_8 Depth=1
	add	x11, x14, x15
	str	x11, [x20, #8]
	cbz	x14, LBB1_12
; %bb.10:                               ;   in Loop: Header=BB1_8 Depth=1
	add	x21, x14, x21
	cmp	x8, x9
	b.ne	LBB1_8
LBB1_11:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	sub	x8, x0, x19
	scvtf	d0, x8
	mov	x8, #145685290680320            ; =0x848000000000
	movk	x8, #16686, lsl #48
	fmov	d1, x8
	fdiv	d0, d0, d1
	adrp	x8, __ZL18address_sum_result@PAGE
	str	x21, [x8, __ZL18address_sum_result@PAGEOFF]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB1_12:
	bl	__ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb.cold.1
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL11median_timeR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
__ZL11median_timeR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb: ; @_ZL11median_timeR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	sub	sp, sp, #160
	stp	d9, d8, [sp, #64]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	stp	xzr, xzr, [sp, #8]
	mov	w22, #21                        ; =0x15
	add	x23, sp, #56
	str	xzr, [sp, #24]
	mov	x24, sp
	add	x25, sp, #8
LBB2_1:                                 ; =>This Inner Loop Header: Depth=1
Ltmp15:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	__ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb
Ltmp16:
; %bb.2:                                ;   in Loop: Header=BB2_1 Depth=1
	str	d0, [sp]
	ldp	x1, x8, [sp, #16]
	stp	x25, x1, [sp, #48]
	stp	x23, x24, [sp, #32]
	cmp	x1, x8
	b.hs	LBB2_4
; %bb.3:                                ;   in Loop: Header=BB2_1 Depth=1
	str	d0, [x1], #8
	str	x1, [sp, #16]
	subs	w22, w22, #1
	b.ne	LBB2_1
	b	LBB2_6
LBB2_4:                                 ;   in Loop: Header=BB2_1 Depth=1
Ltmp17:
	add	x0, sp, #32
	bl	__ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv
Ltmp18:
; %bb.5:                                ;   in Loop: Header=BB2_1 Depth=1
	ldr	x1, [sp, #56]
	str	x1, [sp, #16]
	subs	w22, w22, #1
	b.ne	LBB2_1
LBB2_6:
	ldr	x0, [sp, #8]
Ltmp20:
	add	x2, sp, #32
	bl	__ZNSt3__16__sortIRNS_6__lessIddEEPdEEvT0_S5_T_
Ltmp21:
; %bb.7:
	ldp	x0, x8, [sp, #8]
	sub	x8, x8, x0
	asr	x8, x8, #4
	ldr	d8, [x0, x8, lsl #3]
	str	x0, [sp, #16]
	bl	__ZdlPv
	mov.16b	v0, v8
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #64]               ; 16-byte Folded Reload
	add	sp, sp, #160
	ret
LBB2_8:
Ltmp22:
	b	LBB2_10
LBB2_9:
Ltmp19:
LBB2_10:
	mov	x19, x0
	ldr	x0, [sp, #8]
	cbz	x0, LBB2_12
; %bb.11:
	str	x0, [sp, #16]
	bl	__ZdlPv
LBB2_12:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp15-Lfunc_begin1            ; >> Call Site 1 <<
	.uleb128 Ltmp18-Ltmp15                  ;   Call between Ltmp15 and Ltmp18
	.uleb128 Ltmp19-Lfunc_begin1            ;     jumps to Ltmp19
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp20-Lfunc_begin1            ; >> Call Site 2 <<
	.uleb128 Ltmp21-Ltmp20                  ;   Call between Ltmp20 and Ltmp21
	.uleb128 Ltmp22-Lfunc_begin1            ;     jumps to Ltmp22
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp21-Lfunc_begin1            ; >> Call Site 3 <<
	.uleb128 Lfunc_end1-Ltmp21              ;   Call between Ltmp21 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev ; -- Begin function _ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev
	.globl	__ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev
	.p2align	2
__ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev: ; @_ZNSt3__110unique_ptrI13BumpAllocatorNS_14default_deleteIS1_EEED1B9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	ldr	x19, [x0]
	str	xzr, [x0]
	cbz	x19, LBB3_2
; %bb.1:
	ldr	x8, [x19]
	mov	x20, x0
	mov	x0, x8
	bl	_free
	mov	x0, x19
	bl	__ZdlPv
	mov	x0, x20
LBB3_2:
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv ; -- Begin function _ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv
	.weak_def_can_be_hidden	__ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv
	.p2align	2
__ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv: ; @_ZZNSt3__16vectorIdNS_9allocatorIdEEE12emplace_backIJdEEERdDpOT_ENKUlvE0_clEv
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	ldr	x23, [x0, #16]
	ldp	x20, x8, [x23]
	sub	x21, x8, x20
	asr	x24, x21, #3
	add	x8, x24, #1
	lsr	x9, x8, #61
	cbnz	x9, LBB4_5
; %bb.1:
	ldr	x9, [x23, #16]
	mov	x10, #9223372036854775800       ; =0x7ffffffffffffff8
	sub	x9, x9, x20
	asr	x11, x9, #2
	cmp	x11, x8
	csel	x8, x11, x8, hi
	cmp	x9, x10
	mov	x9, #2305843009213693951        ; =0x1fffffffffffffff
	csel	x8, x8, x9, lo
	lsr	x9, x8, #61
	cbnz	x9, LBB4_6
; %bb.2:
	mov	x19, x0
	ldr	x26, [x0, #8]
	lsl	x22, x8, #3
	mov	x0, x22
	bl	__Znwm
	add	x25, x0, x21
	add	x27, x0, x22
	ldr	d0, [x26]
	sub	x22, x25, x24, lsl #3
	str	d0, [x25], #8
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	stp	x22, x25, [x23]
	str	x27, [x23, #16]
	cbz	x20, LBB4_4
; %bb.3:
	mov	x0, x20
	bl	__ZdlPv
LBB4_4:
	ldr	x8, [x19]
	str	x25, [x8]
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB4_5:
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev
LBB4_6:
	bl	__ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev ; -- Begin function _ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev
	.globl	__ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev
	.p2align	2
__ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev: ; @_ZNSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh16:
	adrp	x0, l_.str.8@PAGE
Lloh17:
	add	x0, x0, l_.str.8@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.loh AdrpAdd	Lloh16, Lloh17
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__120__throw_length_errorB9nqe220106EPKc ; -- Begin function _ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.globl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.weak_def_can_be_hidden	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.p2align	2
__ZNSt3__120__throw_length_errorB9nqe220106EPKc: ; @_ZNSt3__120__throw_length_errorB9nqe220106EPKc
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x20, x0
	mov	w0, #16                         ; =0x10
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp23:
	mov	x1, x20
	bl	__ZNSt12length_errorC1B9nqe220106EPKc
Ltmp24:
; %bb.1:
Lloh18:
	adrp	x1, __ZTISt12length_error@GOTPAGE
Lloh19:
	ldr	x1, [x1, __ZTISt12length_error@GOTPAGEOFF]
Lloh20:
	adrp	x2, __ZNSt12length_errorD1Ev@GOTPAGE
Lloh21:
	ldr	x2, [x2, __ZNSt12length_errorD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
LBB6_2:
Ltmp25:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh20, Lloh21
	.loh AdrpLdrGot	Lloh18, Lloh19
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp23-Lfunc_begin2            ;   Call between Lfunc_begin2 and Ltmp23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp23-Lfunc_begin2            ; >> Call Site 2 <<
	.uleb128 Ltmp24-Ltmp23                  ;   Call between Ltmp23 and Ltmp24
	.uleb128 Ltmp25-Lfunc_begin2            ;     jumps to Ltmp25
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp24-Lfunc_begin2            ; >> Call Site 3 <<
	.uleb128 Lfunc_end2-Ltmp24              ;   Call between Ltmp24 and Lfunc_end2
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt12length_errorC1B9nqe220106EPKc ; -- Begin function _ZNSt12length_errorC1B9nqe220106EPKc
	.globl	__ZNSt12length_errorC1B9nqe220106EPKc
	.weak_def_can_be_hidden	__ZNSt12length_errorC1B9nqe220106EPKc
	.p2align	2
__ZNSt12length_errorC1B9nqe220106EPKc:  ; @_ZNSt12length_errorC1B9nqe220106EPKc
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__ZNSt11logic_errorC2EPKc
Lloh22:
	adrp	x8, __ZTVSt12length_error@GOTPAGE
Lloh23:
	ldr	x8, [x8, __ZTVSt12length_error@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh22, Lloh23
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZSt28__throw_bad_array_new_lengthB9nqe220106v ; -- Begin function _ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.globl	__ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.weak_def_can_be_hidden	__ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.p2align	2
__ZSt28__throw_bad_array_new_lengthB9nqe220106v: ; @_ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #8                          ; =0x8
	bl	___cxa_allocate_exception
	bl	__ZNSt20bad_array_new_lengthC1Ev
Lloh24:
	adrp	x1, __ZTISt20bad_array_new_length@GOTPAGE
Lloh25:
	ldr	x1, [x1, __ZTISt20bad_array_new_length@GOTPAGEOFF]
Lloh26:
	adrp	x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGE
Lloh27:
	ldr	x2, [x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
	.loh AdrpLdrGot	Lloh26, Lloh27
	.loh AdrpLdrGot	Lloh24, Lloh25
	.cfi_endproc
                                        ; -- End function
	.globl	__ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv ; -- Begin function _ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv
	.weak_def_can_be_hidden	__ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv
	.p2align	2
__ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv: ; @_ZZNSt3__16vectorIjNS_9allocatorIjEEE12emplace_backIJjEEERjDpOT_ENKUlvE0_clEv
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	ldr	x23, [x0, #16]
	ldp	x20, x8, [x23]
	sub	x21, x8, x20
	asr	x24, x21, #2
	add	x8, x24, #1
	lsr	x9, x8, #62
	cbnz	x9, LBB9_5
; %bb.1:
	ldr	x9, [x23, #16]
	mov	x10, #9223372036854775804       ; =0x7ffffffffffffffc
	sub	x9, x9, x20
	asr	x11, x9, #1
	cmp	x11, x8
	csel	x8, x11, x8, hi
	cmp	x9, x10
	mov	x9, #4611686018427387903        ; =0x3fffffffffffffff
	csel	x8, x8, x9, lo
	lsr	x9, x8, #62
	cbnz	x9, LBB9_6
; %bb.2:
	mov	x19, x0
	ldr	x26, [x0, #8]
	lsl	x22, x8, #2
	mov	x0, x22
	bl	__Znwm
	add	x25, x0, x21
	add	x27, x0, x22
	ldr	w8, [x26]
	sub	x22, x25, x24, lsl #2
	str	w8, [x25], #4
	mov	x0, x22
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	stp	x22, x25, [x23]
	str	x27, [x23, #16]
	cbz	x20, LBB9_4
; %bb.3:
	mov	x0, x20
	bl	__ZdlPv
LBB9_4:
	ldr	x8, [x19]
	str	x25, [x8]
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB9_5:
	bl	__ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev
LBB9_6:
	bl	__ZSt28__throw_bad_array_new_lengthB9nqe220106v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev ; -- Begin function _ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev
	.globl	__ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev
	.p2align	2
__ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev: ; @_ZNSt3__16vectorIjNS_9allocatorIjEEE20__throw_length_errorB9nqe220106Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh28:
	adrp	x0, l_.str.8@PAGE
Lloh29:
	add	x0, x0, l_.str.8@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB9nqe220106EPKc
	.loh AdrpAdd	Lloh28, Lloh29
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb.cold.1
__ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb.cold.1: ; @_ZL16time_allocationsR13BumpAllocatorRKNSt3__16vectorIjNS1_9allocatorIjEEEEb.cold.1
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh30:
	adrp	x0, l_str.9@PAGE
Lloh31:
	add	x0, x0, l_str.9@PAGEOFF
	bl	_puts
	mov	w0, #1                          ; =0x1
	bl	_exit
	.loh AdrpAdd	Lloh30, Lloh31
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"%d allocations of 16 to 64 bytes, %.0f ms budget\n\n"

l_.str.1:                               ; @.str.1
	.asciz	"allocate only                %6.2f ms   %s\n\n"

l_.str.2:                               ; @.str.2
	.asciz	"PASS"

l_.str.3:                               ; @.str.3
	.asciz	"FAIL"

l_.str.5:                               ; @.str.5
	.asciz	"allocate and write           %6.2f ms\n"

l_.str.6:                               ; @.str.6
	.asciz	"allocate and write, 1st run  %6.2f ms\n"

.zerofill __DATA,__bss,__ZL18address_sum_result,8,3 ; @_ZL18address_sum_result
l_.str.8:                               ; @.str.8
	.asciz	"vector"

l_str:                                  ; @str
	.asciz	"For comparison (not graded):"

l_str.9:                                ; @str.9
	.asciz	"allocate returned nullptr. Get `make test` passing first."

.subsections_via_symbols
