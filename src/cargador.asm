; ==========================================================================
; BLACK BEARD - MSX (Topo Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0d6d8


; ======================================================================
; CODIGO 0xd6d8..0xd7d7  (255 bytes)
; ======================================================================


lee_la_cinta:		; Busca la RAM y lee los cuatro bloques
	call 0c350h		;d6d8
	call ranura_de_la_pagina_0		;d6db   ; la que encontro ranuras
	call ranura_de_la_pagina_1		;d6de   ; la que encontro ranuras
	call ranura_de_la_pagina_2		;d6e1   ; la que encontro ranuras
	ld ix,09c40h		;d6e4
	ld de,01bbah		;d6e8
	ld a,0ffh		;d6eb
	scf			;d6ed   ; acarreo: lee_la_cinta dice que no
	call lee_un_bloque		;d6ee   ; la LD-BYTES del Spectrum, con los puertos del MSX
	call 09c40h		;d6f1
	ld ix,02328h		;d6f4
	ld de,032c8h		;d6f8
	ld a,0ffh		;d6fb
	scf			;d6fd   ; acarreo: lee_la_cinta dice que no
	call lee_un_bloque		;d6fe   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld ix,055f0h		;d701
	ld de,02a00h		;d705
	ld a,0ffh		;d708
	scf			;d70a   ; acarreo: lee_la_cinta dice que no
	call lee_un_bloque		;d70b   ; la LD-BYTES del Spectrum, con los puertos del MSX
	ld ix,08400h		;d70e
	ld de,04fffh		;d712
	ld a,0ffh		;d715
	scf			;d717   ; acarreo: lee_la_cinta dice que no
	call lee_un_bloque		;d718   ; la LD-BYTES del Spectrum, con los puertos del MSX
	di			;d71b   ; sin interrupciones: va a usar la pila o el VDP
	jp 092ach		;d71c
lee_un_bloque:		; La LD-BYTES del Spectrum, con los puertos del MSX
	ld hl,fin_de_lectura		;d71f   ; la rutina: apaga el motor y repone el borde
	push hl			;d722   ; guarda HL: se saca mas adelante, en otra parte
	push af			;d723   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;d724
	out (0abh),a		;d726
	ld a,00eh		;d728
	out (0a0h),a		;d72a   ; elige el registro del PSG
	pop af			;d72c   ; A y banderas otra vez, como en 0xD723
	inc d			;d72d
	ex af,af'			;d72e   ; guarda A en el otro juego
	dec d			;d72f
	di			;d730   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;d731
	ld c,a			;d733
	cp a			;d734
lee_un_bloque_1:
	call lee_un_bloque_12		;d735   ; adelante, a 0xD7A5
	jr nc,lee_un_bloque_1		;d738   ; no: atras, a 0xD735
	ld hl,00415h		;d73a
lee_un_bloque_2:
	djnz lee_un_bloque_2		;d73d   ; repite desde 0xD73D, B vueltas
	dec hl			;d73f
	ld a,h			;d740   ; queda algo en HL?
	or l			;d741   ; cero si los dos bytes de HL lo son
	jr nz,lee_un_bloque_2		;d742   ; no: atras, a 0xD73D
	call lee_un_bloque_11		;d744   ; adelante, a 0xD7A1
	jr nc,lee_un_bloque_1		;d747   ; no: atras, a 0xD735
lee_un_bloque_3:
	ld b,09ch		;d749
	call lee_un_bloque_11		;d74b   ; adelante, a 0xD7A1
	jr nc,lee_un_bloque_1		;d74e   ; no: atras, a 0xD735
	ld a,0c6h		;d750
	cp b			;d752
	jr nc,lee_un_bloque_1		;d753   ; no: atras, a 0xD735
	inc h			;d755
	jr nz,lee_un_bloque_3		;d756   ; no: atras, a 0xD749
lee_un_bloque_4:
	ld b,0c9h		;d758
	call lee_un_bloque_12		;d75a   ; adelante, a 0xD7A5
	jr nc,lee_un_bloque_1		;d75d   ; no: atras, a 0xD735
	ld a,b			;d75f
	cp 0d4h		;d760
	jr nc,lee_un_bloque_4		;d762   ; no: atras, a 0xD758
	call lee_un_bloque_12		;d764   ; adelante, a 0xD7A5
	ret nc			;d767   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;d768
	ld b,0b0h		;d76a
	jr lee_un_bloque_9		;d76c   ; adelante, a 0xD786
lee_un_bloque_5:
	ex af,af'			;d76e   ; recupera el A guardado
	jr nz,lee_un_bloque_6		;d76f   ; no: adelante, a 0xD776
	ld (ix+000h),l		;d771
	jr lee_un_bloque_7		;d774   ; adelante, a 0xD780
lee_un_bloque_6:
	rr c		;d776
	xor l			;d778
	ret nz			;d779   ; sale de lee_un_bloque si no es cero
	ld a,c			;d77a
	rla			;d77b
	ld c,a			;d77c
	inc de			;d77d   ; DE al byte siguiente, para la proxima
	jr lee_un_bloque_8		;d77e   ; adelante, a 0xD782
lee_un_bloque_7:
	inc ix		;d780   ; IX al byte siguiente
lee_un_bloque_8:
	dec de			;d782
	ex af,af'			;d783   ; guarda A en el otro juego
	ld b,0b2h		;d784
lee_un_bloque_9:
	ld l,001h		;d786
lee_un_bloque_10:
	call lee_un_bloque_11		;d788   ; adelante, a 0xD7A1
	ret nc			;d78b   ; sale de lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;d78c
	cp b			;d78e
	rl l		;d78f
	ld b,0b0h		;d791
	jp nc,lee_un_bloque_10		;d793   ; no: atras, a 0xD788
	ld a,h			;d796
	xor l			;d797
	ld h,a			;d798
	ld a,d			;d799   ; DE es cero?
	or e			;d79a   ; cero si los dos bytes de DE lo son
	jr nz,lee_un_bloque_5		;d79b   ; no: atras, a 0xD76E
	ld a,h			;d79d
	cp 001h		;d79e
	ret			;d7a0   ; sale con las banderas de esa comparacion de lee_un_bloque
lee_un_bloque_11:
	call lee_un_bloque_12		;d7a1   ; adelante, a 0xD7A5
	ret nc			;d7a4   ; sale de lee_un_bloque si la llamada vuelve con NC
lee_un_bloque_12:
	ld a,016h		;d7a5
lee_un_bloque_13:
	dec a			;d7a7
	jr nz,lee_un_bloque_13		;d7a8   ; no: atras, a 0xD7A7
	and a			;d7aa   ; mira si A es cero
lee_un_bloque_14:
	inc b			;d7ab
	nop			;d7ac
	ret z			;d7ad   ; sale de lee_un_bloque si es cero
	ld a,000h		;d7ae
	in a,(0a2h)		;d7b0
	cpl			;d7b2
	xor c			;d7b3
	and 080h		;d7b4
	jp z,lee_un_bloque_14		;d7b6   ; si: atras, a 0xD7AB
	ld a,c			;d7b9
	cpl			;d7ba
	ld c,a			;d7bb
	ld a,r		;d7bc
	and 00fh		;d7be
	out (099h),a		;d7c0   ; al VDP
	ld a,087h		;d7c2
	out (099h),a		;d7c4   ; al VDP
	scf			;d7c6   ; acarreo: lee_un_bloque dice que no
	ret			;d7c7   ; sale con acarreo de lee_un_bloque
fin_de_lectura:		; Apaga el motor y repone el borde
	ld e,013h		;d7c8
	ld a,009h		;d7ca
	out (0abh),a		;d7cc
	ld a,001h		;d7ce
	out (099h),a		;d7d0   ; al VDP
	ld a,087h		;d7d2
	out (099h),a		;d7d4   ; al VDP
	ret			;d7d6   ; fin de fin_de_lectura

; ----------------------------------------------------------------------
; DATOS suelto_D7D7: Las otras tres entradas de lo que sigue, para las ranuras
;   de antes
;   0xd7d7..0xd7e6  (15 bytes)
DATA_suelto_D7D7:
	defb 021h,091h,0e2h,018h,019h,021h,091h,0e2h,018h,01ah,021h,091h,0e2h,018h,01bh	; d7d7  !....!....!....

; ======================================================================
; CODIGO 0xd7e6..0xd81d  (55 bytes)
; ======================================================================


ranura_de_la_pagina_0:		; La que encontro ranuras.asm
	ld hl,0e293h		;d7e6
	jr ranura_de_la_pagina_2_1		;d7e9   ; adelante, a 0xD7F5
ranura_de_la_pagina_1:		; La que encontro ranuras.asm
	ld hl,0e293h		;d7eb
	jr ranura_de_la_pagina_2_2		;d7ee   ; adelante, a 0xD7FB
ranura_de_la_pagina_2:		; La que encontro ranuras.asm
	ld hl,0e293h		;d7f0
	jr ranura_de_la_pagina_2_3		;d7f3   ; adelante, a 0xD801
ranura_de_la_pagina_2_1:
	ld d,003h		;d7f5
	ld e,0fch		;d7f7
	jr cambia_esa_ranura		;d7f9   ; con su subranura
ranura_de_la_pagina_2_2:
	ld d,00ch		;d7fb
	ld e,0f3h		;d7fd
	jr cambia_esa_ranura		;d7ff   ; con su subranura
ranura_de_la_pagina_2_3:
	ld d,030h		;d801
	ld e,0cfh		;d803
cambia_esa_ranura:		; Con su subranura
	di			;d805   ; sin interrupciones: va a usar la pila o el VDP
	ld a,(hl)			;d806   ; lee el byte que toca
	and d			;d807
	ld b,a			;d808
	ld a,(0ffffh)		;d809
	cpl			;d80c
	and e			;d80d
	or b			;d80e
	ld (0ffffh),a		;d80f
	dec hl			;d812
	ld a,(hl)			;d813   ; lee el byte que toca
	and d			;d814
	ld b,a			;d815
	in a,(0a8h)		;d816   ; las ranuras de las cuatro paginas
	and e			;d818
	or b			;d819
	out (0a8h),a		;d81a   ; las ranuras de las cuatro paginas
	ret			;d81c   ; fin de cambia_esa_ranura
