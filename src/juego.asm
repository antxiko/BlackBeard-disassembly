; ==========================================================================
; BLACK BEARD - MSX (Topo Soft) - el programa
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08400


; ----------------------------------------------------------------------
; Direcciones que solo aparecen como VALOR -en un `ld`, no en
; un salto-: son punteros que el codigo se pasa o numeros que
; casualmente coinciden con una direccion. No hay nada que
; trazar en ellas; el equ existe para que el listado ensamble.
; ----------------------------------------------------------------------
l9e94h:	equ 0x09e94

; ======================================================================
; CODIGO 0x8400..0x8866  (1126 bytes)
; ======================================================================


interrupcion_del_menu:		; La musica, cincuenta veces por segundo
	di			;8400   ; sin interrupciones mientras: al VDP
	push af			;8401   ; guarda A y banderas mientras llama a toca_la_musica
	in a,(099h)		;8402   ; al VDP
	and a			;8404   ; es cero? (al VDP)
	jp p,interrupcion_del_menu_1		;8405   ; no era la del reloj: vuelve sin hacer nada
	push bc			;8408   ; guarda BC mientras llama a toca_la_musica
	push de			;8409   ; guarda DE mientras llama a toca_la_musica
	push hl			;840a   ; guarda HL mientras llama a toca_la_musica
	exx			;840b   ; cambia al otro juego de registros
	ex af,af'			;840c   ; guarda A en el otro juego
	push af			;840d   ; guarda A y banderas mientras llama a toca_la_musica
	push bc			;840e   ; guarda BC mientras llama a toca_la_musica
	push de			;840f   ; guarda DE mientras llama a toca_la_musica
	push hl			;8410   ; guarda HL mientras llama a toca_la_musica
	push ix		;8411   ; guarda IX mientras llama a toca_la_musica
	push iy		;8413   ; guarda IY mientras llama a toca_la_musica
	call toca_la_musica		;8415   ; las tres voces, la envolvente del ruido y al PSG
	pop iy		;8418   ; IY otra vez, como en 0x8413
	pop ix		;841a   ; IX otra vez, como en 0x8411
	pop hl			;841c   ; HL otra vez, como en 0x8410
	pop de			;841d   ; DE otra vez, como en 0x840F
	pop bc			;841e   ; BC otra vez, como en 0x840E
	pop af			;841f   ; A y banderas otra vez, como en 0x840D
	exx			;8420   ; vuelve a los de antes
	ex af,af'			;8421   ; recupera el A guardado
	pop hl			;8422   ; HL otra vez, como en 0x840A
	pop de			;8423   ; DE otra vez, como en 0x8409
	pop bc			;8424   ; BC otra vez, como en 0x8408
interrupcion_del_menu_1:
	pop af			;8425   ; A y banderas otra vez, como en 0x8401
	ei			;8426   ; vuelven las interrupciones, y con ellas la musica
	ret			;8427   ; fin de interrupcion_del_menu
suelto_busca_voz_libre:		; Mira la voz A y las siguientes; nadie la llama
	push af			;8428   ; guarda A y banderas: se saca mas adelante, en otra parte
	push de			;8429   ; guarda DE mientras llama a multiplica
	and 07fh		;842a   ; A: solo los bits de 0x7F
	ld de,0002eh		;842c
	call multiplica		;842f   ; HL = A por DE
	ld de,08951h		;8432   ; las fichas de las voces
	add hl,de			;8435   ; HL + las fichas de las voces
	push hl			;8436   ; guarda HL: hace falta para otra cosa
	ld a,(hl)			;8437   ; lee el byte que toca
	inc hl			;8438   ; HL al byte siguiente, que es el que toca
	or (hl)			;8439   ; las fichas de las voces, junto con las fichas de las voces
	jr z,suelto_busca_voz_libre_2		;843a   ; si: adelante, a 0x844E
	ld d,003h		;843c
	ld hl,08951h		;843e   ; las fichas de las voces
	ld bc,0002eh		;8441   ; 46: para sumarlo
suelto_busca_voz_libre_1:
	inc hl			;8444   ; HL al byte siguiente de las fichas de las voces
	ld a,(hl)			;8445   ; lee las fichas de las voces
	dec hl			;8446   ; HL, al byte de antes de las fichas de las voces
	or (hl)			;8447   ; las fichas de las voces, junto con las fichas de las voces
	jr z,suelto_busca_voz_libre_3		;8448   ; si: adelante, a 0x8451
	add hl,bc			;844a   ; las fichas de las voces + 46: para sumarlo
	dec d			;844b
	jr nz,suelto_busca_voz_libre_1		;844c   ; no: atras, a 0x8444
suelto_busca_voz_libre_2:
	pop hl			;844e   ; HL otra vez, como en 0x8436
	jr prepara_la_voz_1		;844f   ; adelante, a 0x8460: 46 vueltas
suelto_busca_voz_libre_3:
	pop de			;8451   ; DE otra vez, como en 0x8429
	jr prepara_la_voz_1		;8452   ; adelante, a 0x8460: 46 vueltas
prepara_la_voz:		; Borra la ficha de la voz A y le apunta la partitura DE
	push af			;8454   ; guarda A y banderas mientras llama a multiplica
	push de			;8455   ; guarda DE mientras llama a multiplica
	ld de,0002eh		;8456
	call multiplica		;8459   ; HL = A por DE
	ld de,08951h		;845c   ; las fichas de las voces
	add hl,de			;845f   ; HL + las fichas de las voces
prepara_la_voz_1:
	push hl			;8460   ; guarda HL: el bucle lo gasta
	xor a			;8461   ; A a cero, y sin acarreo
	ld b,02eh		;8462   ; 46 vueltas
prepara_la_voz_2:
	ld (hl),a			;8464   ; lo guarda donde apunta HL
	inc hl			;8465   ; HL al byte siguiente, para la proxima
	djnz prepara_la_voz_2		;8466   ; repite desde 0x8464, 46 vueltas
	pop hl			;8468   ; HL otra vez, como en 0x8460
	pop de			;8469   ; DE otra vez, como en 0x8455
	ld (hl),e			;846a
	inc hl			;846b   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;846c
	inc hl			;846d   ; HL al byte siguiente, que es el que toca
	ld (hl),e			;846e
	inc hl			;846f   ; HL al byte siguiente, que es el que toca
	ld (hl),d			;8470
	pop af			;8471   ; A y banderas otra vez, como en 0x8454
	ret			;8472   ; fin de prepara_la_voz
toca_la_musica:		; Las tres voces, la envolvente del ruido y al PSG
	push af			;8473   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld b,003h		;8474
	xor a			;8476   ; A a cero, y sin acarreo
	ld ix,08951h		;8477   ; las fichas de las voces
	ld de,08946h		;847b   ; la copia de los registros del PSG
	ld hl,0894eh		;847e   ; la copia de los volumenes
una_voz:		; Descuenta su nota y, si se acaba, lee la siguiente
	push af			;8481   ; guarda A y banderas mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push hl			;8482   ; guarda HL mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push de			;8483   ; guarda DE mientras llama a mezcla_del_canal y elemento_de_la_tabla
	push bc			;8484   ; guarda BC mientras llama a mezcla_del_canal y elemento_de_la_tabla
	ld (08944h),a		;8485   ; guarda que voz es
	ld a,(ix+004h)		;8488   ; lo que queda de la nota
	or (ix+005h)		;848b   ; lo que queda, byte alto
	jp nz,sigue_la_nota		;848e   ; no: un cuadro menos de esta nota
	xor a			;8491   ; A a cero, para pone los bits de esta voz en el registro 7
	call mezcla_del_canal		;8492   ; pone los bits de esta voz en el registro 7
	ld c,(ix+002h)		;8495   ; por donde va la partitura
	ld b,(ix+003h)		;8498   ; por donde va, byte alto
	ld a,b			;849b   ; BC es cero? (por donde va, byte alto)
	or c			;849c   ; cero si los dos bytes de BC lo son
	jp z,saca_la_voz		;849d   ; si: volumen y periodo de esta voz, a la copia de los registros
lee_la_partitura:		; Una nota, o una orden si el byte pasa de 0x7F
	ld a,(bc)			;84a0
	cp 080h		;84a1   ; 0x80?
	jp c,es_una_nota		;84a3   ; si: saca su periodo de la tabla, con el transporte de la voz
	sub 080h		;84a6   ; A - 0x80
	ld hl,08926h		;84a8   ; la rutina de cada orden, de 0x80 a 0x8E
	call elemento_de_la_tabla		;84ab   ; HL, la palabra A de la tabla HL
	jp (hl)			;84ae   ; salta a donde diga HL
es_una_nota:		; Saca su periodo de la tabla, con el transporte de la voz
	push af			;84af   ; guarda A y banderas mientras llama a transporte_de_la_voz
	call transporte_de_la_voz		;84b0   ; HL, donde se guarda
	pop af			;84b3   ; A y banderas otra vez: el periodo del PSG para cada nota, 96
	add a,(hl)			;84b4
	ld hl,08866h		;84b5   ; el periodo del PSG para cada nota, 96
	call elemento_de_la_tabla		;84b8   ; HL, la palabra A de la tabla HL
	ld (ix+00ah),l		;84bb   ; guarda el periodo
	ld (ix+00bh),h		;84be   ; guarda el periodo, byte alto
	inc bc			;84c1   ; BC, uno mas
empieza_la_nota:		; Enciende el canal y arranca las envolventes
	ld a,(ix+008h)		;84c2   ; si hay tono o ruido
	call mezcla_del_canal		;84c5   ; pone los bits de esta voz en el registro 7
	call arranca_el_volumen		;84c8   ; carga las dos partes de la envolvente de volumen
	ld (ix+02ah),000h		;84cb   ; lo que suma la envolvente al volumen, a cero
	call arranca_el_tono		;84cf   ; carga las tres partes de la envolvente de tono
	ld (ix+02bh),000h		;84d2   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;84d6   ; lo que suma al periodo, byte alto, a cero
deja_la_partitura:		; Guarda por donde va y pone la duracion
	ld (ix+002h),c		;84da   ; guarda por donde va la partitura
	ld (ix+003h),b		;84dd   ; guarda por donde va, byte alto
	ld l,(ix+006h)		;84e0   ; la duracion de las notas
	ld h,(ix+007h)		;84e3   ; la duracion, byte alto
	ld (ix+004h),l		;84e6   ; guarda lo que queda de la nota
	ld (ix+005h),h		;84e9   ; guarda lo que queda, byte alto
sigue_la_nota:		; Un cuadro menos de esta nota
	ld l,(ix+004h)		;84ec   ; lo que queda de la nota
	ld h,(ix+005h)		;84ef   ; lo que queda, byte alto
	dec hl			;84f2   ; HL, al byte de antes
	ld (ix+004h),l		;84f3   ; guarda lo que queda de la nota
	ld (ix+005h),h		;84f6   ; guarda lo que queda, byte alto
	push ix		;84f9   ; IX pasa a IY
	pop iy		;84fb   ; y ya esta en IY
	ld d,002h		;84fd
	ld c,000h		;84ff
paso_de_volumen:		; Una de las dos partes de la envolvente de volumen
	ld a,(iy+00ch)		;8501   ; espera del volumen
	or a			;8504   ; espera del volumen: es cero?
	jr z,paso_de_volumen_1		;8505   ; si: adelante, a 0x850E: escalones de volumen que quedan
	dec a			;8507   ; espera del volumen - 1
	ld (iy+00ch),a		;8508   ; guarda espera del volumen
	inc c			;850b
	jr paso_de_volumen_3		;850c   ; adelante, a 0x852F: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_1:
	ld a,(iy+00eh)		;850e   ; escalones de volumen que quedan
	or a			;8511   ; escalones de volumen que quedan: es cero?
	jr z,paso_de_volumen_2		;8512   ; si: adelante, a 0x852A
	dec a			;8514   ; escalones de volumen que quedan - 1
	ld (iy+00eh),a		;8515   ; guarda escalones de volumen que quedan
	ld a,(ix+02ah)		;8518   ; lo que suma la envolvente al volumen
	add a,(iy+01bh)		;851b   ; lo que suma cada escalon de volumen
	ld (ix+02ah),a		;851e   ; guarda lo que suma la envolvente al volumen
	ld a,(iy+020h)		;8521   ; cuadros por escalon de volumen
	ld (iy+00ch),a		;8524   ; guarda espera del volumen
	inc c			;8527
	jr paso_de_volumen_3		;8528   ; adelante, a 0x852F: mira el bit 0: que envolventes dan vueltas
paso_de_volumen_2:
	inc iy		;852a   ; IY al byte siguiente
	dec d			;852c
	jr nz,paso_de_volumen		;852d   ; no: una de las dos partes de la envolvente de volumen
paso_de_volumen_3:
	ld a,c			;852f
	or a			;8530   ; A es cero?
	jr nz,paso_de_volumen_4		;8531   ; no: adelante, a 0x853A: espera del tono
	bit 0,(ix+02dh)		;8533   ; mira el bit 0: que envolventes dan vueltas
	call nz,arranca_el_volumen		;8537   ; carga las dos partes de la envolvente de volumen
paso_de_volumen_4:
	push ix		;853a   ; IX pasa a IY
	pop iy		;853c   ; y ya esta en IY
	ld d,003h		;853e
	ld c,000h		;8540
paso_de_tono:		; Una de las tres partes de la envolvente de tono
	ld a,(iy+010h)		;8542   ; espera del tono
	or a			;8545   ; espera del tono: es cero?
	jr z,paso_de_tono_1		;8546   ; si: adelante, a 0x854F: escalones de tono que quedan
	dec a			;8548   ; espera del tono - 1
	ld (iy+010h),a		;8549   ; guarda espera del tono
	inc c			;854c
	jr paso_de_tono_5		;854d   ; adelante, a 0x859A: mira el bit 1: que envolventes dan vueltas
paso_de_tono_1:
	ld a,(iy+013h)		;854f   ; escalones de tono que quedan
	or a			;8552   ; escalones de tono que quedan: es cero?
	jr z,paso_de_tono_4		;8553   ; si: adelante, a 0x8595
	dec a			;8555   ; escalones de tono que quedan - 1
	ld (iy+013h),a		;8556   ; guarda escalones de tono que quedan
	ld a,(iy+01dh)		;8559   ; lo que suma cada escalon de tono
	or a			;855c   ; lo que suma cada escalon de tono: es cero?
	jp p,paso_de_tono_2		;855d   ; si el escalon es positivo, lo suma tal cual
	ld a,(iy+01dh)		;8560   ; lo que suma cada escalon de tono
	cpl			;8563
	inc a			;8564   ; lo que suma cada escalon de tono + 1
	ld e,a			;8565   ; lo que suma cada escalon de tono, a E
	ld a,(ix+02bh)		;8566   ; lo que suma la envolvente al periodo
	sub e			;8569   ; lo que suma la envolvente al periodo - lo que suma cada escalon de tono
	ld (ix+02bh),a		;856a   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;856d   ; lo que suma al periodo, byte alto
	sbc a,000h		;8570   ; lo que suma al periodo, byte alto - 0, con el acarreo
	and 00fh		;8572   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;8574   ; guarda lo que suma al periodo, byte alto
	jr paso_de_tono_3		;8577   ; adelante, a 0x858C: cuadros por escalon de tono
paso_de_tono_2:
	ld a,(ix+02bh)		;8579   ; lo que suma la envolvente al periodo
	add a,(iy+01dh)		;857c   ; lo que suma cada escalon de tono
	ld (ix+02bh),a		;857f   ; guarda lo que suma la envolvente al periodo
	ld a,(ix+02ch)		;8582   ; lo que suma al periodo, byte alto
	adc a,000h		;8585   ; lo que suma al periodo, byte alto + 0, con el acarreo
	and 00fh		;8587   ; lo que suma al periodo, byte alto: solo los bits de 0x0F
	ld (ix+02ch),a		;8589   ; guarda lo que suma al periodo, byte alto
paso_de_tono_3:
	ld a,(iy+022h)		;858c   ; cuadros por escalon de tono
	ld (iy+010h),a		;858f   ; guarda espera del tono
	inc c			;8592
	jr paso_de_tono_5		;8593   ; adelante, a 0x859A: mira el bit 1: que envolventes dan vueltas
paso_de_tono_4:
	inc iy		;8595   ; IY al byte siguiente
	dec d			;8597
	jr nz,paso_de_tono		;8598   ; no: una de las tres partes de la envolvente de tono
paso_de_tono_5:
	ld a,c			;859a
	or a			;859b   ; A es cero?
	jr nz,saca_la_voz		;859c   ; no: volumen y periodo de esta voz, a la copia de los registros
	bit 1,(ix+02dh)		;859e   ; mira el bit 1: que envolventes dan vueltas
	call nz,arranca_el_tono		;85a2   ; carga las tres partes de la envolvente de tono
saca_la_voz:		; Volumen y periodo de esta voz, a la copia de los registros
	pop bc			;85a5   ; BC otra vez: el volumen
	pop de			;85a6   ; DE otra vez: el volumen
	pop hl			;85a7   ; HL otra vez: el volumen
	ld a,(ix+009h)		;85a8   ; el volumen
	add a,(ix+02ah)		;85ab   ; lo que suma la envolvente al volumen
	and 00fh		;85ae   ; el volumen: solo los bits de 0x0F
	ld (hl),a			;85b0   ; lo guarda donde apunta HL: lo que suma la envolvente al volumen
	ld a,(ix+00ah)		;85b1   ; el periodo
	add a,(ix+02bh)		;85b4   ; lo que suma la envolvente al periodo
	ld (de),a			;85b7   ; lo guarda donde apunta DE: lo que suma la envolvente al periodo
	inc de			;85b8   ; DE al byte siguiente, que es el que toca
	ld a,(ix+00bh)		;85b9   ; el periodo, byte alto
	adc a,(ix+02ch)		;85bc   ; lo que suma al periodo, byte alto
	ld (de),a			;85bf   ; lo guarda donde apunta DE: lo que suma al periodo, byte alto
	inc de			;85c0   ; DE al byte siguiente, para la proxima
	push de			;85c1   ; guarda DE: hace falta para otra cosa
	ld de,0002eh		;85c2   ; 46: para sumarlo
	add ix,de		;85c5   ; IX, 46 mas: a lo que sigue
	pop de			;85c7   ; DE otra vez, como en 0x85C1
	pop af			;85c8   ; A y banderas otra vez, como en 0x8481
	inc a			;85c9
	inc hl			;85ca   ; HL al byte siguiente, para la proxima
	dec b			;85cb
	jp nz,una_voz		;85cc   ; no: descuenta su nota y, si se acaba, lee la siguiente
	ld iy,089dbh		;85cf   ; las cuentas del ruido
	ld d,002h		;85d3
	ld c,000h		;85d5
envolvente_del_ruido:		; Mueve el periodo del ruido
	ld a,(iy+000h)		;85d7   ; espera del ruido
	or a			;85da   ; espera del ruido: es cero?
	jr z,envolvente_del_ruido_1		;85db   ; si: adelante, a 0x85E4: escalones del ruido que quedan
	dec a			;85dd   ; espera del ruido - 1
	ld (iy+000h),a		;85de   ; guarda espera del ruido
	inc c			;85e1
	jr envolvente_del_ruido_3		;85e2   ; adelante, a 0x8605: que envolventes se repiten
envolvente_del_ruido_1:
	ld a,(iy+002h)		;85e4   ; escalones del ruido que quedan
	or a			;85e7   ; escalones del ruido que quedan: es cero?
	jr z,envolvente_del_ruido_2		;85e8   ; si: adelante, a 0x8600
	dec a			;85ea   ; escalones del ruido que quedan - 1
	ld (iy+002h),a		;85eb   ; guarda escalones del ruido que quedan
	ld a,(089e7h)		;85ee   ; lo que suma su envolvente
	add a,(iy+006h)		;85f1   ; lo que suma cada escalon de ruido
	ld (089e7h),a		;85f4   ; guarda lo que suma su envolvente
	ld a,(iy+008h)		;85f7   ; cuadros por escalon de ruido
	ld (iy+000h),a		;85fa   ; guarda espera del ruido
	inc c			;85fd
	jr envolvente_del_ruido_3		;85fe   ; adelante, a 0x8605: que envolventes se repiten
envolvente_del_ruido_2:
	inc iy		;8600   ; IY al byte siguiente
	dec d			;8602
	jr nz,envolvente_del_ruido		;8603   ; no: mueve el periodo del ruido
envolvente_del_ruido_3:
	ld a,c			;8605
	or a			;8606   ; A es cero?
	jr nz,envolvente_del_ruido_4		;8607   ; no: adelante, a 0x8611: el ruido de base
	ld a,(089e5h)		;8609   ; que envolventes se repiten
	bit 2,a		;860c   ; bit 2 de que envolventes se repiten?
	call nz,arranca_el_ruido		;860e   ; carga las dos partes de la envolvente del ruido
envolvente_del_ruido_4:
	ld a,(089e6h)		;8611   ; el ruido de base
	ld e,a			;8614   ; el ruido de base, a E
	ld a,(089e7h)		;8615   ; lo que suma su envolvente
	add a,e			;8618   ; lo que suma su envolvente + el ruido de base
	ld (0894ch),a		;8619   ; guarda el periodo del ruido
	call manda_al_psg		;861c   ; los once primeros registros, de la copia al PSG
	pop af			;861f   ; A y banderas otra vez, como en 0x8473
	ret			;8620   ; fin de envolvente_del_ruido
arranca_el_volumen:		; Carga las dos partes de la envolvente de volumen
	push ix		;8621   ; guarda IX: hace falta para otra cosa (cuadros por escalon de volumen)
	ld d,002h		;8623
arranca_el_volumen_1:
	ld a,(ix+020h)		;8625   ; cuadros por escalon de volumen
	ld (ix+00ch),a		;8628   ; guarda espera del volumen
	ld a,(ix+016h)		;862b   ; cuantos escalones de volumen
	ld (ix+00eh),a		;862e   ; guarda escalones de volumen que quedan
	inc ix		;8631   ; IX al byte siguiente
	dec d			;8633
	jr nz,arranca_el_volumen_1		;8634   ; no: atras, a 0x8625: cuadros por escalon de volumen
	pop ix		;8636   ; IX otra vez, como en 0x8621
	ret			;8638   ; fin de arranca_el_volumen
arranca_el_tono:		; Carga las tres partes de la envolvente de tono
	ld d,003h		;8639
	push ix		;863b   ; guarda IX: hace falta para otra cosa (cuadros por escalon de tono)
arranca_el_tono_1:
	ld a,(ix+022h)		;863d   ; cuadros por escalon de tono
	ld (ix+010h),a		;8640   ; guarda espera del tono
	ld a,(ix+018h)		;8643   ; cuantos escalones de tono
	ld (ix+013h),a		;8646   ; guarda escalones de tono que quedan
	inc ix		;8649   ; IX al byte siguiente
	dec d			;864b
	jr nz,arranca_el_tono_1		;864c   ; no: atras, a 0x863D: cuadros por escalon de tono
	pop ix		;864e   ; IX otra vez, como en 0x863B
	ret			;8650   ; fin de arranca_el_tono
arranca_el_ruido:		; Carga las dos partes de la envolvente del ruido
	ld d,002h		;8651
	push iy		;8653   ; guarda IY: hace falta para otra cosa (las cuentas del ruido)
	ld iy,089dbh		;8655   ; las cuentas del ruido
arranca_el_ruido_1:
	ld a,(iy+008h)		;8659   ; cuadros por escalon de ruido
	ld (iy+000h),a		;865c   ; guarda espera del ruido
	ld a,(iy+004h)		;865f   ; cuantos escalones de ruido
	ld (iy+002h),a		;8662   ; guarda escalones del ruido que quedan
	inc iy		;8665   ; IY al byte siguiente
	dec d			;8667
	jr nz,arranca_el_ruido_1		;8668   ; no: atras, a 0x8659: cuadros por escalon de ruido
	pop iy		;866a   ; IY otra vez, como en 0x8653
	ret			;866c   ; fin de arranca_el_ruido
orden_volumen:		; El byte que sigue es el volumen
	inc bc			;866d   ; BC, uno mas
	ld a,(bc)			;866e
	ld (ix+009h),a		;866f   ; guarda el volumen
	inc bc			;8672   ; BC, uno mas
	jp lee_la_partitura		;8673   ; una nota, o una orden si el byte pasa de 0x7F
orden_duracion:		; El byte que sigue es la duracion, por el tempo
	inc bc			;8676   ; BC, uno mas
	ld a,(bc)			;8677
	ld de,(08945h)		;8678   ; el tempo
	ld d,000h		;867c
	call multiplica		;867e   ; HL = A por DE
	ld (ix+006h),l		;8681   ; guarda la duracion de las notas
	ld (ix+007h),h		;8684   ; guarda la duracion, byte alto
	inc bc			;8687   ; BC, uno mas
	jp lee_la_partitura		;8688   ; una nota, o una orden si el byte pasa de 0x7F
orden_mezcla:		; Tono, ruido o los dos
	inc bc			;868b   ; BC, uno mas
	ld a,(bc)			;868c
	and 009h		;868d   ; A: solo los bits de 9
	ld (ix+008h),a		;868f   ; guarda si hay tono o ruido
	inc bc			;8692   ; BC, uno mas
	jp lee_la_partitura		;8693   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin:		; Calla la voz
	push ix		;8696   ; IX pasa a HL
	pop hl			;8698   ; y ya esta en HL
	xor a			;8699   ; A a cero, y sin acarreo
	ld b,02eh		;869a   ; 46 vueltas
orden_fin_1:
	ld (hl),a			;869c   ; lo guarda donde apunta HL
	inc hl			;869d   ; HL al byte siguiente, para la proxima
	djnz orden_fin_1		;869e   ; repite desde 0x869C, 46 vueltas: que voz es
	ld a,(08944h)		;86a0   ; que voz es
	ld hl,089e8h		;86a3   ; que voz lleva el ruido
	xor (hl)			;86a6   ; que voz es, comparado, bit a bit, con que voz lleva el ruido
	jp nz,saca_la_voz		;86a7   ; no: volumen y periodo de esta voz, a la copia de los registros
	ld hl,089dbh		;86aa   ; las cuentas del ruido
	ld de,089dch		;86ad
	ld bc,0000ah		;86b0   ; 10 bytes
	ld (hl),a			;86b3   ; lo guarda en las cuentas del ruido
	ldir		;86b4   ; copia las cuentas del ruido
	inc de			;86b6   ; DE al byte siguiente, que es el que toca
	ld (de),a			;86b7   ; lo guarda donde apunta DE
	jp saca_la_voz		;86b8   ; volumen y periodo de esta voz, a la copia de los registros
orden_tempo:		; Saca el tempo de una division
	inc bc			;86bb   ; BC, uno mas
	ld a,(bc)			;86bc
	push bc			;86bd   ; guarda BC mientras llama a multiplica y divide
	ld de,00010h		;86be
	call multiplica		;86c1   ; HL = A por DE
	ld bc,00bb8h		;86c4
	push hl			;86c7   ; HL pasa a DE
	pop de			;86c8   ; y ya esta en DE
	call divide		;86c9   ; BC entre DE
	ld a,c			;86cc
	ld (08945h),a		;86cd   ; guarda el tempo
	pop bc			;86d0   ; BC otra vez, como en 0x86BD
	inc bc			;86d1   ; BC, uno mas
	jp lee_la_partitura		;86d2   ; una nota, o una orden si el byte pasa de 0x7F
orden_ruido:		; Fija el periodo del ruido
	inc bc			;86d5   ; BC, uno mas
	ld a,(bc)			;86d6
	push af			;86d7   ; guarda A y banderas mientras llama a arranca_el_ruido
	and 01fh		;86d8   ; A: solo los bits de 0x1F
	ld (089e6h),a		;86da   ; guarda el ruido de base
	call arranca_el_ruido		;86dd   ; carga las dos partes de la envolvente del ruido
	pop af			;86e0   ; A y banderas otra vez: salta
	inc bc			;86e1   ; BC, uno mas
	or a			;86e2   ; sin acarreo
	jp m,lee_la_partitura		;86e3   ; salta: una nota, o una orden si el byte pasa de 0x7F
	jp empieza_la_nota		;86e6   ; enciende el canal y arranca las envolventes
orden_silencio:		; Espera sin tocar
	inc bc			;86e9   ; BC, uno mas
	jp deja_la_partitura		;86ea   ; guarda por donde va y pone la duracion
orden_desde_el_principio:		; Vuelve al comienzo de la partitura
	ld c,(ix+000h)		;86ed   ; el principio de la partitura
	ld b,(ix+001h)		;86f0   ; el principio, byte alto
	ld (ix+002h),c		;86f3   ; guarda por donde va la partitura
	ld (ix+003h),b		;86f6   ; guarda por donde va, byte alto
	jp lee_la_partitura		;86f9   ; una nota, o una orden si el byte pasa de 0x7F
orden_ligadura:		; Suma varias duraciones
	inc bc			;86fc   ; BC, uno mas
	ld a,(bc)			;86fd
	inc bc			;86fe   ; BC, uno mas
	ld de,00000h		;86ff
orden_ligadura_1:
	push af			;8702   ; guarda A y banderas mientras llama a multiplica
	ld a,(bc)			;8703
	push de			;8704   ; guarda DE mientras llama a multiplica
	ld de,(08945h)		;8705   ; el tempo
	ld d,000h		;8709
	call multiplica		;870b   ; HL = A por DE
	pop de			;870e   ; DE otra vez, como en 0x8704
	add hl,de			;870f   ; HL + DE
	ex de,hl			;8710   ; HL pasa a DE, y al reves
	inc bc			;8711   ; BC, uno mas
	pop af			;8712   ; A y banderas otra vez: la duracion de las notas
	dec a			;8713
	jr nz,orden_ligadura_1		;8714   ; no: atras, a 0x8702: el tempo
	ld (ix+006h),l		;8716   ; guarda la duracion de las notas
	ld (ix+007h),h		;8719   ; guarda la duracion, byte alto
	jp lee_la_partitura		;871c   ; una nota, o una orden si el byte pasa de 0x7F
orden_dan_vueltas:		; Marca que envolventes se repiten
	inc bc			;871f   ; BC, uno mas
	ld a,(bc)			;8720
	ld e,a			;8721
	or (ix+02dh)		;8722   ; que envolventes dan vueltas
	ld (ix+02dh),a		;8725   ; guarda que envolventes dan vueltas
	ld a,(089e5h)		;8728   ; que envolventes se repiten
	or e			;872b   ; que envolventes se repiten, junto con E
	ld (089e5h),a		;872c   ; guarda que envolventes se repiten
	inc bc			;872f   ; BC, uno mas
	jp lee_la_partitura		;8730   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento:		; Copia 15 bytes de la tabla de instrumentos
	inc bc			;8733   ; BC, uno mas
	res 0,(ix+02dh)		;8734   ; quita el bit 0: que envolventes dan vueltas
	res 1,(ix+02dh)		;8738   ; quita el bit 1: que envolventes dan vueltas
	ld a,(bc)			;873c
	ld de,0000fh		;873d
	call multiplica		;8740   ; HL = A por DE
	ld de,089f2h		;8743   ; los de la musica
	add hl,de			;8746   ; HL + los de la musica
	push ix		;8747   ; guarda IX: hace falta para otra cosa (cuantos escalones de volumen)
	ld d,00fh		;8749
orden_instrumento_1:
	ld a,(hl)			;874b   ; lee el byte que toca: cuantos escalones de volumen
	ld (ix+016h),a		;874c   ; guarda cuantos escalones de volumen
	inc hl			;874f   ; HL al byte siguiente, para la proxima
	inc ix		;8750   ; IX al byte siguiente: espera del volumen, a cero
	dec d			;8752
	jp nz,orden_instrumento_1		;8753   ; no: atras, a 0x874B: cuantos escalones de volumen
	pop ix		;8756   ; IX otra vez: espera del volumen, a cero
	inc bc			;8758   ; BC, uno mas
	ld (ix+00ch),000h		;8759   ; espera del volumen, a cero
	ld (ix+00dh),000h		;875d   ; espera del volumen, parte 2, a cero
	ld (ix+010h),000h		;8761   ; espera del tono, a cero
	ld (ix+011h),000h		;8765   ; espera del tono, parte 2, a cero
	ld (ix+012h),000h		;8769   ; espera del tono, parte 3, a cero
	ld (ix+02ah),000h		;876d   ; lo que suma la envolvente al volumen, a cero
	ld (ix+02bh),000h		;8771   ; lo que suma la envolvente al periodo, a cero
	ld (ix+02ch),000h		;8775   ; lo que suma al periodo, byte alto, a cero
	jp lee_la_partitura		;8779   ; una nota, o una orden si el byte pasa de 0x7F
orden_instrumento_de_ruido:		; Copia 6 bytes de la tabla del ruido
	inc bc			;877c   ; BC, uno mas
	ld a,(089e5h)		;877d   ; que envolventes se repiten
	res 2,a		;8780   ; quita el bit 2 de que envolventes se repiten
	ld (089e5h),a		;8782   ; guarda que envolventes se repiten
	ld a,(bc)			;8785
	ld de,00006h		;8786
	call multiplica		;8789   ; HL = A por DE
	ld de,08a5bh		;878c   ; los del ruido
	add hl,de			;878f   ; HL + los del ruido
	ld iy,089dbh		;8790   ; las cuentas del ruido
	ld (iy+000h),000h		;8794   ; espera del ruido, a cero
	ld (iy+001h),000h		;8798   ; espera del ruido, parte 2, a cero
	ld d,006h		;879c
orden_instrumento_de_ruido_1:
	ld a,(hl)			;879e   ; lee el byte que toca: cuantos escalones de ruido
	ld (iy+004h),a		;879f   ; guarda cuantos escalones de ruido
	inc hl			;87a2   ; HL al byte siguiente, para la proxima
	inc iy		;87a3   ; IY al byte siguiente
	dec d			;87a5
	jr nz,orden_instrumento_de_ruido_1		;87a6   ; no: atras, a 0x879E: cuantos escalones de ruido
	xor a			;87a8   ; A a cero, para lo que suma su envolvente
	ld (089e7h),a		;87a9   ; guarda lo que suma su envolvente
	inc bc			;87ac   ; BC, uno mas
	ld a,(08944h)		;87ad   ; que voz es
	ld (089e8h),a		;87b0   ; guarda que voz lleva el ruido
	jp lee_la_partitura		;87b3   ; una nota, o una orden si el byte pasa de 0x7F
mezcla_del_canal:		; Pone los bits de esta voz en el registro 7
	push de			;87b6   ; guarda DE: hace falta para otra cosa (que voz es)
	cpl			;87b7
	ld e,a			;87b8
	ld d,009h		;87b9
	ld a,(08944h)		;87bb   ; que voz es
mezcla_del_canal_1:
	dec a			;87be   ; que voz es - 1
	jp m,mezcla_del_canal_2		;87bf   ; ya esta en el bit de esta voz
	scf			;87c2   ; acarreo: mezcla_del_canal dice que no
	rl e		;87c3   ; E: a la izquierda, con el acarreo
	sla d		;87c5   ; D: x 2
	jr mezcla_del_canal_1		;87c7   ; atras, a 0x87BE: ya esta en el bit de esta voz
mezcla_del_canal_2:
	ld a,(0894dh)		;87c9   ; la mezcla de los canales
	or d			;87cc   ; la mezcla de los canales, junto con D
	and e			;87cd   ; la mezcla de los canales, solo lo comun con E
	ld (0894dh),a		;87ce   ; guarda la mezcla de los canales
	pop de			;87d1   ; DE otra vez, como en 0x87B6
	ret			;87d2   ; fin de mezcla_del_canal
orden_frase:		; Salta a una frase y guarda por donde iba
	ld a,(08944h)		;87d3   ; que voz es
	inc bc			;87d6   ; BC, uno mas
	add a,a			;87d7   ; x 2: que voz es
	ld l,a			;87d8   ; que voz es + que voz es, a L
	ld h,000h		;87d9
	ld a,(bc)			;87db
	inc bc			;87dc   ; BC, uno mas
	ld de,089e9h		;87dd   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;87e0   ; HL + por donde seguir tras cada frase
	ld (hl),c			;87e1   ; guarda C en por donde seguir tras cada frase
	inc hl			;87e2   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;87e3   ; guarda B en por donde seguir tras cada frase
	ld hl,08a67h		;87e4   ; donde empieza cada una
	call elemento_de_la_tabla		;87e7   ; HL, la palabra A de la tabla HL
	ld b,h			;87ea
	ld c,l			;87eb
	jp lee_la_partitura		;87ec   ; una nota, o una orden si el byte pasa de 0x7F
orden_fin_de_frase:		; Vuelve a donde estaba
	ld a,(08944h)		;87ef   ; que voz es
	add a,a			;87f2   ; x 2: que voz es
	ld l,a			;87f3   ; que voz es + que voz es, a L
	ld h,000h		;87f4
	ld de,089e9h		;87f6   ; por donde seguir tras cada frase, y el transporte de cada voz
	add hl,de			;87f9   ; HL + por donde seguir tras cada frase
	ld c,(hl)			;87fa   ; C, byte bajo de la direccion leida
	inc hl			;87fb   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;87fc   ; B, byte alto de la direccion leida
	jp lee_la_partitura		;87fd   ; una nota, o una orden si el byte pasa de 0x7F
orden_transporte:		; Sube o baja las notas de esta voz
	inc bc			;8800   ; BC, uno mas
	call transporte_de_la_voz		;8801   ; HL, donde se guarda
	ld a,(bc)			;8804
	inc bc			;8805   ; BC, uno mas
	ld (hl),a			;8806   ; lo guarda donde apunta HL: HL, donde se guarda
	jp lee_la_partitura		;8807   ; una nota, o una orden si el byte pasa de 0x7F
transporte_de_la_voz:		; HL, donde se guarda
	ld a,(08944h)		;880a   ; que voz es
	ld l,a			;880d   ; que voz es, a L
	ld h,000h		;880e
	ld de,089efh		;8810   ; 30225 menos, al sumarlo
	add hl,de			;8813   ; HL + 30225 menos, al sumarlo
	ret			;8814   ; fin de transporte_de_la_voz
multiplica:		; HL = A por DE
	ld hl,00000h		;8815
	and a			;8818   ; mira si A es cero
	ret z			;8819   ; sale de multiplica si es cero
	push bc			;881a   ; guarda BC: el bucle lo gasta
	ld b,008h		;881b   ; 8 vueltas
multiplica_1:
	srl a		;881d   ; A: entre 2
	jr nc,multiplica_2		;881f   ; no: adelante, a 0x8822
	add hl,de			;8821   ; HL + DE
multiplica_2:
	sla e		;8822   ; E: x 2
	rl d		;8824   ; D: a la izquierda, con el acarreo
	djnz multiplica_1		;8826   ; repite desde 0x881D, 8 vueltas
	pop bc			;8828   ; BC otra vez, como en 0x881A
	ret			;8829   ; fin de multiplica
divide:		; BC entre DE
	push af			;882a   ; guarda A y banderas: el bucle lo gasta
	ld hl,00000h		;882b
	ld a,b			;882e
	ld b,010h		;882f   ; 16 vueltas
divide_1:
	rl c		;8831   ; C: a la izquierda, con el acarreo
	rla			;8833   ; A: a la izquierda, con el acarreo
	adc hl,hl		;8834   ; HL + HL
	sbc hl,de		;8836   ; HL - DE
	jr nc,divide_2		;8838   ; no: adelante, a 0x883B
	add hl,de			;883a   ; HL + DE
divide_2:
	ccf			;883b   ; el acarreo, del reves: ahora avisa de lo contrario
	djnz divide_1		;883c   ; repite desde 0x8831, 16 vueltas
	rl c		;883e   ; C: a la izquierda, con el acarreo
	rla			;8840   ; A: a la izquierda, con el acarreo
	ld b,a			;8841
	pop af			;8842   ; A y banderas otra vez, como en 0x882A
	ret			;8843   ; fin de divide
elemento_de_la_tabla:		; HL, la palabra A de la tabla HL
	push af			;8844   ; guarda A y banderas: hace falta para otra cosa (dos bytes por elemento)
	add a,a			;8845   ; dos bytes por elemento
	add a,l			;8846
	ld l,a			;8847
	jr nc,elemento_de_la_tabla_1		;8848   ; no: adelante, a 0x884B
	inc h			;884a
elemento_de_la_tabla_1:
	ld a,(hl)			;884b   ; lee el byte que toca
	inc hl			;884c   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;884d
	ld l,a			;884e
	pop af			;884f   ; A y banderas otra vez, como en 0x8844
	ret			;8850   ; fin de elemento_de_la_tabla
manda_al_psg:		; Los once primeros registros, de la copia al PSG
	ld hl,08946h		;8851   ; la copia de los registros del PSG
	ld a,000h		;8854
	ld d,00bh		;8856
manda_al_psg_1:
	push af			;8858   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld c,(hl)			;8859   ; C, de la copia de los registros del PSG
	out (0a0h),a		;885a   ; elige el registro del PSG
	ld a,c			;885c   ; la copia de los registros del PSG, a A
	out (0a1h),a		;885d   ; su valor
	pop af			;885f   ; A y banderas otra vez, como en 0x8858
	inc a			;8860
	inc hl			;8861   ; HL al byte siguiente de la copia de los registros del PSG
	dec d			;8862
	jr nz,manda_al_psg_1		;8863   ; no: atras, a 0x8858: elige el registro del PSG
	ret			;8865   ; fin de manda_al_psg

; ----------------------------------------------------------------------
; DATOS periodos: El periodo del PSG para cada nota, 96
;   0x8866..0x8926  (192 bytes)
DATA_periodos:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; 8866  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h,077h,007h,00ch,007h,0a7h,006h,047h,006h	; 8876  h...a...w.....G.
	defb 0edh,005h,098h,005h,047h,005h,0fch,004h,0b4h,004h,070h,004h,031h,004h,0f4h,003h	; 8886  ....G.....p.1...
	defb 0bch,003h,086h,003h,053h,003h,024h,003h,0f6h,002h,0cch,002h,0a4h,002h,07eh,002h	; 8896  ....S.$.......~.
	defb 05ah,002h,038h,002h,018h,002h,0fah,001h,0deh,001h,0c3h,001h,0aah,001h,092h,001h	; 88a6  Z.8.............
	defb 07bh,001h,066h,001h,052h,001h,03fh,001h,02dh,001h,01ch,001h,00ch,001h,0fdh,000h	; 88b6  {.f.R.?.-.......
	defb 0efh,000h,0e1h,000h,0d5h,000h,0c9h,000h,0beh,000h,0b3h,000h,0a9h,000h,09fh,000h	; 88c6  ................
	defb 096h,000h,08eh,000h,086h,000h,07fh,000h,077h,000h,071h,000h,06ah,000h,064h,000h	; 88d6  ........w.q.j.d.
	defb 05fh,000h,059h,000h,054h,000h,050h,000h,04bh,000h,047h,000h,043h,000h,03fh,000h	; 88e6  _.Y.T.P.K.G.C.?.
	defb 03ch,000h,038h,000h,035h,000h,032h,000h,02fh,000h,02dh,000h,02ah,000h,028h,000h	; 88f6  <.8.5.2./.-.*.(.
	defb 026h,000h,024h,000h,022h,000h,020h,000h,01eh,000h,01ch,000h,01bh,000h,019h,000h	; 8906  &.$.". .........
	defb 018h,000h,016h,000h,015h,000h,014h,000h,013h,000h,012h,000h,011h,000h,010h,000h	; 8916  ................

; ----------------------------------------------------------------------
; DATOS ordenes_de_la_musica: La rutina de cada orden, de 0x80 a 0x8E
;   0x8926..0x8944  (30 bytes)
DATA_ordenes_de_la_musica:
	defb 06dh,086h,08bh,086h,0edh,086h,076h,086h,0e9h,086h,0bbh,086h,0fch,086h,033h,087h	; 8926  m.....v.......3.
	defb 0d5h,086h,07ch,087h,01fh,087h,096h,086h,0d3h,087h,0efh,087h,000h,088h	; 8936  ..|...........

; ----------------------------------------------------------------------
; DATOS estado_de_la_musica: La voz en curso, el tempo, la copia de los
;   registros del PSG y las tres fichas de 46 bytes
;   0x8944..0x89e9  (165 bytes)
DATA_estado_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8944  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8954  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8964  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8974  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8984  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8994  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89a4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89b4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89c4  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89d4  ................
	defb 000h,000h,000h,000h,000h	; 89e4

; ----------------------------------------------------------------------
; DATOS vueltas_de_la_musica: Por donde seguir tras cada frase, y el
;   transporte de cada voz
;   0x89e9..0x89f2  (9 bytes)
DATA_vueltas_de_la_musica:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 89e9  .........

; ----------------------------------------------------------------------
; DATOS instrumentos: Los de la musica: siete, de quince bytes
;   0x89f2..0x8a5b  (105 bytes)
DATA_instrumentos:
	defb 007h,000h,000h,000h,000h,0feh,000h,000h,000h,000h,001h,000h,000h,000h,000h,00ah	; 89f2  ................
	defb 000h,000h,000h,000h,0ffh,000h,000h,000h,000h,002h,000h,000h,000h,000h,006h,000h	; 8a02  ................
	defb 01eh,000h,000h,0feh,000h,0e2h,000h,000h,001h,000h,001h,000h,000h,001h,001h,000h	; 8a12  ................
	defb 000h,000h,004h,0fch,000h,000h,000h,001h,001h,000h,000h,000h,001h,001h,001h,001h	; 8a22  ................
	defb 000h,004h,0fch,003h,0fdh,000h,001h,001h,001h,001h,000h,001h,001h,014h,001h,000h	; 8a32  ................
	defb 000h,0f1h,000h,000h,000h,003h,001h,000h,000h,000h,007h,000h,001h,001h,000h,0ffh	; 8a42  ................
	defb 000h,001h,0ffh,000h,002h,000h,001h,001h,000h	; 8a52  .........

; ----------------------------------------------------------------------
; DATOS instrumentos_de_ruido: Los del ruido: dos, de seis bytes
;   0x8a5b..0x8a67  (12 bytes)
DATA_instrumentos_de_ruido:
	defb 00ah,000h,003h,000h,001h,000h,01eh,000h,0f7h,000h,001h,000h	; 8a5b  ............

; ----------------------------------------------------------------------
; DATOS frases_de_la_musica: Donde empieza cada una
;   0x8a67..0x8a91  (42 bytes)
DATA_frases_de_la_musica:
	defb 091h,08ah,0a2h,08ah,0b3h,08ah,0c4h,08ah,0d5h,08ah,0e6h,08ah,005h,08bh,0f7h,08ah	; 8a67  ................
	defb 0feh,08ah,071h,08bh,091h,08ah,091h,08ah,091h,08ah,091h,08ah,091h,08ah,091h,08ah	; 8a77  ..q.............
	defb 091h,08ah,091h,08ah,091h,08ah,091h,08ah,091h,08ah	; 8a87  ..........

; ----------------------------------------------------------------------
; DATOS notas_de_las_frases: Las frases
;   0x8a91..0x8bf5  (356 bytes)
DATA_notas_de_las_frases:
	defb 087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,021h,084h,024h,01ch,084h,024h	; 8a91  ..........!.$..$
	defb 08dh,087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,021h,084h,024h,01ch,01eh	; 8aa1  ...........!.$..
	defb 020h,08dh,087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,084h,084h,028h,084h	; 8ab1   .............(.
	defb 084h,028h,08dh,087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,084h,084h,028h	; 8ac1  .(.............(
	defb 026h,024h,023h,08dh,087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,024h,084h	; 8ad1  &$#...........$.
	defb 028h,01fh,084h,028h,08dh,087h,000h,080h,00eh,083h,008h,081h,001h,08ah,000h,024h	; 8ae1  (..(...........$
	defb 084h,028h,01fh,021h,023h,08dh,084h,084h,02bh,084h,084h,02bh,08dh,084h,084h,02bh	; 8af1  .(.!#...+..+...+
	defb 029h,028h,026h,08dh,080h,00eh,083h,0b8h,084h,083h,008h,01ch,021h,084h,023h,024h	; 8b01  )(&.........!.#$
	defb 084h,026h,028h,029h,027h,028h,084h,01ch,021h,084h,023h,024h,084h,026h,028h,029h	; 8b11  .&()'(..!.#$.&()
	defb 027h,028h,084h,028h,02dh,084h,02dh,02bh,084h,02bh,028h,084h,028h,02ah,084h,02bh	; 8b21  '(.(-.-+.+(.(*.+
	defb 083h,030h,08ah,002h,02ah,08ah,000h,083h,008h,028h,029h,028h,026h,024h,023h,021h	; 8b31  .0..*....()(&$#!
	defb 084h,023h,024h,084h,026h,028h,029h,027h,028h,084h,01ch,021h,084h,023h,024h,084h	; 8b41  .#$.&()'(..!.#$.
	defb 026h,028h,029h,027h,028h,084h,028h,02dh,02bh,029h,02bh,029h,028h,029h,028h,026h	; 8b51  &()'(.(-+)+)()(&
	defb 028h,026h,024h,026h,024h,023h,024h,023h,021h,023h,024h,023h,021h,084h,084h,08dh	; 8b61  (&$&$#$#!#$#!...
	defb 083h,010h,029h,083h,008h,028h,083h,010h,029h,083h,008h,026h,083h,010h,029h,083h	; 8b71  ..)..(..)..&..).
	defb 008h,02dh,083h,010h,02bh,083h,008h,029h,083h,010h,028h,083h,008h,026h,083h,010h	; 8b81  .-..+..)..(..&..
	defb 024h,083h,008h,026h,083h,010h,028h,083h,008h,021h,083h,010h,023h,083h,008h,024h	; 8b91  $..&..(..!..#..$
	defb 083h,010h,026h,083h,008h,025h,083h,010h,026h,083h,008h,025h,083h,010h,026h,083h	; 8ba1  ..&..%..&..%..&.
	defb 008h,029h,083h,010h,028h,083h,008h,026h,083h,018h,025h,026h,083h,010h,028h,083h	; 8bb1  .)..(..&..%&..(.
	defb 008h,025h,083h,010h,026h,083h,008h,028h,029h,026h,028h,029h,026h,028h,029h,02dh	; 8bc1  .%..&..()&()&()-
	defb 02ch,02dh,029h,026h,028h,021h,024h,028h,02bh,029h,028h,02dh,02fh,030h,02fh,02dh	; 8bd1  ,-)&(!$(+)(-/0/-
	defb 02fh,02ch,028h,02fh,02ch,028h,02fh,02ch,028h,032h,030h,02fh,083h,060h,08ah,002h	; 8be1  /,(/,(/,(20/.`..
	defb 02dh,08ah,000h,08dh	; 8bf1

; ----------------------------------------------------------------------
; DATOS musica_voz_1: La partitura, primera voz
;   0x8bf5..0x8cea  (245 bytes)
DATA_musica_voz_1:
	defb 085h,064h,08eh,006h,08ch,000h,08ch,001h,08ch,000h,08ch,001h,08ch,000h,08ch,001h	; 8bf5  .d..............
	defb 08ch,000h,08ch,001h,08ch,000h,08ch,004h,08eh,0fch,08ch,004h,08eh,0feh,08ch,004h	; 8c05  ................
	defb 08eh,006h,08ch,000h,08ch,001h,08ch,000h,08ch,001h,087h,006h,08ah,000h,080h,00dh	; 8c15  ................
	defb 081h,001h,08eh,006h,021h,024h,028h,024h,028h,02bh,026h,029h,02dh,021h,024h,028h	; 8c25  ....!$($(+&)-!$(
	defb 026h,029h,02dh,021h,024h,028h,023h,028h,02ah,028h,084h,084h,08ch,000h,08ch,001h	; 8c35  &)-!$(#(*(......
	defb 08ch,000h,08ch,001h,08ch,000h,08ch,001h,08ch,000h,08ch,001h,08ch,000h,08ch,004h	; 8c45  ................
	defb 08eh,0fch,08ch,004h,08eh,0feh,08ch,004h,08eh,006h,08ch,000h,08ch,001h,08ch,000h	; 8c55  ................
	defb 08ch,001h,087h,006h,08ah,000h,080h,00dh,081h,001h,08eh,006h,021h,024h,028h,024h	; 8c65  ............!$($
	defb 028h,02bh,026h,029h,02dh,021h,024h,028h,026h,029h,02dh,021h,024h,028h,023h,028h	; 8c75  (+&)-!$(&)-!$(#(
	defb 02ah,028h,084h,084h,08eh,00bh,08ch,000h,08ch,000h,08eh,006h,08ch,000h,08ch,001h	; 8c85  *(..............
	defb 08eh,00ah,08ch,004h,08ch,004h,08eh,003h,08ch,004h,08ch,004h,08eh,00bh,08ch,000h	; 8c95  ................
	defb 08ch,000h,08eh,006h,08ch,000h,08ch,001h,08eh,00ah,08ch,004h,08ch,004h,08eh,006h	; 8ca5  ................
	defb 08ch,000h,08ch,001h,08eh,00bh,08ch,000h,08ch,000h,08eh,006h,08ch,000h,08ch,001h	; 8cb5  ................
	defb 08eh,00ah,08ch,004h,08ch,004h,08eh,003h,08ch,004h,08ch,004h,08eh,00bh,08ch,000h	; 8cc5  ................
	defb 08ch,000h,08eh,006h,08ch,000h,08ch,001h,08eh,00ah,08ch,004h,08ch,004h,08eh,006h	; 8cd5  ................
	defb 08ch,000h,08ch,001h,082h	; 8ce5

; ----------------------------------------------------------------------
; DATOS musica_voz_2: La partitura, segunda voz
;   0x8cea..0x8d03  (25 bytes)
DATA_musica_voz_2:
	defb 085h,064h,087h,006h,08ah,000h,081h,001h,08eh,012h,08ch,006h,08eh,006h,08ch,006h	; 8cea  .d..............
	defb 08eh,012h,08ch,009h,08eh,006h,08ch,009h,082h	; 8cfa  .........

; ----------------------------------------------------------------------
; DATOS musica_voz_3: La partitura, tercera voz
;   0x8d03..0x8dfe  (251 bytes)
DATA_musica_voz_3:
	defb 085h,064h,08eh,006h,08ch,002h,08ch,003h,08ch,002h,08ch,003h,08ch,002h,08ch,003h	; 8d03  .d..............
	defb 08ch,002h,08ch,003h,08ch,002h,08ch,007h,08eh,0fch,08ch,007h,08eh,0feh,08ch,007h	; 8d13  ................
	defb 08eh,006h,08ch,002h,08ch,003h,08ch,002h,08ch,003h,087h,006h,080h,00ah,08ah,000h	; 8d23  ................
	defb 081h,001h,08eh,012h,01ch,021h,024h,01fh,024h,028h,021h,026h,029h,01ch,021h,024h	; 8d33  .....!$.$(!&).!$
	defb 021h,024h,029h,01ch,021h,024h,01ch,020h,023h,021h,084h,084h,08eh,006h,08ch,002h	; 8d43  !$).!$. #!......
	defb 08ch,003h,08ch,002h,08ch,003h,08ch,002h,08ch,003h,08ch,002h,08ch,003h,08ch,002h	; 8d53  ................
	defb 08ch,007h,08eh,0fch,08ch,007h,08eh,0feh,08ch,007h,08eh,006h,08ch,002h,08ch,003h	; 8d63  ................
	defb 08ch,002h,08ch,003h,087h,006h,080h,00ah,08ah,000h,081h,001h,08eh,012h,01ch,021h	; 8d73  ...............!
	defb 024h,01fh,024h,028h,021h,026h,029h,01ch,021h,024h,021h,024h,029h,01ch,021h,024h	; 8d83  $.$(!&).!$!$).!$
	defb 01ch,020h,023h,021h,084h,084h,08eh,00bh,08ch,002h,08ch,002h,08eh,006h,08ch,002h	; 8d93  . #!............
	defb 08ch,003h,08eh,00ah,08ch,007h,08ch,007h,08eh,006h,08ch,002h,08eh,003h,08ch,007h	; 8da3  ................
	defb 08eh,00bh,08ch,002h,08ch,002h,08eh,006h,08ch,002h,08ch,003h,08eh,00ah,08ch,007h	; 8db3  ................
	defb 08ch,007h,08eh,006h,08ch,002h,08ch,003h,08eh,00bh,08ch,002h,08ch,002h,08eh,006h	; 8dc3  ................
	defb 08ch,002h,08ch,003h,08eh,00ah,08ch,007h,08ch,007h,08eh,006h,08ch,002h,08eh,003h	; 8dd3  ................
	defb 08ch,007h,08eh,00bh,08ch,002h,08ch,002h,08eh,006h,08ch,002h,08ch,003h,08eh,00ah	; 8de3  ................
	defb 08ch,007h,08ch,007h,08eh,006h,08ch,002h,08ch,003h,082h	; 8df3  ...........

; ======================================================================
; CODIGO 0x8dfe..0x8e16  (24 bytes)
; ======================================================================


calla_las_tres_voces:		; Las tres, a una partitura vacia
	ld de,00000h		;8dfe
	xor a			;8e01   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;8e02   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;8e05
	ld a,001h		;8e08
	call prepara_la_voz		;8e0a   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,00000h		;8e0d
	ld a,002h		;8e10
	call prepara_la_voz		;8e12   ; borra la ficha de la voz A y le apunta la partitura DE
	ret			;8e15   ; fin de calla_las_tres_voces

; ----------------------------------------------------------------------
; DATOS variables: Todas las de la partida
;   0x8e16..0x8e5b  (69 bytes)
DATA_variables:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,000h,000h,000h,000h,000h	; 8e16  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e26  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e36  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e46  ................
	defb 000h,000h,000h,000h,000h	; 8e56

; ----------------------------------------------------------------------
; DATOS planos_de_las_zonas: Donde empieza cada uno de los cuatro
;   0x8e5b..0x8e63  (8 bytes)
DATA_planos_de_las_zonas:
	defb 08eh,0c1h,09eh,0c6h,026h,0c9h,036h,0ceh	; 8e5b  ....&.6.

; ----------------------------------------------------------------------
; DATOS anchos_de_las_zonas: En losetas: 36, 18, 36 y 30
;   0x8e63..0x8e67  (4 bytes)
DATA_anchos_de_las_zonas:
	defb 024h,012h,024h,01eh	; 8e63

; ----------------------------------------------------------------------
; DATOS fichas_de_las_balas: Doce, de siete bytes: cuatro del pirata y ocho de
;   los enemigos
;   0x8e67..0x8ebb  (84 bytes)
DATA_fichas_de_las_balas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e67  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e77  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e87  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8e97  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ea7  ................
	defb 000h,000h,000h,000h	; 8eb7

; ----------------------------------------------------------------------
; DATOS fichas_de_los_objetos: Seis bytes cada una: clase, sitio, tamanio y
;   zona
;   0x8ebb..0x900c  (337 bytes)
DATA_fichas_de_los_objetos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ebb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ecb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8edb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8eeb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8efb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fcb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8feb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8ffb  ................
	defb 0ffh	; 900b

; ----------------------------------------------------------------------
; DATOS fichas_de_los_enemigos: Nueve, de siete bytes
;   0x900c..0x904b  (63 bytes)
DATA_fichas_de_los_enemigos:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 900c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 901c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 902c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 903c  ...............

; ----------------------------------------------------------------------
; DATOS pasadizos: Seis: donde hay que disparar, en que zona, a cual lleva y a
;   que sitio
;   0x904b..0x906f  (36 bytes)
DATA_pasadizos:
	defb 038h,028h,000h,002h,00bh,007h,064h,028h,000h,002h,017h,007h,038h,028h,002h,000h	; 904b  8(....d(....8(..
	defb 00bh,007h,068h,028h,002h,000h,016h,007h,00ch,00ch,002h,003h,001h,001h,00ch,00ch	; 905b  ..h(............
	defb 003h,002h,001h,001h	; 906b

; ----------------------------------------------------------------------
; DATOS que_se_reparte: La clase de cada objeto, en orden
;   0x906f..0x9097  (40 bytes)
DATA_que_se_reparte:
	defb 001h,001h,001h,001h,001h,001h,001h,002h,002h,004h,004h,001h,001h,002h,002h,005h	; 906f  ................
	defb 004h,001h,001h,001h,002h,002h,002h,002h,004h,004h,005h,001h,001h,002h,002h,004h	; 907f  ................
	defb 004h,004h,005h,005h,005h,005h,005h,005h	; 908f  ........

; ----------------------------------------------------------------------
; DATOS sitios_para_los_objetos: Parejas de columna y fila, zona por zona
;   0x9097..0x9100  (105 bytes)
DATA_sitios_para_los_objetos:
	defb 007h,029h,006h,059h,007h,00eh,010h,07dh,00fh,028h,017h,021h,022h,048h,024h,05ch	; 9097  .).Y...}.(.!"H$\
	defb 023h,080h,020h,00ch,028h,06eh,032h,081h,030h,002h,03bh,021h,03eh,051h,03fh,018h	; 90a7  #. .(n2.0.;!>Q?.
	defb 01bh,019h,015h,042h,014h,02ch,01ch,018h,033h,00dh,020h,020h,003h,054h,002h,08bh	; 90b7  ...B.,..3.  .T..
	defb 002h,030h,00fh,047h,016h,056h,016h,074h,01fh,048h,02eh,052h,02eh,061h,01fh,08bh	; 90c7  .0.G.V.t.H.R.a..
	defb 031h,020h,042h,061h,043h,021h,030h,018h,028h,089h,03ch,019h,015h,030h,038h,019h	; 90d7  1 BaC!0.(.<..08.
	defb 03dh,051h,004h,073h,043h,02eh,042h,004h,042h,05eh,005h,05ah,015h,05eh,021h,066h	; 90e7  =Q.sC.B.B^.Z.^!f
	defb 005h,06eh,006h,06eh,021h,073h,015h,02ah,00eh	; 90f7  .n.n!s.*.

; ----------------------------------------------------------------------
; DATOS trampas: Veinte, de seis bytes, y el 255 del final
;   0x9100..0x9179  (121 bytes)
DATA_trampas:
	defb 000h,009h,009h,000h,000h,000h,000h,00bh,009h,000h,000h,000h,000h,008h,009h,000h	; 9100  ................
	defb 000h,000h,000h,00ah,00ah,000h,000h,000h,000h,00bh,00ah,000h,000h,000h,000h,01bh	; 9110  ................
	defb 006h,000h,000h,000h,000h,01bh,00dh,000h,000h,000h,000h,01eh,00dh,000h,000h,000h	; 9120  ................
	defb 000h,01bh,00eh,000h,000h,000h,000h,01ch,00eh,000h,000h,000h,000h,01eh,00eh,000h	; 9130  ................
	defb 000h,000h,002h,012h,007h,000h,000h,000h,002h,013h,006h,000h,000h,000h,002h,015h	; 9140  ................
	defb 006h,000h,000h,000h,002h,017h,006h,000h,000h,000h,002h,015h,007h,000h,000h,000h	; 9150  ................
	defb 002h,017h,00dh,000h,000h,000h,002h,013h,00ch,000h,000h,000h,002h,014h,00ch,000h	; 9160  ................
	defb 000h,000h,002h,015h,00ch,000h,000h,000h,0ffh	; 9170  .........

; ----------------------------------------------------------------------
; DATOS aguante_de_las_trampas: Lo que duran sus tres pasos
;   0x9179..0x91b5  (60 bytes)
DATA_aguante_de_las_trampas:
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9179  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9189  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 9199  ................
	defb 001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 91a9  ............

; ----------------------------------------------------------------------
; DATOS cofres: Diez, de seis bytes: donde estan, que llevan y donde lo dejan
;   0x91b5..0x91f3  (62 bytes)
DATA_cofres:
	defb 001h,010h,008h,000h,012h,00ch,001h,040h,008h,000h,042h,00ch,001h,02ch,030h,000h	; 91b5  .......@..B..,0.
	defb 02eh,034h,001h,004h,03ch,000h,004h,040h,001h,040h,040h,000h,03eh,040h,002h,030h	; 91c5  .4..<..@.@@.>@.0
	defb 014h,000h,035h,015h,002h,004h,040h,000h,004h,042h,002h,07ch,040h,000h,081h,040h	; 91d5  ..5...@..B.|@..@
	defb 003h,044h,010h,000h,042h,010h,003h,05ch,038h,009h,05dh,03ch,01bh,01ch	; 91e5  .D..B..\8.]<..

; ----------------------------------------------------------------------
; DATOS cofres_cerrados: Las dos losetas de cada uno
;   0x91f3..0x9207  (20 bytes)
DATA_cofres_cerrados:
	defb 01ah,000h,01ah,000h,01ah,000h,01ah,000h,01ah,000h,01ah,000h,01ah,000h,01ah,000h	; 91f3  ................
	defb 01ah,000h,01ah,000h	; 9203

; ----------------------------------------------------------------------
; DATOS que_llevan_los_cofres: Los nueve contenidos, para repartirlos
;   0x9207..0x9210  (9 bytes)
DATA_que_llevan_los_cofres:
	defb 007h,007h,007h,007h,008h,008h,008h,008h,006h	; 9207  .........

; ----------------------------------------------------------------------
; DATOS pasos_del_canionazo: Que dibujo va en cada uno de los catorce
;   0x9210..0x921e  (14 bytes)
DATA_pasos_del_canionazo:
	defb 006h,005h,004h,003h,000h,001h,001h,002h,002h,002h,001h,001h,000h,000h	; 9210  ..............

; ----------------------------------------------------------------------
; DATOS avance_de_la_bala: Lo que sube en cada paso
;   0x921e..0x922c  (14 bytes)
DATA_avance_de_la_bala:
	defb 000h,000h,000h,000h,001h,001h,001h,001h,001h,001h,001h,001h,001h,001h	; 921e  ..............

; ----------------------------------------------------------------------
; DATOS dibujos_del_canionazo: Donde esta cada uno, su ancho y su alto
;   0x922c..0x9248  (28 bytes)
DATA_dibujos_del_canionazo:
	defb 08eh,0bch,010h,002h,0ceh,0bch,010h,002h,00eh,0bdh,010h,002h,04eh,0bdh,018h,003h	; 922c  ............N...
	defb 0deh,0bdh,018h,003h,06eh,0beh,018h,003h,0feh,0beh,018h,003h	; 923c  ....n.......

; ----------------------------------------------------------------------
; DATOS relleno_9248: Ceros
;   0x9248..0x92ac  (100 bytes)
DATA_relleno_9248:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9248  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9258  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9268  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9278  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9288  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9298  ................
	defb 000h,000h,000h,000h	; 92a8

; ======================================================================
; CODIGO 0x92ac..0x93ae  (258 bytes)
; ======================================================================


arranque:		; Pila, musica, una tecla y la pantalla del marcador
	di			;92ac   ; sin interrupciones mientras: la pila del BASIC
	ld (09667h),sp		;92ad   ; guarda la pila del BASIC
	ld sp,0fde8h		;92b1
	call empieza_la_musica		;92b4   ; las tres voces, y la interrupcion del menu
	ei			;92b7   ; vuelven las interrupciones, y con ellas la musica
	call espera_una_tecla		;92b8   ; hasta que haya alguna
	call calla_las_tres_voces		;92bb   ; las tres, a una partitura vacia
	halt			;92be
	di			;92bf   ; sin interrupciones mientras: registros, puntos, colores y casillas
	call prepara_la_pantalla		;92c0   ; registros, puntos, colores y casillas
	ld a,0c3h		;92c3
	ld (00038h),a		;92c5
	ld hl,0a3cch		;92c8   ; la rutina: si hay un efecto apuntado, lo pone
	ld (00039h),hl		;92cb
	ld hl,04600h		;92ce
	ld de,05ef0h		;92d1
	ld bc,0c008h		;92d4
	call pinta_un_dibujo		;92d7   ; B columnas y C lineas de DE, en HL de la VRAM
partida_nueva:		; Menu, y todo a su sitio
	di			;92da   ; sin interrupciones mientras: tres opciones y jugar
	ld sp,0fde8h		;92db
	call menu		;92de   ; tres opciones y jugar
	call borra_la_pantalla		;92e1   ; los colores a negro
	ld bc,01808h		;92e4
	ld hl,02600h		;92e7
	ld de,0d26eh		;92ea   ; los del marcador, y dos figuras mas
	call rellena_casillas		;92ed   ; ocho veces cada byte
	ld a,r		;92f0   ; un numero al azar: el registro R
	ld l,a			;92f2   ; un numero al azar, a L
	ld a,r		;92f3   ; un numero al azar: el registro R
	ld h,a			;92f5   ; un numero al azar, a H
	ld (08e53h),hl		;92f6   ; guarda el dado
	call pon_las_trampas		;92f9   ; en el plano, y su aguante al azar
	call cierra_los_cofres		;92fc   ; los diez, al empezar
	call borra_a_los_enemigos		;92ff   ; los nueve
	call al_empezar		;9302   ; donde sale, treinta balas, tres vidas
	call reparte_los_objetos		;9305   ; al azar, entre los sitios de cada zona
	call llena_los_cofres		;9308   ; reparte los nueve contenidos
	call borra_el_bufer		;930b   ; puntos y colores
	call pinta_la_bandera		;930e   ; con tres calaveras
	call pinta_las_balas		;9311   ; dos cifras
	call negro_sobre_blanco		;9314   ; los tres tercios de la ventana
una_vuelta:		; La vuelta entera de la partida
	ld sp,0fde8h		;9317
	ei			;931a   ; vuelven las interrupciones, y con ellas la musica
	call truco_de_las_vidas		;931b   ; U, X, Y y Z a la vez
	call mira_la_pausa		;931e   ; Y espera otra tecla
	call sin_municion		;9321   ; si faltan cofres por abrir, se acabo
	call abordaje_sin_fin		;9324   ; repone los doscientos enemigos mientras siga la pasarela
	call baja_la_fuerza		;9327   ; poco a poco, ella sola
	call saca_el_decimo_cofre		;932a   ; con los nueve abiertos y sin enemigos
	call corre_la_pantalla		;932d   ; lo que haya pedido el pirata, de ocho en ocho puntos
	call saca_enemigos		;9330   ; por los bordes, mientras falten
	call balas_contra_enemigos		;9333   ; cada una con cada uno
	call pisa_una_trampa		;9336   ; cruje, se abre y se cae
	call cruza_la_escalera		;9339   ; entre la cubierta y el camarote, por el borde
	call monta_la_ventana		;933c   ; siete por siete losetas del plano, al bufer
	call pinta_los_objetos		;933f   ; los que caigan en la ventana
	call mueve_a_los_enemigos		;9342   ; los nueve
	call mueve_las_balas		;9345   ; las doce
	call mira_si_lo_matan		;9348   ; enemigos y balas
	call mueve_al_pirata		;934b   ; lee el mando, lo tuerce si esta borracho, anda y dispara
	call enciende_el_canion		;934e   ; detras del de cubierta, con la antorcha en la mano
	call mira_lo_que_coge		;9351   ; si esta encima de un objeto
	call parpadea_la_proteccion		;9354   ; en el marcador
	call vuela_la_bala		;9357   ; catorce pasos
	call ensenia_la_ventana		;935a   ; los tres tercios del bufer, a la VRAM
	ld a,0f7h		;935d
	out (0aah),a		;935f
	in a,(0a9h)		;9361
	bit 4,a		;9363   ; bit 4 de A?
	nop			;9365
	nop			;9366
	nop			;9367
	jr una_vuelta		;9368   ; la vuelta entera de la partida
truco_de_las_vidas:		; U, X, Y y Z a la vez: cambia el dec a de 0x960A por un or a
	ld a,0f5h		;936a   ; 0xF5, para el dec a de las vidas, que cambia el truco
	out (0aah),a		;936c
	in a,(0a9h)		;936e
	cp 01bh		;9370   ; 0x1B?
	ret nz			;9372   ; sale de truco_de_las_vidas si no es igual
	ld a,0b7h		;9373   ; 0xB7, para el dec a de las vidas, que cambia el truco
	ld (0960ah),a		;9375   ; guarda el dec a de las vidas, que cambia el truco
	ret			;9378   ; fin de truco_de_las_vidas
mueve_al_pirata:		; Lee el mando, lo tuerce si esta borracho, anda y dispara
	ld a,(08e38h)		;9379   ; los pasos de la caida
	and a			;937c   ; es cero? (los pasos de la caida)
	jp nz,cae_el_pirata		;937d   ; no: ocho dibujos, y se pierde una vida
	call lee_el_mando		;9380   ; E, las cinco teclas
	call borracho		;9383   ; cambia las teclas al azar
	ld a,e			;9386
	ld (08e40h),a		;9387   ; guarda el mando leido
	call mira_el_disparo		;938a   ; uno por pulsacion
	ld bc,(08e23h)		;938d   ; la X del pirata
	ld (08e2dh),bc		;9391   ; guarda el sitio de la figura
	call segun_el_mando		;9395   ; las ocho direcciones
pinta_al_pirata:		; Segun hacia donde mira y su paso
	call pinta_la_antorcha		;9398   ; mientras la lleva
	ld a,(08e22h)		;939b   ; el paso del pirata
	ld (08e4bh),a		;939e   ; guarda un apunte de paso
	ld a,(08e20h)		;93a1   ; hacia donde mira el pirata
	ld hl,093aeh		;93a4   ; cuatro de cada lado, y sus mascaras
	ld bc,(08e23h)		;93a7   ; la X del pirata
	jp pinta_una_figura_grande		;93ab   ; A, hacia donde mira

; ----------------------------------------------------------------------
; DATOS dibujos_del_pirata: Cuatro de cada lado, y sus mascaras
;   0x93ae..0x93ce  (32 bytes)
DATA_dibujos_del_pirata:
	defb 0b6h,093h,0beh,093h,0b6h,093h,0c6h,093h,008h,046h,098h,046h,028h,047h,098h,046h	; 93ae  .........F.F(G.F
	defb 0b8h,047h,048h,048h,0d8h,048h,048h,048h,068h,049h,0f8h,049h,088h,04ah,0f8h,049h	; 93be  .GHH.HHHhI.I.J.I

; ======================================================================
; CODIGO 0x93ce..0x9667  (665 bytes)
; ======================================================================


segun_el_mando:		; Las ocho direcciones
	ld a,(08e40h)		;93ce   ; el mando leido
	and 00fh		;93d1   ; el mando leido: solo los bits de 0x0F
	jr z,segun_el_mando_1		;93d3   ; si: adelante, a 0x93FB: si sigue pulsado el disparo
	cp 009h		;93d5   ; el mando leido: 9?
	jp z,anda_arriba_y_derecha		;93d7   ; si: en diagonal
	cp 005h		;93da   ; el mando leido: 5?
	jp z,anda_abajo_y_derecha		;93dc   ; si: en diagonal
	cp 006h		;93df   ; el mando leido: 6?
	jp z,anda_abajo_e_izquierda		;93e1   ; si: en diagonal
	cp 00ah		;93e4   ; el mando leido: 0x0A?
	jp z,anda_arriba_e_izquierda		;93e6   ; si: en diagonal
	cp 008h		;93e9   ; el mando leido: 8?
	jp z,anda_hacia_arriba		;93eb   ; si: seis puntos, si no hay nada delante
	cp 004h		;93ee   ; el mando leido: 4?
	jp z,anda_hacia_abajo		;93f0   ; si: seis puntos, si no hay nada delante
	cp 002h		;93f3   ; el mando leido: 2?
	jr z,anda_a_la_izquierda		;93f5   ; si: seis puntos, si no hay nada delante
	cp 001h		;93f7   ; el mando leido: 1?
	jr z,anda_a_la_derecha		;93f9   ; si: seis puntos, si no hay nada delante
segun_el_mando_1:
	ret			;93fb   ; fin de segun_el_mando
mira_el_disparo:		; Uno por pulsacion
	bit 4,e		;93fc   ; bit 4 de E?
	jr nz,mira_el_disparo_1		;93fe   ; si: adelante, a 0x9405: si sigue pulsado el disparo
	xor a			;9400   ; A a cero, para si sigue pulsado el disparo
	ld (08e3fh),a		;9401   ; guarda si sigue pulsado el disparo
	ret			;9404   ; fin de mira_el_disparo
mira_el_disparo_1:
	ld a,(08e3fh)		;9405   ; si sigue pulsado el disparo
	and a			;9408   ; es cero? (si sigue pulsado el disparo)
	ret nz			;9409   ; sale de mira_el_disparo si no es cero: si sigue pulsado el disparo
	cpl			;940a
	ld (08e3fh),a		;940b   ; guarda si sigue pulsado el disparo
	call mira_los_pasadizos		;940e   ; al disparar en su sitio, se cambia de zona
	jp dispara		;9411   ; una bala, si queda alguna
anda_a_la_derecha:		; Seis puntos, si no hay nada delante
	ld a,(08e20h)		;9414   ; hacia donde mira el pirata
	cp 003h		;9417   ; hacia donde mira el pirata: 3?
	jr z,gira_hacia_la_derecha		;9419   ; si: primero se da la vuelta
	ld a,001h		;941b   ; 1, para hacia donde mira el pirata
	ld (08e20h),a		;941d   ; guarda hacia donde mira el pirata
	call tope_por_la_derecha		;9420   ; si es el borde del plano, no sigue
	call choca_por_la_derecha		;9423   ; mira las casillas de delante
	ret nz			;9426   ; sale de anda_a_la_derecha si choca_por_la_derecha vuelve con NZ
	ld a,(08e22h)		;9427   ; el paso del pirata
	inc a			;942a   ; el paso del pirata + 1
	and 003h		;942b   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;942d   ; guarda el paso del pirata
avanza_a_la_derecha:		; Y si se acerca al borde, corre la pantalla
	ld a,(08e23h)		;9430   ; la X del pirata
	add a,006h		;9433   ; la X del pirata + 6
	ld (08e23h),a		;9435   ; guarda la X del pirata
	cp 088h		;9438   ; la X del pirata: 0x88?
	ret c			;943a   ; sale de avanza_a_la_derecha si es menor
	ld a,007h		;943b   ; 7, para lo que falta por correr de lado
	ld (08e30h),a		;943d   ; guarda lo que falta por correr de lado
	ret			;9440   ; fin de avanza_a_la_derecha
gira_hacia_la_derecha:		; Primero se da la vuelta
	ld a,002h		;9441   ; 2, para hacia donde mira el pirata
	ld (08e20h),a		;9443   ; guarda hacia donde mira el pirata
	inc a			;9446   ; 2, para hacia donde mira el pirata + 1
	ld (08e21h),a		;9447   ; guarda si acaba de girar
	ret			;944a   ; fin de gira_hacia_la_derecha
anda_a_la_izquierda:		; Seis puntos, si no hay nada delante
	ld a,(08e20h)		;944b   ; hacia donde mira el pirata
	cp 001h		;944e   ; hacia donde mira el pirata: 1?
	jr z,gira_hacia_la_izquierda		;9450   ; si: primero se da la vuelta
	ld a,003h		;9452   ; 3, para hacia donde mira el pirata
	ld (08e20h),a		;9454   ; guarda hacia donde mira el pirata
	call tope_por_la_izquierda		;9457   ; si es el borde del plano, no sigue
	call choca_por_la_izquierda		;945a   ; mira las casillas de delante
	ret nz			;945d   ; sale de anda_a_la_izquierda si choca_por_la_izquierda vuelve con NZ
	ld a,(08e22h)		;945e   ; el paso del pirata
	inc a			;9461   ; el paso del pirata + 1
	and 003h		;9462   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;9464   ; guarda el paso del pirata
avanza_a_la_izquierda:		; Y si se acerca al borde, corre la pantalla
	ld a,(08e23h)		;9467   ; la X del pirata
	sub 006h		;946a   ; la X del pirata - 6
	ld (08e23h),a		;946c   ; guarda la X del pirata
	cp 020h		;946f   ; la X del pirata: 0x20?
	ret nc			;9471   ; sale de avanza_a_la_izquierda si es mayor o igual
	ld a,0fah		;9472   ; 0xFA, para lo que falta por correr de lado
	ld (08e30h),a		;9474   ; guarda lo que falta por correr de lado
	ret			;9477   ; fin de avanza_a_la_izquierda
gira_hacia_la_izquierda:		; Primero se da la vuelta
	xor a			;9478   ; A a cero, para hacia donde mira el pirata
	ld (08e20h),a		;9479   ; guarda hacia donde mira el pirata
	inc a			;947c
	ld (08e21h),a		;947d   ; guarda si acaba de girar
	ret			;9480   ; fin de gira_hacia_la_izquierda
anda_hacia_abajo:		; Seis puntos, si no hay nada delante
	ld a,(08e20h)		;9481   ; hacia donde mira el pirata
	and a			;9484   ; es cero? (hacia donde mira el pirata)
	jr z,gira_hacia_abajo		;9485   ; si: primero se da la vuelta
	ld a,002h		;9487   ; 2, para hacia donde mira el pirata
	ld (08e20h),a		;9489   ; guarda hacia donde mira el pirata
	call tope_por_abajo		;948c   ; si es el borde del plano, no sigue
	call choca_por_abajo		;948f   ; mira las casillas de delante
	ret nz			;9492   ; sale de anda_hacia_abajo si choca_por_abajo vuelve con NZ
	ld a,(08e22h)		;9493   ; el paso del pirata
	inc a			;9496   ; el paso del pirata + 1
	and 003h		;9497   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;9499   ; guarda el paso del pirata
avanza_hacia_abajo:		; Y si se acerca al borde, corre la pantalla
	ld a,(08e24h)		;949c   ; la Y del pirata
	add a,006h		;949f   ; la Y del pirata + 6
	ld (08e24h),a		;94a1   ; guarda la Y del pirata
	cp 088h		;94a4   ; la Y del pirata: 0x88?
	ret c			;94a6   ; sale de avanza_hacia_abajo si es menor
	ld a,007h		;94a7   ; 7, para lo que falta por correr a lo alto
	ld (08e2fh),a		;94a9   ; guarda lo que falta por correr a lo alto
	ret			;94ac   ; fin de avanza_hacia_abajo
gira_hacia_abajo:		; Primero se da la vuelta
	ld a,003h		;94ad   ; 3, para hacia donde mira el pirata
	ld (08e20h),a		;94af   ; guarda hacia donde mira el pirata
	xor a			;94b2   ; A a cero, para si acaba de girar
	ld (08e21h),a		;94b3   ; guarda si acaba de girar
	ret			;94b6   ; fin de gira_hacia_abajo
anda_hacia_arriba:		; Seis puntos, si no hay nada delante
	ld a,(08e20h)		;94b7   ; hacia donde mira el pirata
	cp 002h		;94ba   ; hacia donde mira el pirata: 2?
	jr z,gira_hacia_arriba		;94bc   ; si: primero se da la vuelta
	xor a			;94be   ; A a cero, para hacia donde mira el pirata
	ld (08e20h),a		;94bf   ; guarda hacia donde mira el pirata
	call tope_por_arriba		;94c2   ; si es el borde del plano, no sigue
	call choca_por_arriba		;94c5   ; mira las casillas de delante
	ret nz			;94c8   ; sale de anda_hacia_arriba si choca_por_arriba vuelve con NZ
	ld a,(08e22h)		;94c9   ; el paso del pirata
	inc a			;94cc   ; el paso del pirata + 1
	and 003h		;94cd   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;94cf   ; guarda el paso del pirata
avanza_hacia_arriba:		; Y si se acerca al borde, corre la pantalla
	ld a,(08e24h)		;94d2   ; la Y del pirata
	sub 006h		;94d5   ; la Y del pirata - 6
	ld (08e24h),a		;94d7   ; guarda la Y del pirata
	cp 020h		;94da   ; la Y del pirata: 0x20?
	ret nc			;94dc   ; sale de avanza_hacia_arriba si es mayor o igual
	ld a,0fah		;94dd   ; 0xFA, para lo que falta por correr a lo alto
	ld (08e2fh),a		;94df   ; guarda lo que falta por correr a lo alto
	ret			;94e2   ; fin de avanza_hacia_arriba
gira_hacia_arriba:		; Primero se da la vuelta
	ld a,001h		;94e3   ; 1, para hacia donde mira el pirata
	ld (08e20h),a		;94e5   ; guarda hacia donde mira el pirata
	inc a			;94e8   ; 1, para hacia donde mira el pirata + 1
	ld (08e21h),a		;94e9   ; guarda si acaba de girar
	ret			;94ec   ; fin de gira_hacia_arriba
anda_arriba_y_derecha:		; En diagonal
	ld a,(08e20h)		;94ed   ; hacia donde mira el pirata
	ld c,a			;94f0   ; hacia donde mira el pirata, a C
	cp 003h		;94f1   ; hacia donde mira el pirata: 3?
	jr nz,anda_arriba_y_derecha_1		;94f3   ; no: adelante, a 0x94F7: hacia donde mira el pirata
	ld c,000h		;94f5
anda_arriba_y_derecha_1:
	cp 002h		;94f7   ; hacia donde mira el pirata: 2?
	jr nz,anda_arriba_y_derecha_2		;94f9   ; no: adelante, a 0x94FC: hacia donde mira el pirata
	dec c			;94fb
anda_arriba_y_derecha_2:
	ld a,c			;94fc
	ld (08e20h),a		;94fd   ; guarda hacia donde mira el pirata
	call tope_por_la_derecha		;9500   ; si es el borde del plano, no sigue
	call tope_por_arriba		;9503   ; si es el borde del plano, no sigue
	call choca_arriba_y_derecha		;9506   ; las dos
	ret nz			;9509   ; sale de anda_arriba_y_derecha si choca_arriba_y_derecha vuelve con NZ
	ld a,(08e22h)		;950a   ; el paso del pirata
	inc a			;950d   ; el paso del pirata + 1
	and 003h		;950e   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;9510   ; guarda el paso del pirata
	call avanza_a_la_derecha		;9513   ; Y si se acerca al borde, corre la pantalla
	jp avanza_hacia_arriba		;9516   ; Y si se acerca al borde, corre la pantalla
anda_arriba_e_izquierda:		; En diagonal
	ld a,(08e20h)		;9519   ; hacia donde mira el pirata
	ld c,a			;951c   ; hacia donde mira el pirata, a C
	cp 001h		;951d   ; hacia donde mira el pirata: 1?
	jr nz,anda_arriba_e_izquierda_1		;951f   ; no: adelante, a 0x9523: hacia donde mira el pirata
	ld c,000h		;9521
anda_arriba_e_izquierda_1:
	cp 002h		;9523   ; hacia donde mira el pirata: 2?
	jr nz,anda_arriba_e_izquierda_2		;9525   ; no: adelante, a 0x9528: hacia donde mira el pirata
	inc c			;9527
anda_arriba_e_izquierda_2:
	ld a,c			;9528
	ld (08e20h),a		;9529   ; guarda hacia donde mira el pirata
	call tope_por_la_izquierda		;952c   ; si es el borde del plano, no sigue
	call tope_por_arriba		;952f   ; si es el borde del plano, no sigue
	call choca_arriba_e_izquierda		;9532   ; las dos
	ret nz			;9535   ; sale de anda_arriba_e_izquierda si choca_arriba_e_izquierda vuelve con NZ
	ld a,(08e22h)		;9536   ; el paso del pirata
	inc a			;9539   ; el paso del pirata + 1
	and 003h		;953a   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;953c   ; guarda el paso del pirata
	call avanza_a_la_izquierda		;953f   ; Y si se acerca al borde, corre la pantalla
	jp avanza_hacia_arriba		;9542   ; Y si se acerca al borde, corre la pantalla
anda_abajo_y_derecha:		; En diagonal
	ld a,(08e20h)		;9545   ; hacia donde mira el pirata
	ld c,a			;9548   ; hacia donde mira el pirata, a C
	cp 003h		;9549   ; hacia donde mira el pirata: 3?
	jr nz,anda_abajo_y_derecha_1		;954b   ; no: adelante, a 0x954F: hacia donde mira el pirata
	ld c,002h		;954d
anda_abajo_y_derecha_1:
	cp 000h		;954f   ; hacia donde mira el pirata: 0?
	jr nz,anda_abajo_y_derecha_2		;9551   ; no: adelante, a 0x9554: hacia donde mira el pirata
	inc c			;9553
anda_abajo_y_derecha_2:
	ld a,c			;9554
	ld (08e20h),a		;9555   ; guarda hacia donde mira el pirata
	call tope_por_la_derecha		;9558   ; si es el borde del plano, no sigue
	call tope_por_abajo		;955b   ; si es el borde del plano, no sigue
	call choca_abajo_y_derecha		;955e   ; las dos
	ret nz			;9561   ; sale de anda_abajo_y_derecha si choca_abajo_y_derecha vuelve con NZ
	ld a,(08e22h)		;9562   ; el paso del pirata
	inc a			;9565   ; el paso del pirata + 1
	and 003h		;9566   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;9568   ; guarda el paso del pirata
	call avanza_a_la_derecha		;956b   ; Y si se acerca al borde, corre la pantalla
	jp avanza_hacia_abajo		;956e   ; Y si se acerca al borde, corre la pantalla
anda_abajo_e_izquierda:		; En diagonal
	ld a,(08e20h)		;9571   ; hacia donde mira el pirata
	ld c,a			;9574   ; hacia donde mira el pirata, a C
	cp 000h		;9575   ; hacia donde mira el pirata: 0?
	jr nz,anda_abajo_e_izquierda_1		;9577   ; no: adelante, a 0x957B: hacia donde mira el pirata
	ld c,003h		;9579
anda_abajo_e_izquierda_1:
	cp 001h		;957b   ; hacia donde mira el pirata: 1?
	jr nz,anda_abajo_e_izquierda_2		;957d   ; no: adelante, a 0x9580: hacia donde mira el pirata
	inc c			;957f
anda_abajo_e_izquierda_2:
	ld a,c			;9580
	ld (08e20h),a		;9581   ; guarda hacia donde mira el pirata
	call tope_por_la_izquierda		;9584   ; si es el borde del plano, no sigue
	call tope_por_abajo		;9587   ; si es el borde del plano, no sigue
	call choca_abajo_e_izquierda		;958a   ; las dos
	ret nz			;958d   ; sale de anda_abajo_e_izquierda si choca_abajo_e_izquierda vuelve con NZ
	ld a,(08e22h)		;958e   ; el paso del pirata
	inc a			;9591   ; el paso del pirata + 1
	and 003h		;9592   ; el paso del pirata: solo los bits de 3
	ld (08e22h),a		;9594   ; guarda el paso del pirata
	call avanza_a_la_izquierda		;9597   ; Y si se acerca al borde, corre la pantalla
	jp avanza_hacia_abajo		;959a   ; Y si se acerca al borde, corre la pantalla
tope_por_la_derecha:		; Si es el borde del plano, no sigue
	ld hl,08e31h		;959d   ; la columna del plano
	ld a,(08e44h)		;95a0   ; el ancho del plano
	sub 005h		;95a3   ; el ancho del plano - 5
	cp (hl)			;95a5   ; el ancho del plano, contra la columna del plano
	ret nz			;95a6   ; sale de tope_por_la_derecha si no es igual
	ld a,(08e23h)		;95a7   ; la X del pirata
	cp 0a2h		;95aa   ; la X del pirata: 0xA2?
	ret c			;95ac   ; sale de tope_por_la_derecha si es menor (la X del pirata)
	pop hl			;95ad   ; saca HL, que se guardo antes de llegar aqui
	ret			;95ae   ; fin de tope_por_la_derecha
tope_por_la_izquierda:		; Si es el borde del plano, no sigue
	ld a,(08e31h)		;95af   ; la columna del plano
	cp 001h		;95b2   ; la columna del plano: 1?
	ret nz			;95b4   ; sale de tope_por_la_izquierda si no es igual (la columna del plano)
	ld a,(08e23h)		;95b5   ; la X del pirata
	cp 002h		;95b8   ; la X del pirata: 2?
	ret nc			;95ba   ; sale de tope_por_la_izquierda si es mayor o igual (la X del pirata)
	pop hl			;95bb   ; saca HL, que se guardo antes de llegar aqui
	ret			;95bc   ; fin de tope_por_la_izquierda
tope_por_arriba:		; Si es el borde del plano, no sigue
	ld a,(08e32h)		;95bd   ; la fila del plano
	cp 001h		;95c0   ; la fila del plano: 1?
	ret nz			;95c2   ; sale de tope_por_arriba si no es igual (la fila del plano)
	ld a,(08e24h)		;95c3   ; la Y del pirata
	cp 00ah		;95c6   ; la Y del pirata: 0x0A?
	ret nc			;95c8   ; sale de tope_por_arriba si es mayor o igual (la Y del pirata)
	pop hl			;95c9   ; saca HL, que se guardo antes de llegar aqui
	ret			;95ca   ; fin de tope_por_arriba
tope_por_abajo:		; Si es el borde del plano, no sigue
	ld a,(08e32h)		;95cb   ; la fila del plano
	cp 00dh		;95ce   ; la fila del plano: 0x0D?
	ret nz			;95d0   ; sale de tope_por_abajo si no es igual (la fila del plano)
	ld a,(08e24h)		;95d1   ; la Y del pirata
	cp 0a2h		;95d4   ; la Y del pirata: 0xA2?
	ret c			;95d6   ; sale de tope_por_abajo si es menor (la Y del pirata)
	pop hl			;95d7   ; saca HL, que se guardo antes de llegar aqui
	ret			;95d8   ; fin de tope_por_abajo
cae_el_pirata:		; Ocho dibujos, y se pierde una vida
	dec a			;95d9
	ld (08e38h),a		;95da   ; guarda los pasos de la caida
	jp z,pierde_una_vida		;95dd   ; si: una calavera menos en la bandera, fuerza llena, y a la zona de al lado si cayo por una trampa
	ld hl,(08e3ah)		;95e0   ; por donde va la caida
	ld a,(hl)			;95e3   ; lee por donde va la caida
	inc hl			;95e4   ; HL al byte siguiente de por donde va la caida
	ld (08e3ah),hl		;95e5   ; guarda por donde va la caida
	ld (08e4bh),a		;95e8   ; guarda un apunte de paso
	ld hl,0967bh		;95eb   ; donde esta cada uno, y sus mascaras
	ld bc,(08e23h)		;95ee   ; la X del pirata
	ld a,(08e39h)		;95f2   ; si cae por una trampa
	jp pinta_una_figura_grande		;95f5   ; A, hacia donde mira
pierde_una_vida:		; Una calavera menos en la bandera, fuerza llena, y a la zona de al lado si cayo por una trampa
	call borra_a_los_enemigos		;95f8   ; los nueve
	call borra_las_balas		;95fb   ; las doce
	xor a			;95fe   ; A a cero, y sin acarreo
	ld (0a443h),a		;95ff
	ld a,0c0h		;9602   ; 0xC0, para la fuerza
	ld (08e25h),a		;9604   ; guarda la fuerza
	ld a,(08e26h)		;9607   ; las vidas
	dec a			;960a   ; las vidas - 1
	ld (08e26h),a		;960b   ; guarda las vidas
	jr z,fin_de_la_partida		;960e   ; si: sin vidas
	ld b,002h		;9610   ; 2 vueltas
pierde_una_vida_1:
	push bc			;9612   ; guarda BC mientras llama a espera
	call espera		;9613   ; copia la memoria sobre si misma
	pop bc			;9616   ; BC otra vez, como en 0x9612
	djnz pierde_una_vida_1		;9617   ; repite desde 0x9612, 2 vueltas
	ld de,0bafeh		;9619
	cp 002h		;961c   ; 2?
	jr z,otra_vida		;961e   ; si: pinta las que quedan y lo pone otra vez
	ld de,0bb7eh		;9620
	cp 001h		;9623   ; 1?
	jr z,otra_vida		;9625   ; si: pinta las que quedan y lo pone otra vez
	ld de,0ba7eh		;9627   ; una por cada numero de calaveras
otra_vida:		; Pinta las que quedan y lo pone otra vez
	call pinta_esa_bandera		;962a   ; la que diga DE
	xor a			;962d   ; A a cero, para lo que le dura la borrachera
	ld (08e28h),a		;962e   ; guarda lo que le dura la borrachera
	ld a,(08e39h)		;9631   ; si cae por una trampa
	and a			;9634   ; es cero? (si cae por una trampa)
	ret nz			;9635   ; sale de otra_vida si no es cero: si cae por una trampa
	ld a,(08e41h)		;9636   ; la zona del barco
	and a			;9639   ; es cero? (la zona del barco)
	jr nz,otra_vida_1		;963a   ; no: adelante, a 0x963D: la zona del barco
	inc a			;963c
otra_vida_1:
	inc a			;963d
	ld (08e41h),a		;963e   ; guarda la zona del barco
	ld e,a			;9641
	ld d,000h		;9642   ; D a cero: solo cuenta E
	ld hl,08e63h		;9644   ; los anchos de las zonas
	add hl,de			;9647   ; los anchos de las zonas + DE
	ld de,08e44h		;9648   ; el ancho del plano
	ldi		;964b   ; copia un byte de los anchos de las zonas al ancho del plano
	add a,a			;964d   ; dos bytes por direccion
	ld e,a			;964e
	ld d,000h		;964f   ; D a cero: solo cuenta E
	ld hl,08e5bh		;9651   ; los planos de las zonas
	add hl,de			;9654   ; los planos de las zonas + DE
	ld a,(hl)			;9655   ; lee los planos de las zonas
	inc hl			;9656   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;9657   ; H, de los planos de las zonas
	ld l,a			;9658   ; los planos de las zonas, a L
	ld bc,(08e31h)		;9659   ; la columna del plano
	call loseta_del_plano		;965d   ; HL, la casilla B, C del plano HL
	ld (08e45h),hl		;9660   ; guarda donde empieza la ventana en el plano
	ret			;9663   ; fin de otra_vida
fin_de_la_partida:		; Sin vidas: al menu
	jp partida_nueva		;9664   ; menu, y todo a su sitio

; ----------------------------------------------------------------------
; DATOS pila_del_basic: La que habia al entrar
;   0x9667..0x9669  (2 bytes)
DATA_pila_del_basic:
	defb 000h,000h	; 9667

; ----------------------------------------------------------------------
; DATOS pasos_al_caer_por_la_trampa: Que dibujo va en cada uno
;   0x9669..0x9673  (10 bytes)
DATA_pasos_al_caer_por_la_trampa:
	defb 000h,000h,000h,001h,001h,001h,002h,002h,003h,003h	; 9669  ..........

; ----------------------------------------------------------------------
; DATOS pasos_al_morir: Que dibujo va en cada uno
;   0x9673..0x967b  (8 bytes)
DATA_pasos_al_morir:
	defb 000h,000h,001h,001h,002h,002h,003h,003h	; 9673  ........

; ----------------------------------------------------------------------
; DATOS dibujos_al_caer: Donde esta cada uno, y sus mascaras
;   0x967b..0x968f  (20 bytes)
DATA_dibujos_al_caer:
	defb 07fh,096h,087h,096h,098h,046h,0f0h,055h,080h,056h,010h,057h,0a0h,057h,030h,058h	; 967b  .....F.U.V.W.W0X
	defb 0c0h,058h,050h,059h	; 968b

; ======================================================================
; CODIGO 0x968f..0x9b58  (1225 bytes)
; ======================================================================


pinta_una_figura_grande:		; A, hacia donde mira; HL y DE, sus dibujos y su mascara
	push af			;968f   ; guarda A y banderas: hace falta para otra cosa
	add a,a			;9690   ; hacia donde mira el pirata + hacia donde mira el pirata
	ld e,a			;9691   ; hacia donde mira el pirata + hacia donde mira el, a E
	ld d,000h		;9692   ; D a cero: solo cuenta E
	add hl,de			;9694   ; cuatro de cada lado, y sus mascaras + DE
	ld a,(hl)			;9695   ; lee el byte que toca
	inc hl			;9696   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;9697   ; H, de cuatro de cada lado, y sus mascaras
	ld l,a			;9698   ; cuatro de cada lado, y sus mascaras, a L
	ld a,(08e4bh)		;9699   ; un apunte de paso
	add a,a			;969c   ; x 2: un apunte de paso
	ld e,a			;969d   ; un apunte de paso + un apunte de paso, a E
	ld d,000h		;969e   ; D a cero: solo cuenta E
	add hl,de			;96a0   ; HL + DE
	ld a,(hl)			;96a1   ; lee el byte que toca
	inc hl			;96a2   ; HL al byte siguiente, que es el que toca
	ld h,(hl)			;96a3
	ld l,a			;96a4
	ld (08e2bh),hl		;96a5   ; guarda la mascara que se esta pintando
	ex de,hl			;96a8   ; HL pasa a DE: la mascara que se esta pintando
	ld a,018h		;96a9   ; 0x18, para las lineas de la figura
	ld (08e33h),a		;96ab   ; guarda las lineas de la figura
	pop af			;96ae   ; A y banderas otra vez: Y por arriba
	cp 002h		;96af   ; 2?
	jp z,pintala_del_reves		;96b1   ; si: de abajo arriba
	ld hl,00318h		;96b4
	call recorta_por_los_lados		;96b7   ; Y por arriba
pinta_las_lineas_que_se_ven:		; Con mascara, corridas los puntos que hagan falta
	ld (08e2bh),de		;96ba   ; guarda la mascara que se esta pintando
	ld a,l			;96be
	ld (08e33h),a		;96bf   ; guarda las lineas de la figura
	ld a,b			;96c2
	ld (08e2eh),a		;96c3   ; guarda la fila de la figura
	ld a,c			;96c6
	ld (08e2dh),a		;96c7   ; guarda el sitio de la figura
	call linea_del_bufer		;96ca   ; HL, los puntos de la casilla B, C
	ld a,(08e2dh)		;96cd   ; el sitio de la figura
	and 007h		;96d0   ; el sitio de la figura: solo los bits de 7
	sub 008h		;96d2   ; el sitio de la figura - 8
	neg		;96d4   ; el sitio de la figura, con el signo cambiado
	dec a			;96d6   ; el sitio de la figura - 1
	add a,a			;96d7   ; el sitio de la figura + el sitio de la figura
	add a,a			;96d8   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	add a,a			;96d9   ; el sitio de la figura + el + el sitio + el sitio de la figura + el + el sitio
	ld (corre_los_puntos_1+1),a		;96da   ; lo escribe dentro de la instruccion de 0x96F6
	ld (corre_el_dibujo+1),a		;96dd   ; guarda cuanto se corre el dibujo
	ld a,(08e33h)		;96e0   ; las lineas de la figura
	ld b,a			;96e3   ; las lineas de la figura, a B
pinta_las_lineas_que_se_ven_1:
	push bc			;96e4   ; guarda BC: se saca mas adelante, en otra parte
	push hl			;96e5   ; guarda HL: hace falta para otra cosa (la mascara que se esta pintando)
	ld hl,(08e2bh)		;96e6   ; la mascara que se esta pintando
	ld e,(hl)			;96e9   ; E, byte bajo de la mascara que se esta pintando
	inc hl			;96ea   ; HL al byte siguiente de la mascara que se esta pintando
	ld d,(hl)			;96eb   ; D, byte alto de la mascara que se esta pintando
	inc hl			;96ec   ; HL al byte siguiente de la mascara que se esta pintando
	ld c,(hl)			;96ed   ; C, de la mascara que se esta pintando
	inc hl			;96ee   ; HL al byte siguiente de la mascara que se esta pintando
	ld (08e2bh),hl		;96ef   ; guarda la mascara que se esta pintando
corre_los_puntos:		; Tres bytes y la mascara; el jr se cambia para entrar mas adelante
	pop hl			;96f2   ; HL otra vez, como en 0x96E5
	ld b,0ffh		;96f3
	scf			;96f5   ; acarreo: corre_los_puntos dice que no
corre_los_puntos_1:
	jr corre_los_puntos_1		;96f6   ; adelante, a 0x96F6
corre_la_mascara:		; Un punto por cada cuatro instrucciones; se entra segun los que falten
	rr e		;96f8   ; E: a la derecha, con el acarreo
	rr d		;96fa   ; D: a la derecha, con el acarreo
	rr c		;96fc   ; C: a la derecha, con el acarreo
	rr b		;96fe   ; B: a la derecha, con el acarreo
	rr e		;9700   ; E: a la derecha, con el acarreo
	rr d		;9702   ; D: a la derecha, con el acarreo
	rr c		;9704   ; C: a la derecha, con el acarreo
	rr b		;9706   ; B: a la derecha, con el acarreo
	rr e		;9708   ; E: a la derecha, con el acarreo
	rr d		;970a   ; D: a la derecha, con el acarreo
	rr c		;970c   ; C: a la derecha, con el acarreo
	rr b		;970e   ; B: a la derecha, con el acarreo
	rr e		;9710   ; E: a la derecha, con el acarreo
	rr d		;9712   ; D: a la derecha, con el acarreo
	rr c		;9714   ; C: a la derecha, con el acarreo
	rr b		;9716   ; B: a la derecha, con el acarreo
	rr e		;9718   ; E: a la derecha, con el acarreo
	rr d		;971a   ; D: a la derecha, con el acarreo
	rr c		;971c   ; C: a la derecha, con el acarreo
	rr b		;971e   ; B: a la derecha, con el acarreo
	rr e		;9720   ; E: a la derecha, con el acarreo
	rr d		;9722   ; D: a la derecha, con el acarreo
	rr c		;9724   ; C: a la derecha, con el acarreo
	rr b		;9726   ; B: a la derecha, con el acarreo
	rr e		;9728   ; E: a la derecha, con el acarreo
	rr d		;972a   ; D: a la derecha, con el acarreo
	rr c		;972c   ; C: a la derecha, con el acarreo
	rr b		;972e   ; B: a la derecha, con el acarreo
	ld a,e			;9730
	and (hl)			;9731
	ld (hl),a			;9732   ; lo guarda donde apunta HL
	inc hl			;9733   ; HL al byte siguiente, que es el que toca
	ld a,d			;9734
	and (hl)			;9735
	ld (hl),a			;9736   ; lo guarda donde apunta HL
	inc hl			;9737   ; HL al byte siguiente, que es el que toca
	ld a,c			;9738
	and (hl)			;9739
	ld (hl),a			;973a   ; lo guarda donde apunta HL
	inc hl			;973b   ; HL al byte siguiente, que es el que toca
	ld a,b			;973c
	and (hl)			;973d
	ld (hl),a			;973e   ; lo guarda donde apunta HL
	dec hl			;973f   ; HL, al byte de antes
	dec hl			;9740   ; HL, al byte de antes
	dec hl			;9741   ; HL, al byte de antes
	push hl			;9742   ; guarda HL: hace falta para otra cosa (la mascara que se esta pintando)
	ld hl,(08e2bh)		;9743   ; la mascara que se esta pintando
	ld e,(hl)			;9746   ; E, byte bajo de la mascara que se esta pintando
	inc hl			;9747   ; HL al byte siguiente de la mascara que se esta pintando
	ld d,(hl)			;9748   ; D, byte alto de la mascara que se esta pintando
	inc hl			;9749   ; HL al byte siguiente de la mascara que se esta pintando
	ld c,(hl)			;974a   ; C, de la mascara que se esta pintando
	inc hl			;974b   ; HL al byte siguiente de la mascara que se esta pintando
	ld (08e2bh),hl		;974c   ; guarda la mascara que se esta pintando
	pop hl			;974f   ; HL otra vez, como en 0x9742
	and a			;9750   ; mira si A es cero
	ld b,000h		;9751
corre_el_dibujo:		; Lo mismo, con el dibujo
	jr corre_el_dibujo		;9753   ; lo mismo, con el dibujo
corre_el_dibujo_dentro:		; Un punto por cada cuatro instrucciones
	rr e		;9755   ; E: a la derecha, con el acarreo
	rr d		;9757   ; D: a la derecha, con el acarreo
	rr c		;9759   ; C: a la derecha, con el acarreo
	rr b		;975b   ; B: a la derecha, con el acarreo
	rr e		;975d   ; E: a la derecha, con el acarreo
	rr d		;975f   ; D: a la derecha, con el acarreo
	rr c		;9761   ; C: a la derecha, con el acarreo
	rr b		;9763   ; B: a la derecha, con el acarreo
	rr e		;9765   ; E: a la derecha, con el acarreo
	rr d		;9767   ; D: a la derecha, con el acarreo
	rr c		;9769   ; C: a la derecha, con el acarreo
	rr b		;976b   ; B: a la derecha, con el acarreo
	rr e		;976d   ; E: a la derecha, con el acarreo
	rr d		;976f   ; D: a la derecha, con el acarreo
	rr c		;9771   ; C: a la derecha, con el acarreo
	rr b		;9773   ; B: a la derecha, con el acarreo
	rr e		;9775   ; E: a la derecha, con el acarreo
	rr d		;9777   ; D: a la derecha, con el acarreo
	rr c		;9779   ; C: a la derecha, con el acarreo
	rr b		;977b   ; B: a la derecha, con el acarreo
	rr e		;977d   ; E: a la derecha, con el acarreo
	rr d		;977f   ; D: a la derecha, con el acarreo
	rr c		;9781   ; C: a la derecha, con el acarreo
	rr b		;9783   ; B: a la derecha, con el acarreo
	rr e		;9785   ; E: a la derecha, con el acarreo
	rr d		;9787   ; D: a la derecha, con el acarreo
	rr c		;9789   ; C: a la derecha, con el acarreo
	rr b		;978b   ; B: a la derecha, con el acarreo
	ld a,e			;978d
	or (hl)			;978e
	ld (hl),a			;978f   ; lo guarda donde apunta HL
	inc hl			;9790   ; HL al byte siguiente, que es el que toca
	ld a,d			;9791
	or (hl)			;9792
	ld (hl),a			;9793   ; lo guarda donde apunta HL
	inc hl			;9794   ; HL al byte siguiente, que es el que toca
	ld a,c			;9795
	or (hl)			;9796
	ld (hl),a			;9797   ; lo guarda donde apunta HL
	inc hl			;9798   ; HL al byte siguiente, que es el que toca
	ld a,b			;9799
	or (hl)			;979a
	ld (hl),a			;979b   ; lo guarda donde apunta HL
	ld bc,00019h		;979c   ; 25: para sumarlo
	add hl,bc			;979f   ; HL + 25: para sumarlo
	pop bc			;97a0   ; saca BC, que se guardo antes de llegar aqui
	dec b			;97a1
	jp nz,pinta_las_lineas_que_se_ven_1		;97a2   ; no: atras, a 0x96E4: la mascara que se esta pintando
	ld de,00019h		;97a5
	ld (0979dh),de		;97a8   ; guarda un operando que se cambia sobre la marcha
	ret			;97ac   ; fin de corre_el_dibujo_dentro
pintala_del_reves:		; De abajo arriba
	ld a,(08e33h)		;97ad   ; las lineas de la figura
	dec a			;97b0   ; las lineas de la figura - 1
	add a,b			;97b1   ; las lineas de la figura + la X del pirata, byte alto
	ld b,a			;97b2   ; las lineas de la figura + la X del pirata, a B
	ld de,0ffe1h		;97b3
	ld (0979dh),de		;97b6   ; guarda un operando que se cambia sobre la marcha
	ld de,(08e2bh)		;97ba   ; la mascara que se esta pintando
	ld hl,00318h		;97be
	call recorta_del_reves		;97c1   ; lo mismo, para las figuras al reves
	jp pinta_las_lineas_que_se_ven		;97c4   ; con mascara, corridas los puntos que hagan falta
al_empezar:		; Donde sale, treinta balas, tres vidas
	ld a,046h		;97c7   ; 0x46, para la X del pirata
	ld (08e23h),a		;97c9   ; guarda la X del pirata
	ld a,09ah		;97cc   ; 0x9A, para la Y del pirata
	ld (08e24h),a		;97ce   ; guarda la Y del pirata
	ld a,0bfh		;97d1   ; 0xBF, para la fuerza
	ld (08e25h),a		;97d3   ; guarda la fuerza
	ld a,003h		;97d6   ; 3, para las vidas
	ld (08e26h),a		;97d8   ; guarda las vidas
	ld a,001h		;97db   ; 1, para el arma
	ld (08e27h),a		;97dd   ; guarda el arma
	ld (08e22h),a		;97e0   ; guarda el paso del pirata
	ld a,030h		;97e3   ; 0x30, para las balas de la pistola
	ld (08e29h),a		;97e5   ; guarda las balas de la pistola
	ld a,000h		;97e8   ; 0, para hacia donde mira el pirata
	ld (08e20h),a		;97ea   ; guarda hacia donde mira el pirata
	ld a,0ffh		;97ed   ; 0xFF, para si acaba de girar
	ld (08e21h),a		;97ef   ; guarda si acaba de girar
	cpl			;97f2
	ld (08e28h),a		;97f3   ; guarda lo que le dura la borrachera
	ld (08e57h),a		;97f6   ; guarda si se ha roto la pasarela
	ld (08e58h),a		;97f9   ; guarda la antorcha, 255 en la mano, y luego los pasos del canionazo
	ld (08e38h),a		;97fc   ; guarda los pasos de la caida
	ld (08e3eh),a		;97ff   ; guarda las pistolas cogidas
	ld (08e3dh),a		;9802   ; guarda los cofres abiertos
	ld a,032h		;9805   ; 0x32, para los enemigos que faltan por salir
	ld (08e37h),a		;9807   ; guarda los enemigos que faltan por salir
	xor a			;980a   ; A a cero, para la zona del barco
	ld (08e41h),a		;980b   ; guarda la zona del barco
	ld hl,0c18eh		;980e   ; 36 por 18 losetas
	ld (08e45h),hl		;9811   ; guarda donde empieza la ventana en el plano
	ld a,001h		;9814   ; 1, para la columna del plano
	ld (08e31h),a		;9816   ; guarda la columna del plano
	ld a,001h		;9819   ; 1, para la fila del plano
	ld (08e32h),a		;981b   ; guarda la fila del plano
	ld a,024h		;981e   ; 0x24, para el ancho del plano
	ld (08e44h),a		;9820   ; guarda el ancho del plano
	xor a			;9823   ; A a cero, para el cuarto de loseta, de lado
	ld (08e42h),a		;9824   ; guarda el cuarto de loseta, de lado
	ld (08e43h),a		;9827   ; guarda el cuarto de loseta, a lo alto
	ld (08e2fh),a		;982a   ; guarda lo que falta por correr a lo alto
	ld (08e30h),a		;982d   ; guarda lo que falta por correr de lado
	ld hl,003e8h		;9830
	ld (08e47h),hl		;9833   ; guarda donde empieza el bufer de puntos
	ld hl,01c68h		;9836
	ld (08e49h),hl		;9839   ; guarda donde empieza el bufer de colores
	ret			;983c   ; fin de al_empezar
monta_la_ventana:		; Siete por siete losetas del plano, al bufer
	exx			;983d   ; cambia al otro juego de registros: donde empieza la ventana en el plano
	ld de,01c68h		;983e
	exx			;9841   ; vuelve a los de antes: donde empieza la ventana en el plano
	ld de,003e8h		;9842
	ld hl,(08e45h)		;9845   ; donde empieza la ventana en el plano
	ld c,007h		;9848
monta_la_ventana_1:
	ld b,007h		;984a   ; 7 vueltas
monta_la_ventana_2:
	push bc			;984c   ; guarda BC mientras llama a donde_esta_la_loseta y una_loseta_entera
	ld a,(hl)			;984d   ; lee donde empieza la ventana en el plano
	ld (08e36h),a		;984e   ; guarda los colores que da el plano
	inc hl			;9851   ; HL al byte siguiente de donde empieza la ventana en el plano
	ld a,(hl)			;9852   ; lee donde empieza la ventana en el plano
	ex af,af'			;9853   ; guarda A en el otro juego: HL = 0x2328 mas 144 por A
	push hl			;9854   ; guarda HL mientras llama a donde_esta_la_loseta y una_loseta_entera
	call donde_esta_la_loseta		;9855   ; HL = 0x2328 mas 144 por A
	ex af,af'			;9858   ; recupera el A guardado: treinta y dos lineas, y luego sus colores
	call una_loseta_entera		;9859   ; treinta y dos lineas, y luego sus colores
	pop hl			;985c   ; HL otra vez, como en 0x9854
	inc hl			;985d   ; HL al byte siguiente, para la proxima
	pop bc			;985e   ; BC otra vez, como en 0x984C
	djnz monta_la_ventana_2		;985f   ; repite desde 0x984C, 7 vueltas: los colores que da el plano
	exx			;9861   ; cambia al otro juego de registros
	ld hl,00054h		;9862   ; 0x0054: a lo que se suma
	add hl,de			;9865   ; 0x0054: a lo que se suma + DE
	ex de,hl			;9866   ; HL pasa a DE, y al reves
	exx			;9867   ; vuelve a los de antes
	push hl			;9868   ; guarda HL: hace falta para otra cosa (el ancho del plano)
	ld hl,00364h		;9869   ; 0x0364: a lo que se suma
	add hl,de			;986c   ; 0x0364: a lo que se suma + 0x0054: a lo que se suma
	ex de,hl			;986d   ; HL pasa a DE, y al reves
	pop hl			;986e   ; HL otra vez: el ancho del plano
	ld a,(08e44h)		;986f   ; el ancho del plano
	sub 007h		;9872   ; el ancho del plano - 7
	add a,a			;9874   ; el ancho del plano + el ancho del plano
	add a,l			;9875   ; el ancho del plano + el ancho del plano + L
	ld l,a			;9876
	ld a,h			;9877
	adc a,000h		;9878   ; A + 0, con el acarreo
	ld h,a			;987a
	dec c			;987b
	jr nz,monta_la_ventana_1		;987c   ; no: atras, a 0x984A: 7 vueltas
	ret			;987e   ; fin de monta_la_ventana
una_loseta_entera:		; Treinta y dos lineas, y luego sus colores
	bit 7,a		;987f   ; bit 7 de A?
	jr nz,una_loseta_del_reves		;9881   ; si: treinta y dos lineas hacia arriba
	ld a,020h		;9883
una_loseta_entera_1:
	ldi		;9885   ; copia un byte
	ldi		;9887   ; copia un byte
	ldi		;9889   ; copia un byte
	ldi		;988b   ; copia un byte
	ld bc,00018h		;988d   ; 24: para sumarlo
	ex de,hl			;9890   ; HL pasa a DE, y al reves
	add hl,bc			;9891   ; HL + 24: para sumarlo
	ex de,hl			;9892   ; HL pasa a DE, y al reves
	dec a			;9893
	jr nz,una_loseta_entera_1		;9894   ; no: atras, a 0x9885
	jp colores_de_la_loseta		;9896   ; cuatro por cuatro, al bufer
una_loseta_del_reves:		; Treinta y dos lineas hacia arriba
	ld bc,00364h		;9899   ; 868: para sumarlo
	ex de,hl			;989c   ; HL pasa a DE, y al reves
	add hl,bc			;989d   ; HL + 868: para sumarlo
	ex de,hl			;989e   ; HL pasa a DE, y al reves
	ld a,020h		;989f
una_loseta_del_reves_1:
	ldi		;98a1   ; copia un byte a 868: para sumarlo
	ldi		;98a3   ; copia un byte a 868: para sumarlo
	ldi		;98a5   ; copia un byte a 868: para sumarlo
	ldi		;98a7   ; copia un byte a 868: para sumarlo
	ld bc,0ffe0h		;98a9   ; 32 menos, al sumarlo
	ex de,hl			;98ac   ; HL pasa a DE, y al reves
	add hl,bc			;98ad   ; 868: para sumarlo + 32 menos, al sumarlo
	ex de,hl			;98ae   ; HL pasa a DE, y al reves
	dec a			;98af
	jr nz,una_loseta_del_reves_1		;98b0   ; no: atras, a 0x98A1
	jp colores_del_reves		;98b2   ; de abajo arriba
donde_esta_la_loseta:		; HL = 0x2328 mas 144 por A
	ld a,(hl)			;98b5   ; lee el byte que toca
	res 7,a		;98b6   ; quita el bit 7 de A
	ld l,a			;98b8
	ld h,000h		;98b9   ; H a cero, para multiplicar solo L
	ld b,004h		;98bb   ; 4 vueltas
donde_esta_la_loseta_1:
	add hl,hl			;98bd   ; HL x 2, y ya esta
	djnz donde_esta_la_loseta_1		;98be   ; repite desde 0x98BD, 4 vueltas
	push hl			;98c0   ; guarda HL, que saldra en BC
	add hl,hl			;98c1   ; HL x 2, y quedan 2
	add hl,hl			;98c2   ; HL x 2, y quedan 1
	add hl,hl			;98c3   ; HL x 2, y ya esta
	pop bc			;98c4   ; BC, con lo que habia en HL
	add hl,bc			;98c5   ; HL + BC
	ld bc,02328h		;98c6   ; 9000: para sumarlo
	add hl,bc			;98c9   ; HL + 9000: para sumarlo
	ret			;98ca   ; fin de donde_esta_la_loseta
corre_la_pantalla:		; Lo que haya pedido el pirata, de ocho en ocho puntos
	ld a,(08e2fh)		;98cb   ; lo que falta por correr a lo alto
	and a			;98ce   ; es cero? (lo que falta por correr a lo alto)
	jp z,corre_de_lado		;98cf   ; si: si hace falta
	jp m,corre_hacia_arriba		;98d2   ; salta: una casilla, y cada cuatro, una loseta menos
	dec a			;98d5
	ld (08e2fh),a		;98d6   ; guarda lo que falta por correr a lo alto
	ld a,(08e32h)		;98d9   ; la fila del plano
	sub 00dh		;98dc   ; la fila del plano - 0x0D
	ld c,a			;98de   ; la fila del plano, a C
	ld a,(08e43h)		;98df   ; el cuarto de loseta, a lo alto
	or c			;98e2   ; el cuarto de loseta, a lo alto, junto con la fila del plano
	jr nz,corre_hacia_abajo		;98e3   ; no: una casilla, y cada cuatro, una loseta mas
	ld (08e2fh),a		;98e5   ; guarda lo que falta por correr a lo alto
	jp corre_de_lado		;98e8   ; si hace falta
corre_hacia_abajo:		; Una casilla, y cada cuatro, una loseta mas
	ld b,0f8h		;98eb
	call mueve_lo_demas_a_lo_alto		;98ed   ; balas y enemigos, al correr la pantalla
	ld hl,(08e47h)		;98f0   ; donde empieza el bufer de puntos
	ld de,000e0h		;98f3   ; 224: para sumarlo
	add hl,de			;98f6   ; donde empieza el bufer de puntos + 224: para sumarlo
	ld (08e47h),hl		;98f7   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;98fa   ; donde empieza el bufer de colores
	ld de,0001ch		;98fd   ; 28: para sumarlo
	add hl,de			;9900   ; donde empieza el bufer de colores + 28: para sumarlo
	ld (08e49h),hl		;9901   ; guarda donde empieza el bufer de colores
	ld a,(08e43h)		;9904   ; el cuarto de loseta, a lo alto
	inc a			;9907   ; el cuarto de loseta, a lo alto + 1
	and 003h		;9908   ; el cuarto de loseta, a lo alto: solo los bits de 3
	ld (08e43h),a		;990a   ; guarda el cuarto de loseta, a lo alto
	jp nz,corre_de_lado		;990d   ; no: si hace falta
	ld hl,(08e47h)		;9910   ; donde empieza el bufer de puntos
	ld de,0fc80h		;9913   ; 896 menos, al sumarlo
	add hl,de			;9916   ; donde empieza el bufer de puntos + 896 menos, al sumarlo
	ld (08e47h),hl		;9917   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;991a   ; donde empieza el bufer de colores
	ld de,0ff90h		;991d   ; 112 menos, al sumarlo
	add hl,de			;9920   ; donde empieza el bufer de colores + 112 menos, al sumarlo
	ld (08e49h),hl		;9921   ; guarda donde empieza el bufer de colores
	ld hl,(08e45h)		;9924   ; donde empieza la ventana en el plano
	ld a,(08e44h)		;9927   ; el ancho del plano
	add a,a			;992a   ; x 2: el ancho del plano
	ld e,a			;992b   ; el ancho del plano + el ancho del plano, a E
	ld d,000h		;992c   ; D a cero: solo cuenta E
	add hl,de			;992e   ; donde empieza la ventana en el plano + DE
	ld (08e45h),hl		;992f   ; guarda donde empieza la ventana en el plano
	ld a,(08e32h)		;9932   ; la fila del plano
	inc a			;9935   ; la fila del plano + 1
	ld (08e32h),a		;9936   ; guarda la fila del plano
	jr corre_de_lado		;9939   ; si hace falta
corre_hacia_arriba:		; Una casilla, y cada cuatro, una loseta menos
	inc a			;993b
	ld (08e2fh),a		;993c   ; guarda lo que falta por correr a lo alto
	ld a,(08e32h)		;993f   ; la fila del plano
	dec a			;9942   ; la fila del plano - 1
	ld c,a			;9943   ; la fila del plano, a C
	ld a,(08e43h)		;9944   ; el cuarto de loseta, a lo alto
	or c			;9947   ; el cuarto de loseta, a lo alto, junto con la fila del plano
	jr nz,corre_hacia_arriba_1		;9948   ; no: adelante, a 0x9950: balas y enemigos, al correr la pantalla
	ld (08e2fh),a		;994a   ; guarda lo que falta por correr a lo alto
	jp corre_de_lado		;994d   ; si hace falta
corre_hacia_arriba_1:
	ld b,008h		;9950
	call mueve_lo_demas_a_lo_alto		;9952   ; balas y enemigos, al correr la pantalla
	ld hl,(08e47h)		;9955   ; donde empieza el bufer de puntos
	ld de,0ff20h		;9958   ; 224 menos, al sumarlo
	add hl,de			;995b   ; donde empieza el bufer de puntos + 224 menos, al sumarlo
	ld (08e47h),hl		;995c   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;995f   ; donde empieza el bufer de colores
	ld de,0ffe4h		;9962   ; 28 menos, al sumarlo
	add hl,de			;9965   ; donde empieza el bufer de colores + 28 menos, al sumarlo
	ld (08e49h),hl		;9966   ; guarda donde empieza el bufer de colores
	ld a,(08e43h)		;9969   ; el cuarto de loseta, a lo alto
	dec a			;996c   ; el cuarto de loseta, a lo alto - 1
	and 003h		;996d   ; el cuarto de loseta, a lo alto: solo los bits de 3
	ld (08e43h),a		;996f   ; guarda el cuarto de loseta, a lo alto
	cp 003h		;9972   ; el cuarto de loseta, a lo alto: 3?
	jr nz,corre_de_lado		;9974   ; no: si hace falta
	ld hl,(08e47h)		;9976   ; donde empieza el bufer de puntos
	ld de,00380h		;9979   ; 896: para sumarlo
	add hl,de			;997c   ; donde empieza el bufer de puntos + 896: para sumarlo
	ld (08e47h),hl		;997d   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;9980   ; donde empieza el bufer de colores
	ld de,00070h		;9983   ; 112: para sumarlo
	add hl,de			;9986   ; donde empieza el bufer de colores + 112: para sumarlo
	ld (08e49h),hl		;9987   ; guarda donde empieza el bufer de colores
	ld hl,(08e45h)		;998a   ; donde empieza la ventana en el plano
	ld a,(08e44h)		;998d   ; el ancho del plano
	add a,a			;9990   ; x 2: el ancho del plano
	ld e,a			;9991   ; el ancho del plano + el ancho del plano, a E
	ld d,000h		;9992
	and a			;9994   ; quita el acarreo antes de restar
	sbc hl,de		;9995   ; donde empieza la ventana en el plano - DE
	ld (08e45h),hl		;9997   ; guarda donde empieza la ventana en el plano
	ld a,(08e32h)		;999a   ; la fila del plano
	dec a			;999d   ; la fila del plano - 1
	ld (08e32h),a		;999e   ; guarda la fila del plano
corre_de_lado:		; Si hace falta
	ld a,(08e30h)		;99a1   ; lo que falta por correr de lado
	and a			;99a4   ; es cero? (lo que falta por correr de lado)
	ret z			;99a5   ; sale de corre_de_lado si es cero: lo que falta por correr de lado
	jp m,corre_a_la_izquierda		;99a6   ; salta: una casilla, y cada cuatro, una loseta menos
	dec a			;99a9
	ld (08e30h),a		;99aa   ; guarda lo que falta por correr de lado
	ld a,(08e44h)		;99ad   ; el ancho del plano
	sub 005h		;99b0   ; el ancho del plano - 5
	ld c,a			;99b2   ; el ancho del plano, a C
	ld a,(08e31h)		;99b3   ; la columna del plano
	sub c			;99b6   ; la columna del plano - el ancho del plano
	ld c,a			;99b7   ; la columna del plano - el ancho del plano, a C
	ld a,(08e42h)		;99b8   ; el cuarto de loseta, de lado
	or c			;99bb   ; el cuarto de loseta, de lado, junto con la columna del plano - el ancho del
	jr nz,corre_a_la_derecha		;99bc   ; no: una casilla, y cada cuatro, una loseta mas
	ld (08e30h),a		;99be   ; guarda lo que falta por correr de lado
	ret			;99c1   ; fin de corre_de_lado
corre_a_la_derecha:		; Una casilla, y cada cuatro, una loseta mas
	ld b,0f8h		;99c2
	call mueve_lo_demas_de_lado		;99c4   ; balas y enemigos, al correr la pantalla
	ld hl,(08e47h)		;99c7   ; donde empieza el bufer de puntos
	inc hl			;99ca   ; HL al byte siguiente de donde empieza el bufer de puntos
	ld (08e47h),hl		;99cb   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;99ce   ; donde empieza el bufer de colores
	inc hl			;99d1   ; HL al byte siguiente de donde empieza el bufer de colores
	ld (08e49h),hl		;99d2   ; guarda donde empieza el bufer de colores
	ld a,(08e42h)		;99d5   ; el cuarto de loseta, de lado
	inc a			;99d8   ; el cuarto de loseta, de lado + 1
	and 003h		;99d9   ; el cuarto de loseta, de lado: solo los bits de 3
	ld (08e42h),a		;99db   ; guarda el cuarto de loseta, de lado
	ret nz			;99de   ; sale de corre_a_la_derecha si no es cero: el cuarto de loseta, de lado
	ld hl,(08e47h)		;99df   ; donde empieza el bufer de puntos
	ld de,0fffch		;99e2   ; 4 menos, al sumarlo
	add hl,de			;99e5   ; donde empieza el bufer de puntos + 4 menos, al sumarlo
	ld (08e47h),hl		;99e6   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;99e9   ; donde empieza el bufer de colores
	ld de,0fffch		;99ec   ; 4 menos, al sumarlo
	add hl,de			;99ef   ; donde empieza el bufer de colores + 4 menos, al sumarlo
	ld (08e49h),hl		;99f0   ; guarda donde empieza el bufer de colores
	add hl,de			;99f3   ; donde empieza el bufer de colores + 4 menos, al sumarlo
	ld hl,(08e45h)		;99f4   ; donde empieza la ventana en el plano
	inc hl			;99f7   ; HL al byte siguiente de donde empieza la ventana en el plano
	inc hl			;99f8   ; HL al byte siguiente de donde empieza la ventana en el plano
	ld (08e45h),hl		;99f9   ; guarda donde empieza la ventana en el plano
	ld a,(08e31h)		;99fc   ; la columna del plano
	inc a			;99ff   ; la columna del plano + 1
	ld (08e31h),a		;9a00   ; guarda la columna del plano
	ret			;9a03   ; fin de corre_a_la_derecha
corre_a_la_izquierda:		; Una casilla, y cada cuatro, una loseta menos
	inc a			;9a04
	ld (08e30h),a		;9a05   ; guarda lo que falta por correr de lado
	ld a,(08e31h)		;9a08   ; la columna del plano
	dec a			;9a0b   ; la columna del plano - 1
	ld c,a			;9a0c   ; la columna del plano, a C
	ld a,(08e42h)		;9a0d   ; el cuarto de loseta, de lado
	or c			;9a10   ; el cuarto de loseta, de lado, junto con la columna del plano
	jr nz,corre_a_la_izquierda_1		;9a11   ; no: adelante, a 0x9A17: donde empieza el bufer de puntos
	ld (08e30h),a		;9a13   ; guarda lo que falta por correr de lado
	ret			;9a16   ; fin de corre_a_la_izquierda
corre_a_la_izquierda_1:
	ld hl,(08e47h)		;9a17   ; donde empieza el bufer de puntos
	dec hl			;9a1a   ; HL, al byte de antes de donde empieza el bufer de puntos
	ld (08e47h),hl		;9a1b   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;9a1e   ; donde empieza el bufer de colores
	dec hl			;9a21   ; HL, al byte de antes de donde empieza el bufer de colores
	ld (08e49h),hl		;9a22   ; guarda donde empieza el bufer de colores
	ld b,008h		;9a25
	call mueve_lo_demas_de_lado		;9a27   ; balas y enemigos, al correr la pantalla
	ld a,(08e42h)		;9a2a   ; el cuarto de loseta, de lado
	dec a			;9a2d   ; el cuarto de loseta, de lado - 1
	and 003h		;9a2e   ; el cuarto de loseta, de lado: solo los bits de 3
	ld (08e42h),a		;9a30   ; guarda el cuarto de loseta, de lado
	cp 003h		;9a33   ; el cuarto de loseta, de lado: 3?
	ret nz			;9a35   ; sale de corre_a_la_izquierda si no es igual
	ld hl,(08e47h)		;9a36   ; donde empieza el bufer de puntos
	ld de,00004h		;9a39   ; 4: para sumarlo
	add hl,de			;9a3c   ; donde empieza el bufer de puntos + 4: para sumarlo
	ld (08e47h),hl		;9a3d   ; guarda donde empieza el bufer de puntos
	ld hl,(08e49h)		;9a40   ; donde empieza el bufer de colores
	ld de,00004h		;9a43   ; 4: para sumarlo
	add hl,de			;9a46   ; donde empieza el bufer de colores + 4: para sumarlo
	ld (08e49h),hl		;9a47   ; guarda donde empieza el bufer de colores
	ld hl,(08e45h)		;9a4a   ; donde empieza la ventana en el plano
	dec hl			;9a4d   ; HL, al byte de antes de donde empieza la ventana en el plano
	dec hl			;9a4e   ; HL, al byte de antes de donde empieza la ventana en el plano
	ld (08e45h),hl		;9a4f   ; guarda donde empieza la ventana en el plano
	ld a,(08e31h)		;9a52   ; la columna del plano
	dec a			;9a55   ; la columna del plano - 1
	ld (08e31h),a		;9a56   ; guarda la columna del plano
	ret			;9a59   ; fin de corre_a_la_izquierda
choca_por_la_derecha:		; Mira las casillas de delante
	ld bc,(08e2dh)		;9a5a   ; el sitio de la figura
	ld a,018h		;9a5e
	add a,c			;9a60   ; A + el sitio de la figura, byte bajo
	ld c,a			;9a61
	ld a,b			;9a62
	add a,008h		;9a63   ; A + 8
	ld b,a			;9a65
	ld de,00102h		;9a66
	jr de_puntos_a_casillas		;9a69   ; B y C entre ocho
choca_por_la_izquierda:		; Mira las casillas de delante
	ld bc,(08e2dh)		;9a6b   ; el sitio de la figura
	ld a,c			;9a6f   ; el sitio de la figura, byte bajo, a A
	sub 000h		;9a70   ; el sitio de la figura, byte bajo - 0
	ld c,a			;9a72   ; el sitio de la figura, byte bajo, a C
	ld a,b			;9a73
	add a,008h		;9a74   ; A + 8
	ld b,a			;9a76
	ld de,00102h		;9a77
	jr de_puntos_a_casillas		;9a7a   ; B y C entre ocho
choca_por_arriba:		; Mira las casillas de delante
	ld bc,(08e2dh)		;9a7c   ; el sitio de la figura
	ld de,00201h		;9a80
	ld a,b			;9a83   ; el sitio de la figura, byte alto, a A
	sub 000h		;9a84   ; el sitio de la figura, byte alto - 0
	ld b,a			;9a86   ; el sitio de la figura, byte alto, a B
	ld a,c			;9a87
	add a,008h		;9a88   ; A + 8
	ld c,a			;9a8a
	jr de_puntos_a_casillas		;9a8b   ; B y C entre ocho
choca_por_abajo:		; Mira las casillas de delante
	ld bc,(08e2dh)		;9a8d   ; el sitio de la figura
	ld a,b			;9a91   ; el sitio de la figura, byte alto, a A
	add a,018h		;9a92   ; el sitio de la figura, byte alto + 0x18
	ld b,a			;9a94   ; el sitio de la figura, byte alto, a B
	ld a,c			;9a95
	add a,008h		;9a96   ; A + 8
	ld c,a			;9a98
	ld de,00201h		;9a99
de_puntos_a_casillas:		; B y C entre ocho
	srl c		;9a9c   ; C: entre 2
	srl c		;9a9e   ; C: entre 2
	srl c		;9aa0   ; C: entre 2
	srl b		;9aa2   ; B: entre 2
	srl b		;9aa4   ; B: entre 2
	srl b		;9aa6   ; B: entre 2
mira_un_rectangulo:		; NZ si alguna casilla tiene el bit 6 del color, que aqui quiere decir que no se pasa
	push de			;9aa8   ; guarda DE, que saldra en BC
	call casilla_del_color		;9aa9   ; HL, el color de la casilla B, C
	pop bc			;9aac   ; BC, con lo que habia en DE
	ld a,01ch		;9aad   ; 0x1C menos B
	sub b			;9aaf   ; 0x1C menos B - B
	ld e,a			;9ab0
	ld d,000h		;9ab1   ; D a cero: solo cuenta E
	ld a,b			;9ab3
mira_un_rectangulo_1:
	ld b,a			;9ab4
mira_un_rectangulo_2:
	bit 6,(hl)		;9ab5   ; bit 6 de lo que hay en HL?
	ret nz			;9ab7   ; sale de mira_un_rectangulo si no es cero
	inc hl			;9ab8   ; HL al byte siguiente, para la proxima
	djnz mira_un_rectangulo_2		;9ab9   ; repite desde 0x9AB5, B vueltas
	add hl,de			;9abb   ; HL + DE
	dec c			;9abc
	jr nz,mira_un_rectangulo_1		;9abd   ; no: atras, a 0x9AB4
	ret			;9abf   ; fin de mira_un_rectangulo
choca_arriba_y_derecha:		; Las dos
	call choca_por_la_derecha		;9ac0   ; mira las casillas de delante
	ret nz			;9ac3   ; sale de choca_arriba_y_derecha si choca_por_la_derecha vuelve con NZ
	jp choca_por_arriba		;9ac4   ; mira las casillas de delante
choca_arriba_e_izquierda:		; Las dos
	call choca_por_la_izquierda		;9ac7   ; mira las casillas de delante
	ret nz			;9aca   ; sale de choca_arriba_e_izquierda si choca_por_la_izquierda vuelve con NZ
	jp choca_por_arriba		;9acb   ; mira las casillas de delante
choca_abajo_y_derecha:		; Las dos
	call choca_por_la_derecha		;9ace   ; mira las casillas de delante
	ret nz			;9ad1   ; sale de choca_abajo_y_derecha si choca_por_la_derecha vuelve con NZ
	jp choca_por_abajo		;9ad2   ; mira las casillas de delante
choca_abajo_e_izquierda:		; Las dos
	call choca_por_la_izquierda		;9ad5   ; mira las casillas de delante
	ret nz			;9ad8   ; sale de choca_abajo_e_izquierda si choca_por_la_izquierda vuelve con NZ
	jp choca_por_abajo		;9ad9   ; mira las casillas de delante
cruza_la_escalera:		; Entre la cubierta y el camarote, por el borde
	ld a,(08e41h)		;9adc   ; la zona del barco
	and a			;9adf   ; es cero? (la zona del barco)
	jr nz,cruza_la_escalera_1		;9ae0   ; no: adelante, a 0x9AFF: en casillas del plano
	call columna_del_pirata		;9ae2   ; en casillas del plano
	cp 000h		;9ae5   ; 0?
	ret nz			;9ae7   ; sale de cruza_la_escalera si no es igual (en casillas del plano)
	call fila_del_pirata		;9ae8   ; en casillas del plano
	cp 01ch		;9aeb   ; 0x1C?
	ret c			;9aed   ; sale de cruza_la_escalera si es menor (en casillas del plano)
	cp 026h		;9aee   ; 0x26?
	ret nc			;9af0   ; sale de cruza_la_escalera si es mayor o igual
	ld a,0a2h		;9af1
	ld hl,0c69eh		;9af3   ; 18 por 18 losetas
	ld bc,0120dh		;9af6
	ld e,001h		;9af9
	call pon_la_zona_nueva		;9afb   ; el plano, su ancho y el sitio
	ret			;9afe   ; fin de cruza_la_escalera
cruza_la_escalera_1:
	cp 001h		;9aff   ; 1?
	ret nz			;9b01   ; sale de cruza_la_escalera si no es igual
	call columna_del_pirata		;9b02   ; en casillas del plano
	cp 044h		;9b05   ; 0x44?
	ret nz			;9b07   ; sale de cruza_la_escalera si no es igual (en casillas del plano)
	call fila_del_pirata		;9b08   ; en casillas del plano
	cp 019h		;9b0b   ; 0x19?
	ret c			;9b0d   ; sale de cruza_la_escalera si es menor (en casillas del plano)
	cp 027h		;9b0e   ; 0x27?
	ret nc			;9b10   ; sale de cruza_la_escalera si es mayor o igual
	ld a,00ch		;9b11
	ld hl,0c18eh		;9b13   ; 36 por 18 losetas
	ld bc,02401h		;9b16
	ld e,000h		;9b19
	call pon_la_zona_nueva		;9b1b   ; el plano, su ancho y el sitio
	ret			;9b1e   ; fin de cruza_la_escalera
columna_del_pirata:		; En casillas del plano
	call lo_que_se_ve		;9b1f   ; las casillas del plano que caben en la ventana
	ld a,(08e23h)		;9b22   ; la X del pirata
	srl a		;9b25   ; entre 8: la X del pirata
	srl a		;9b27   ; entre 8: la X del pirata
	srl a		;9b29   ; entre 8: la X del pirata
	add a,l			;9b2b   ; la X del pirata + L
	ret			;9b2c   ; fin de columna_del_pirata
fila_del_pirata:		; En casillas del plano
	ld a,(08e24h)		;9b2d   ; la Y del pirata
	srl a		;9b30   ; entre 8: la Y del pirata
	srl a		;9b32   ; entre 8: la Y del pirata
	srl a		;9b34   ; entre 8: la Y del pirata
	add a,h			;9b36   ; la Y del pirata + H
	ret			;9b37   ; fin de fila_del_pirata
pon_la_zona_nueva:		; El plano, su ancho y el sitio
	ld (08e23h),a		;9b38   ; guarda la X del pirata
	ld a,b			;9b3b
	ld (08e44h),a		;9b3c   ; guarda el ancho del plano
	ld a,e			;9b3f
	ld (08e41h),a		;9b40   ; guarda la zona del barco
	ld a,(08e32h)		;9b43   ; la fila del plano
	ld b,a			;9b46   ; la fila del plano, a B
	ld (08e31h),bc		;9b47   ; guarda la columna del plano
	call loseta_del_plano		;9b4b   ; HL, la casilla B, C del plano HL
	ld (08e45h),hl		;9b4e   ; guarda donde empieza la ventana en el plano
	call borra_a_los_enemigos		;9b51   ; los nueve
	call borra_las_balas		;9b54   ; las doce
	ret			;9b57   ; fin de pon_la_zona_nueva

; ----------------------------------------------------------------------
; DATOS colores_sin_uso: Los del MSX para cada uno del Spectrum; nada los lee
;   0x9b58..0x9b68  (16 bytes)
DATA_colores_sin_uso:
	defb 001h,004h,006h,00dh,00ch,007h,00ah,00eh,001h,005h,009h,00dh,003h,007h,00bh,00fh	; 9b58  ................

; ----------------------------------------------------------------------
; DATOS colores_de_la_proteccion: Los dos con los que parpadea, y el de
;   despues
;   0x9b68..0x9b74  (12 bytes)
DATA_colores_de_la_proteccion:
	defb 019h,019h,019h,019h,099h,099h,099h,099h,019h,019h,019h,019h	; 9b68  ............

; ======================================================================
; CODIGO 0x9b74..0x9c4f  (219 bytes)
; ======================================================================


linea_del_bufer:		; HL, los puntos de la casilla B, C
	ld l,b			;9b74
	ld h,000h		;9b75   ; H a cero, para multiplicar solo L
	add hl,hl			;9b77   ; HL x 2, y quedan 1
	add hl,hl			;9b78   ; HL x 2, y ya esta
	push hl			;9b79   ; guarda HL, que saldra en DE
	add hl,hl			;9b7a   ; HL x 2, y ya esta
	ld e,l			;9b7b
	ld d,h			;9b7c   ; H a cero, para multiplicar solo L, a D
	add hl,hl			;9b7d   ; HL x 2, y ya esta
	add hl,de			;9b7e   ; HL + DE
	pop de			;9b7f   ; DE, con lo que habia en HL
	add hl,de			;9b80   ; HL + DE
	ld de,(08e47h)		;9b81   ; donde empieza el bufer de puntos
	add hl,de			;9b85   ; HL + donde empieza el bufer de puntos
	ld b,000h		;9b86   ; 0 vueltas
	srl c		;9b88   ; entre 8: 0 vueltas
	srl c		;9b8a   ; entre 8: 0 vueltas
	srl c		;9b8c   ; entre 8: 0 vueltas
	add hl,bc			;9b8e   ; donde empieza el bufer de puntos + BC
	ret			;9b8f   ; fin de linea_del_bufer
casilla_del_color:		; HL, el color de la casilla B, C
	ld l,b			;9b90
	ld h,000h		;9b91   ; H a cero, para multiplicar solo L
	add hl,hl			;9b93   ; HL x 2, y quedan 1
	add hl,hl			;9b94   ; HL x 2, y ya esta
	push hl			;9b95   ; guarda HL, que saldra en DE
	add hl,hl			;9b96   ; HL x 2, y ya esta
	push hl			;9b97   ; guarda HL, que saldra en DE
	add hl,hl			;9b98   ; HL x 2, y ya esta
	pop de			;9b99   ; DE, con lo que habia en HL
	add hl,de			;9b9a   ; HL + DE
	pop de			;9b9b   ; DE, con lo que habia en HL
	add hl,de			;9b9c   ; HL + DE
	ld de,(08e49h)		;9b9d   ; donde empieza el bufer de colores
	add hl,de			;9ba1   ; HL + donde empieza el bufer de colores
	ld e,c			;9ba2
	ld d,000h		;9ba3   ; D a cero: solo cuenta E
	add hl,de			;9ba5   ; donde empieza el bufer de colores + DE
	ret			;9ba6   ; fin de casilla_del_color
ensenia_la_ventana:		; Los tres tercios del bufer, a la VRAM
	di			;9ba7   ; sin interrupciones mientras: donde empieza el bufer de puntos
	ld hl,(08e47h)		;9ba8   ; donde empieza el bufer de puntos
	ld de,00000h		;9bab
	call ensenia_un_tercio		;9bae   ; de arriba abajo, por columnas
	ld de,006e8h		;9bb1   ; 1768: para sumarlo
	add hl,de			;9bb4   ; HL + 1768: para sumarlo
	ld de,00800h		;9bb5
	call ensenia_un_tercio		;9bb8   ; de arriba abajo, por columnas
	ld de,006e8h		;9bbb   ; 1768: para sumarlo
	add hl,de			;9bbe   ; HL + 1768: para sumarlo
	ld de,01000h		;9bbf
	jp ensenia_un_tercio		;9bc2   ; de arriba abajo, por columnas
manda_los_colores:		; Los del decorado, a la VRAM. Nadie la llama: por eso el barco se ve en blanco y negro
	ld hl,(08e49h)		;9bc5   ; donde empieza el bufer de colores
	ld de,02000h		;9bc8
	call manda_un_tercio_de_colores		;9bcb   ; solo la llama manda_los_colores
	ld de,000c8h		;9bce   ; 200: para sumarlo
	add hl,de			;9bd1   ; HL + 200: para sumarlo
	ld de,02800h		;9bd2
	call manda_un_tercio_de_colores		;9bd5   ; solo la llama manda_los_colores
	ld de,000c8h		;9bd8   ; 200: para sumarlo
	add hl,de			;9bdb   ; HL + 200: para sumarlo
	ld de,03000h		;9bdc
	call manda_un_tercio_de_colores		;9bdf   ; solo la llama manda_los_colores
	ei			;9be2   ; vuelven las interrupciones, y con ellas la musica
	ret			;9be3   ; fin de manda_los_colores
ensenia_un_tercio:		; De arriba abajo, por columnas
	ex de,hl			;9be4   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;9be5   ; HL, la direccion de la VRAM
	ex de,hl			;9be8   ; HL pasa a DE: HL, la direccion de la VRAM
	ld c,018h		;9be9
ensenia_un_tercio_1:
	ld b,040h		;9beb   ; 64 vueltas
	push bc			;9bed   ; guarda BC: el bucle lo gasta
	ld de,0001ch		;9bee   ; 28: para sumarlo
	ld c,098h		;9bf1
ensenia_un_tercio_2:
	ld a,(hl)			;9bf3   ; lee el byte que toca
	out (c),a		;9bf4
	add hl,de			;9bf6   ; HL + 28: para sumarlo
	djnz ensenia_un_tercio_2		;9bf7   ; repite desde 0x9BF3, 64 vueltas
	ld de,0f901h		;9bf9   ; 1791 menos, al sumarlo
	add hl,de			;9bfc   ; 28: para sumarlo + 1791 menos, al sumarlo
	pop bc			;9bfd   ; BC otra vez, como en 0x9BED
	dec c			;9bfe
	jr nz,ensenia_un_tercio_1		;9bff   ; no: atras, a 0x9BEB: 64 vueltas
	ret			;9c01   ; fin de ensenia_un_tercio
manda_un_tercio_de_colores:		; Solo la llama manda_los_colores
	ex de,hl			;9c02   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;9c03   ; HL, la direccion de la VRAM
	ex de,hl			;9c06   ; HL pasa a DE: HL, la direccion de la VRAM
	ld b,018h		;9c07   ; 24 vueltas
manda_un_tercio_de_colores_1:
	push bc			;9c09   ; guarda BC mientras llama a color_del_msx
	ld b,008h		;9c0a   ; 8 vueltas
	ld de,0001ch		;9c0c
manda_un_tercio_de_colores_2:
	ld c,008h		;9c0f
manda_un_tercio_de_colores_3:
	ld a,(hl)			;9c11   ; lee el byte que toca: A medio hacer
	call color_del_msx		;9c12   ; A medio hacer
	out (098h),a		;9c15   ; a la VRAM
	ex (sp),hl			;9c17   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;9c18   ; tiempo muerto: el VDP no va mas deprisa
	dec c			;9c19
	jr nz,manda_un_tercio_de_colores_3		;9c1a   ; no: atras, a 0x9C11: A medio hacer
	add hl,de			;9c1c   ; HL + DE
	djnz manda_un_tercio_de_colores_2		;9c1d   ; repite desde 0x9C0F, 8 vueltas: A medio hacer
	ld de,0ff21h		;9c1f   ; 223 menos, al sumarlo
	add hl,de			;9c22   ; HL + 223 menos, al sumarlo
	pop bc			;9c23   ; BC otra vez, como en 0x9C09
	djnz manda_un_tercio_de_colores_1		;9c24   ; repite desde 0x9C09, 24 vueltas: 8 vueltas
	ret			;9c26   ; fin de manda_un_tercio_de_colores
color_del_msx:		; A medio hacer: busca dos veces el mismo color y deja la tinta igual que el papel
	push hl			;9c27   ; guarda HL: hace falta para otra cosa
	push bc			;9c28   ; guarda BC: hace falta para otra cosa
	ld b,a			;9c29
	and 007h		;9c2a   ; A: solo los bits de 7
	ld c,a			;9c2c
	ld a,b			;9c2d
	and 078h		;9c2e   ; A: solo los bits de 0x78
	rrca			;9c30   ; A: gira a la derecha
	rrca			;9c31   ; A: gira a la derecha
	rrca			;9c32   ; A: gira a la derecha
	ld l,a			;9c33
	and 010h		;9c34   ; A: solo los bits de 0x10
	or c			;9c36
	ld c,a			;9c37
	ld a,l			;9c38
	ld hl,09c4fh		;9c39   ; solo los lee color_del_msx, que no se usa
	ld a,c			;9c3c
	add a,l			;9c3d   ; A + solo los lee color_del_msx
	ld l,a			;9c3e
	ld b,(hl)			;9c3f
	ld hl,09c4fh		;9c40   ; solo los lee color_del_msx, que no se usa
	ld a,c			;9c43
	add a,l			;9c44   ; A + solo los lee color_del_msx
	ld l,a			;9c45
	ld a,(hl)			;9c46   ; lee el byte que toca
	rlca			;9c47   ; A: gira a la izquierda
	rlca			;9c48   ; A: gira a la izquierda
	rlca			;9c49   ; A: gira a la izquierda
	rlca			;9c4a   ; A: gira a la izquierda
	or b			;9c4b
	pop bc			;9c4c   ; BC otra vez, como en 0x9C28
	pop hl			;9c4d   ; HL otra vez, como en 0x9C27
	ret			;9c4e   ; fin de color_del_msx

; ----------------------------------------------------------------------
; DATOS colores_del_spectrum: Solo los lee color_del_msx, que no se usa
;   0x9c4f..0x9c5f  (16 bytes)
DATA_colores_del_spectrum:
	defb 001h,004h,006h,00dh,00ch,005h,00ah,00eh,001h,004h,006h,008h,002h,007h,00bh,00fh	; 9c4f  ................

; ======================================================================
; CODIGO 0x9c5f..0x9c87  (40 bytes)
; ======================================================================


lee_el_mando:		; E, las cinco teclas
	ld ix,09c87h		;9c5f   ; fila y bit de las seis
	ld e,000h		;9c63
	ld b,005h		;9c65   ; 5 vueltas
una_del_mando:		; De cinco
	call mira_una_tecla		;9c67   ; Z si esta pulsada
	jr nz,una_del_mando_1		;9c6a   ; no: adelante, a 0x9C72
	scf			;9c6c   ; acarreo: una_del_mando dice que no
	rl e		;9c6d   ; E: a la izquierda, con el acarreo
	jp una_del_mando_2		;9c6f   ; adelante, a 0x9C75
una_del_mando_1:
	and a			;9c72   ; mira si A es cero
	rl e		;9c73   ; E: a la izquierda, con el acarreo
una_del_mando_2:
	inc ix		;9c75   ; IX al byte siguiente
	inc ix		;9c77   ; IX al byte siguiente
	djnz una_del_mando		;9c79   ; repite desde 0x9C67, 5 vueltas: Z si esta pulsada
	ret			;9c7b   ; fin de una_del_mando
mira_una_tecla:		; Z si esta pulsada
	ld a,(ix+000h)		;9c7c   ; la fila de la tecla
	out (0aah),a		;9c7f
	in a,(0a9h)		;9c81
	and (ix+001h)		;9c83   ; el bit de la tecla
	ret			;9c86   ; fin de mira_una_tecla

; ----------------------------------------------------------------------
; DATOS teclas_elegidas: Fila y bit de las seis
;   0x9c87..0x9c93  (12 bytes)
DATA_teclas_elegidas:
	defb 0f8h,001h,0f4h,040h,0f2h,040h,0f4h,010h,0f4h,020h,0f3h,020h	; 9c87  ...@.@... . 

; ======================================================================
; CODIGO 0x9c93..0x9eca  (567 bytes)
; ======================================================================


lee_la_palanca:		; E, igual que lee_el_mando
	ld a,007h		;9c93
	out (0a0h),a		;9c95   ; elige el registro del PSG
	in a,(0a2h)		;9c97
	or 0c0h		;9c99   ; A, con los bits de 0xC0 puestos
	push af			;9c9b   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,007h		;9c9c
	out (0a0h),a		;9c9e   ; elige el registro del PSG
	pop af			;9ca0   ; A y banderas otra vez: su valor
	out (0a1h),a		;9ca1   ; su valor
	ld a,00eh		;9ca3
	out (0a0h),a		;9ca5   ; elige el registro del PSG
	in a,(0a2h)		;9ca7
	ld e,000h		;9ca9
	rra			;9cab   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_1		;9cac   ; si: adelante, a 0x9CB0
	set 3,e		;9cae   ; pone el bit 3 de E
lee_la_palanca_1:
	rra			;9cb0   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_2		;9cb1   ; si: adelante, a 0x9CB5
	set 2,e		;9cb3   ; pone el bit 2 de E
lee_la_palanca_2:
	rra			;9cb5   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_3		;9cb6   ; si: adelante, a 0x9CBA
	set 1,e		;9cb8   ; pone el bit 1 de E
lee_la_palanca_3:
	rra			;9cba   ; A: a la derecha: el bit 0 sale al acarreo
	jr c,lee_la_palanca_4		;9cbb   ; si: adelante, a 0x9CBF
	set 0,e		;9cbd   ; pone el bit 0 de E
lee_la_palanca_4:
	rra			;9cbf   ; A: a la derecha: el bit 0 sale al acarreo
	ret c			;9cc0   ; sale de lee_la_palanca si hay acarreo
	set 4,e		;9cc1   ; pone el bit 4 de E
	ret			;9cc3   ; fin de lee_la_palanca
colores_de_la_loseta:		; Cuatro por cuatro, al bufer; nadie los ensenia
	push hl			;9cc4   ; guarda HL: hace falta para otra cosa (cambia dos de los papeles)
	exx			;9cc5   ; cambia al otro juego de registros: cambia dos de los papeles por los que diga
	pop hl			;9cc6   ; HL otra vez: cambia dos de los papeles por los que diga
	ld a,004h		;9cc7
colores_de_la_loseta_1:
	ex af,af'			;9cc9   ; guarda A en el otro juego: cambia dos de los papeles por los que diga
	call un_color		;9cca   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9ccd   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9cd0   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9cd3   ; cambia dos de los papeles por los que diga el plano
	ex af,af'			;9cd6   ; recupera el A guardado
	ld bc,00018h		;9cd7   ; 24: para sumarlo
	ex de,hl			;9cda   ; HL pasa a DE, y al reves
	add hl,bc			;9cdb   ; HL + 24: para sumarlo
	ex de,hl			;9cdc   ; HL pasa a DE, y al reves
	dec a			;9cdd
	jr nz,colores_de_la_loseta_1		;9cde   ; no: atras, a 0x9CC9: cambia dos de los papeles por los que diga
	ld hl,0ff94h		;9ce0   ; 0xFF94: a lo que se suma
	add hl,de			;9ce3   ; 0xFF94: a lo que se suma + 24: para sumarlo
	ex de,hl			;9ce4   ; HL pasa a DE, y al reves
	exx			;9ce5   ; vuelve a los de antes
	ld hl,0fc84h		;9ce6   ; 0xFC84: a lo que se suma
	add hl,de			;9ce9   ; 0xFC84: a lo que se suma + 0xFF94: a lo que se suma
	ex de,hl			;9cea   ; HL pasa a DE, y al reves
	ret			;9ceb   ; fin de colores_de_la_loseta
colores_del_reves:		; De abajo arriba
	push hl			;9cec   ; guarda HL: hace falta para otra cosa
	exx			;9ced   ; cambia al otro juego de registros
	ld hl,00054h		;9cee   ; 0x0054: a lo que se suma
	add hl,de			;9cf1   ; 0x0054: a lo que se suma + 868: para sumarlo
	ex de,hl			;9cf2   ; HL pasa a DE, y al reves
	pop hl			;9cf3   ; HL otra vez: cambia dos de los papeles por los que diga
	ld a,004h		;9cf4
colores_del_reves_1:
	ex af,af'			;9cf6   ; guarda A en el otro juego: cambia dos de los papeles por los que diga
	call un_color		;9cf7   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9cfa   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9cfd   ; cambia dos de los papeles por los que diga el plano
	call un_color		;9d00   ; cambia dos de los papeles por los que diga el plano
	ex af,af'			;9d03   ; recupera el A guardado
	ld bc,0ffe0h		;9d04   ; 32 menos, al sumarlo
	ex de,hl			;9d07   ; HL pasa a DE, y al reves
	add hl,bc			;9d08   ; HL + 32 menos, al sumarlo
	ex de,hl			;9d09   ; HL pasa a DE, y al reves
	dec a			;9d0a
	jr nz,colores_del_reves_1		;9d0b   ; no: atras, a 0x9CF6: cambia dos de los papeles por los que diga
	ld hl,00020h		;9d0d   ; 0x0020: a lo que se suma
	add hl,de			;9d10   ; 0x0020: a lo que se suma + 32 menos, al sumarlo
	ex de,hl			;9d11   ; HL pasa a DE, y al reves
	exx			;9d12   ; vuelve a los de antes
	ld hl,00020h		;9d13   ; 0x0020: a lo que se suma
	add hl,de			;9d16   ; 0x0020: a lo que se suma + 0x0020: a lo que se suma
	ex de,hl			;9d17   ; HL pasa a DE, y al reves
	ret			;9d18   ; fin de colores_del_reves
un_color:		; Cambia dos de los papeles por los que diga el plano
	ld a,(hl)			;9d19   ; lee el byte que toca
	and 038h		;9d1a   ; A: solo los bits de 0x38
	cp 010h		;9d1c   ; 0x10?
	jr nc,un_color_3		;9d1e   ; no: adelante, a 0x9D3F
	bit 3,a		;9d20   ; bit 3 de A?
	jr z,un_color_2		;9d22   ; no: adelante, a 0x9D33: los colores que da el plano
	ld a,(hl)			;9d24   ; lee el byte que toca
	and 0c7h		;9d25   ; A: solo los bits de 0xC7
	ld c,a			;9d27
	ld a,(08e36h)		;9d28   ; los colores que da el plano
	rra			;9d2b   ; los colores que da el plano: a la derecha: el bit 0 sale al acarreo
un_color_1:
	and 038h		;9d2c   ; los colores que da el plano: solo los bits de 0x38
	or c			;9d2e   ; los colores que da el plano, junto con C
	ld (de),a			;9d2f   ; lo guarda donde apunta DE
	inc hl			;9d30   ; HL al byte siguiente, para la proxima
	inc de			;9d31   ; DE al byte siguiente, para la proxima
	ret			;9d32   ; fin de un_color
un_color_2:
	ld a,(hl)			;9d33   ; lee el byte que toca
	and 0c7h		;9d34   ; A: solo los bits de 0xC7
	ld c,a			;9d36
	ld a,(08e36h)		;9d37   ; los colores que da el plano
	rla			;9d3a   ; los colores que da el plano: a la izquierda, con el acarreo
	rla			;9d3b   ; los colores que da el plano: a la izquierda, con el acarreo
	rla			;9d3c   ; los colores que da el plano: a la izquierda, con el acarreo
	jr un_color_1		;9d3d   ; atras, a 0x9D2C
un_color_3:
	ld a,(hl)			;9d3f   ; lee el byte que toca
	ld (de),a			;9d40   ; lo guarda donde apunta DE
	inc hl			;9d41   ; HL al byte siguiente, para la proxima
	inc de			;9d42   ; DE al byte siguiente, para la proxima
	ret			;9d43   ; fin de un_color
pinta_al_reves:		; Las lineas de BC, de atras adelante
	di			;9d44   ; sin interrupciones: va a usar la pila o el VDP
pinta_al_reves_1:
	push bc			;9d45   ; guarda BC: el bucle lo gasta
pinta_al_reves_2:
	inc de			;9d46   ; DE al byte siguiente, para la proxima
	djnz pinta_al_reves_2		;9d47   ; repite desde 0x9D46, B vueltas
	pop bc			;9d49   ; BC otra vez: HL, la direccion de la VRAM
	push bc			;9d4a   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;9d4b   ; guarda HL mientras llama a apunta_para_escribir
pinta_al_reves_3:
	call apunta_para_escribir		;9d4c   ; HL, la direccion de la VRAM
	ld a,(de)			;9d4f   ; lee el byte que toca: a la VRAM
	out (098h),a		;9d50   ; a la VRAM
	inc de			;9d52   ; DE al byte siguiente, para la proxima
	ld a,l			;9d53
	add a,040h		;9d54   ; A + 0x40
	ld l,a			;9d56
	jr nc,pinta_al_reves_4		;9d57   ; no: adelante, a 0x9D5A: al acabar una casilla pasa a la de debajo
	inc h			;9d59
pinta_al_reves_4:
	djnz pinta_al_reves_3		;9d5a   ; repite desde 0x9D4C, B vueltas: HL, la direccion de la VRAM
	pop hl			;9d5c   ; HL otra vez: al acabar una casilla pasa a la de debajo
	call linea_siguiente_en_la_vram		;9d5d   ; al acabar una casilla pasa a la de debajo
	pop bc			;9d60   ; BC otra vez, como en 0x9D4A
	dec c			;9d61
	jr nz,pinta_al_reves_1		;9d62   ; no: atras, a 0x9D45
	ei			;9d64   ; vuelven las interrupciones, y con ellas la musica
	ret			;9d65   ; fin de pinta_al_reves
borra_el_arma:		; Del marcador
	ld hl,04ec8h		;9d66
	ld bc,01002h		;9d69
	ld e,011h		;9d6c
	jp rellena_un_rectangulo		;9d6e   ; B columnas y C lineas con el valor E
pinta_un_dibujo:		; B columnas y C lineas de DE, en HL de la VRAM
	push bc			;9d71   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;9d72   ; guarda HL mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	di			;9d73   ; sin interrupciones mientras: HL, la direccion de la VRAM
pinta_un_dibujo_1:
	call apunta_para_escribir		;9d74   ; HL, la direccion de la VRAM
	ld a,(de)			;9d77   ; lee el byte que toca: a la VRAM
	out (098h),a		;9d78   ; a la VRAM
	call linea_siguiente_en_la_vram		;9d7a   ; al acabar una casilla pasa a la de debajo
	inc de			;9d7d   ; DE al byte siguiente, para la proxima
	djnz pinta_un_dibujo_1		;9d7e   ; repite desde 0x9D74, B vueltas: HL, la direccion de la VRAM
	pop hl			;9d80   ; HL otra vez, como en 0x9D72
	ld bc,00040h		;9d81   ; 64: para sumarlo
	add hl,bc			;9d84   ; HL + 64: para sumarlo
	pop bc			;9d85   ; BC otra vez, como en 0x9D71
	dec c			;9d86
	jr nz,pinta_un_dibujo		;9d87   ; no: B columnas y C lineas de DE, en HL de la VRAM
	ei			;9d89   ; vuelven las interrupciones, y con ellas la musica
	ret			;9d8a   ; fin de pinta_un_dibujo
rellena_un_rectangulo:		; B columnas y C lineas con el valor E
	push bc			;9d8b   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;9d8c   ; guarda HL mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	di			;9d8d   ; sin interrupciones mientras: HL, la direccion de la VRAM
rellena_un_rectangulo_1:
	call apunta_para_escribir		;9d8e   ; HL, la direccion de la VRAM
	ld a,e			;9d91
	out (098h),a		;9d92   ; a la VRAM
	call linea_siguiente_en_la_vram		;9d94   ; al acabar una casilla pasa a la de debajo
	djnz rellena_un_rectangulo_1		;9d97   ; repite desde 0x9D8E, B vueltas: HL, la direccion de la VRAM
	pop hl			;9d99   ; HL otra vez, como en 0x9D8C
	ld bc,00040h		;9d9a   ; 64: para sumarlo
	add hl,bc			;9d9d   ; HL + 64: para sumarlo
	pop bc			;9d9e   ; BC otra vez, como en 0x9D8B
	dec c			;9d9f
	jr nz,rellena_un_rectangulo		;9da0   ; no: B columnas y C lineas con el valor E
	ei			;9da2   ; vuelven las interrupciones, y con ellas la musica
	ret			;9da3   ; fin de rellena_un_rectangulo
linea_siguiente_en_la_vram:		; Al acabar una casilla pasa a la de debajo
	inc l			;9da4
	ld a,l			;9da5
	and 03fh		;9da6   ; A: solo los bits de 0x3F
	ret nz			;9da8   ; sale de linea_siguiente_en_la_vram si no es cero
	ld a,l			;9da9
	sub 040h		;9daa   ; A - 0x40
	ld l,a			;9dac
	ld a,008h		;9dad
	add a,h			;9daf
	ld h,a			;9db0
	ret			;9db1   ; fin de linea_siguiente_en_la_vram
rellena_casillas:		; Ocho veces cada byte: colores
	push bc			;9db2   ; guarda BC mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
	push hl			;9db3   ; guarda HL mientras llama a apunta_para_escribir y linea_siguiente_en_la_vram
rellena_casillas_1:
	call apunta_para_escribir		;9db4   ; HL, la direccion de la VRAM
	ld c,008h		;9db7
rellena_casillas_2:
	ld a,(de)			;9db9   ; lee el byte que toca: a la VRAM
	out (098h),a		;9dba   ; a la VRAM
	inc hl			;9dbc   ; HL al byte siguiente, para la proxima
	dec c			;9dbd
	jr nz,rellena_casillas_2		;9dbe   ; no: atras, a 0x9DB9: a la VRAM
	inc de			;9dc0   ; DE al byte siguiente, para la proxima
	dec hl			;9dc1   ; HL, al byte de antes
	call linea_siguiente_en_la_vram		;9dc2   ; al acabar una casilla pasa a la de debajo
	djnz rellena_casillas_1		;9dc5   ; repite desde 0x9DB4, B vueltas: HL, la direccion de la VRAM
	pop hl			;9dc7   ; HL otra vez, como en 0x9DB3
	ld bc,00040h		;9dc8   ; 64: para sumarlo
	add hl,bc			;9dcb   ; HL + 64: para sumarlo
	pop bc			;9dcc   ; BC otra vez, como en 0x9DB2
	dec c			;9dcd
	jr nz,rellena_casillas		;9dce   ; no: ocho veces cada byte
	ret			;9dd0   ; fin de rellena_casillas
pinta_la_bandera:		; Con tres calaveras
	ld de,0ba7eh		;9dd1   ; una por cada numero de calaveras
pinta_esa_bandera:		; La que diga DE
	ld hl,04690h		;9dd4
	ld bc,02004h		;9dd7
	call pinta_un_dibujo		;9dda   ; B columnas y C lineas de DE, en HL de la VRAM
pinta_las_botellas:		; Seis: la fuerza
	ld b,006h		;9ddd   ; 6 vueltas
	ld hl,04e68h		;9ddf
pinta_las_botellas_1:
	push bc			;9de2   ; guarda BC mientras llama a pinta_un_dibujo
	push hl			;9de3   ; guarda HL mientras llama a pinta_un_dibujo
	ld de,0bc7eh		;9de4   ; la del marcador
	ld bc,01001h		;9de7
	call pinta_un_dibujo		;9dea   ; B columnas y C lineas de DE, en HL de la VRAM
	pop hl			;9ded   ; HL otra vez, como en 0x9DE3
	ld bc,00040h		;9dee   ; 64: para sumarlo
	add hl,bc			;9df1   ; HL + 64: para sumarlo
	pop bc			;9df2   ; BC otra vez: el arma
	djnz pinta_las_botellas_1		;9df3   ; repite desde 0x9DE2, 6 vueltas: la del marcador
repon_el_arma:		; Si la hay
	ld a,(08e27h)		;9df5   ; el arma
	and a			;9df8   ; es cero? (el arma)
	ret z			;9df9   ; sale de repon_el_arma si es cero: el arma
	jp pinta_el_arma		;9dfa   ; en el marcador, si no hay proteccion
espera:		; Copia la memoria sobre si misma
	ld hl,08000h		;9dfd
	ld de,08000h		;9e00
	ld bc,04000h		;9e03   ; 16384 bytes
	ldir		;9e06   ; copia BC bytes de HL a DE
	ret			;9e08   ; fin de espera
baja_la_fuerza:		; Poco a poco, ella sola; al acabarse, muere
	ld a,(0a3bah)		;9e09   ; la cuenta de la fuerza
	inc a			;9e0c   ; la cuenta de la fuerza + 1
	and 007h		;9e0d   ; la cuenta de la fuerza: solo los bits de 7
	ld (0a3bah),a		;9e0f   ; guarda la cuenta de la fuerza
	ret nz			;9e12   ; sale de baja_la_fuerza si no es cero: la cuenta de la fuerza
	ld a,(08e25h)		;9e13   ; la fuerza
	dec a			;9e16   ; la fuerza - 1
	ld (08e25h),a		;9e17   ; guarda la fuerza
	and 01fh		;9e1a   ; la fuerza: solo los bits de 0x1F
	ret nz			;9e1c   ; sale de baja_la_fuerza si no es cero: la fuerza
	ld a,(08e25h)		;9e1d   ; la fuerza
	ld hl,04e68h		;9e20
	rlca			;9e23   ; los bits altos, abajo: la fuerza
	rlca			;9e24   ; los bits altos, abajo: la fuerza
	rlca			;9e25   ; los bits altos, abajo: la fuerza
	ld bc,00040h		;9e26   ; 64: para sumarlo
baja_la_fuerza_1:
	and a			;9e29   ; mira si A es cero
	jr z,baja_la_fuerza_2		;9e2a   ; si: adelante, a 0x9E30: B columnas y C lineas con el valor E
	add hl,bc			;9e2c   ; HL + 64: para sumarlo
	dec a			;9e2d
	jr baja_la_fuerza_1		;9e2e   ; atras, a 0x9E29
baja_la_fuerza_2:
	ld bc,01001h		;9e30
	ld e,000h		;9e33
	call rellena_un_rectangulo		;9e35   ; B columnas y C lineas con el valor E
	ld a,(08e25h)		;9e38   ; la fuerza
	and a			;9e3b   ; es cero? (la fuerza)
	ret nz			;9e3c   ; sale de baja_la_fuerza si no es cero: la fuerza
	ld a,001h		;9e3d   ; 1, para si cae por una trampa
	ld (08e39h),a		;9e3f   ; guarda si cae por una trampa
	ld a,008h		;9e42   ; 8, para los pasos de la caida
	ld (08e38h),a		;9e44   ; guarda los pasos de la caida
	ld hl,09673h		;9e47   ; que dibujo va en cada uno
	ld (08e3ah),hl		;9e4a   ; guarda por donde va la caida
	ret			;9e4d   ; fin de baja_la_fuerza
ensenia_los_creditos:		; Si nadie toca nada en el menu
	call escribe_los_creditos		;9e4e   ; once lineas
	ld b,064h		;9e51   ; 100 vueltas
ensenia_los_creditos_1:
	push bc			;9e53   ; guarda BC: el bucle lo gasta
	ld hl,00000h		;9e54
	ld de,00000h		;9e57
	ld bc,04000h		;9e5a   ; 16384 bytes
	ldir		;9e5d   ; copia BC bytes de HL a DE
	pop bc			;9e5f   ; BC otra vez: las nueve filas
	call hay_alguna_tecla		;9e60   ; las nueve filas
	jr nz,ensenia_los_creditos_2		;9e63   ; no: adelante, a 0x9E67: hasta que no haya ninguna
	djnz ensenia_los_creditos_1		;9e65   ; repite desde 0x9E53, 100 vueltas
ensenia_los_creditos_2:
	call espera_que_suelten		;9e67   ; hasta que no haya ninguna
menu:		; Tres opciones y jugar
	call borra_la_pantalla		;9e6a   ; los colores a negro
menu_1:
	ld bc,003e8h		;9e6d
menu_2:
	ld (0a2f8h),bc		;9e70   ; guarda la espera del menu
	call escribe_el_menu		;9e74   ; cuatro lineas
	call lee_las_opciones		;9e77   ; del 1 al 3 y el 0
	ld a,e			;9e7a
	push af			;9e7b   ; guarda A y banderas: hace falta para otra cosa
	ld hl,l9e94h		;9e7c
	push hl			;9e7f   ; guarda HL: hace falta para otra cosa
	bit 0,a		;9e80   ; bit 0 de A?
	jr nz,menu_3		;9e82   ; si: adelante, a 0x9EA3
	bit 1,a		;9e84   ; bit 1 de A?
	jp nz,redefine_y_elige		;9e86   ; si: pregunta las teclas y deja puesto el teclado
	bit 2,a		;9e89   ; bit 2 de A?
	jp nz,elige_la_palanca		;9e8b   ; si: cambia de donde se lee
	bit 3,a		;9e8e   ; bit 3 de A?
	jp nz,elige_el_teclado		;9e90   ; si: cambia de donde se lee
	pop hl			;9e93   ; HL otra vez: la espera del menu
L_9E94:
	pop af			;9e94   ; A y banderas otra vez: la espera del menu
	and a			;9e95   ; mira si A es cero
	jr nz,menu_1		;9e96   ; no: atras, a 0x9E6D: la espera del menu
	ld bc,(0a2f8h)		;9e98   ; la espera del menu
	dec bc			;9e9c   ; BC, una vuelta menos
	ld a,b			;9e9d   ; queda algo en BC?
	or c			;9e9e   ; cero si los dos bytes de BC lo son
	jr z,ensenia_los_creditos		;9e9f   ; si: si nadie toca nada en el menu
	jr menu_2		;9ea1   ; atras, a 0x9E70: la espera del menu
menu_3:
	pop hl			;9ea3   ; saca HL, que se guardo antes de llegar aqui
	pop af			;9ea4   ; saca A y banderas, que se guardo antes de llegar aqui
	ret			;9ea5   ; fin de menu
escribe_el_menu:		; Cuatro lineas
	ld hl,001e0h		;9ea6
	ld de,09ecah		;9ea9   ; color, cuantas letras y las letras
	call escribe		;9eac   ; un texto
	ld hl,001f0h		;9eaf
	ld de,09ed7h		;9eb2
	call escribe		;9eb5   ; un texto
	ld hl,009d8h		;9eb8
	ld de,09ee5h		;9ebb
	call escribe		;9ebe   ; un texto
	ld hl,009f0h		;9ec1
	ld de,09ef8h		;9ec4
	jp escribe		;9ec7   ; un texto

; ----------------------------------------------------------------------
; DATOS texto_del_menu: Color, cuantas letras y las letras
;   0x9eca..0x9f03  (57 bytes)
DATA_texto_del_menu:
	defb 00bh,081h,031h,02eh,02dh,020h,054h,045h,043h,04ch,041h,044h,04fh,00ch,0a1h,032h	; 9eca  ..1.- TECLADO..2
	defb 02eh,02dh,020h,04ah,04fh,059h,053h,054h,049h,043h,04bh,011h,0a1h,033h,02eh,02dh	; 9eda  .- JOYSTICK..3.-
	defb 020h,044h,045h,046h,049h,04eh,045h,020h,054h,045h,043h,04ch,041h,053h,009h,021h	; 9eea   DEFINE TECLAS.!
	defb 030h,02eh,02dh,020h,04ah,055h,047h,041h,052h	; 9efa  0.- JUGAR

; ======================================================================
; CODIGO 0x9f03..0x9f44  (65 bytes)
; ======================================================================


redefine_y_elige:		; Pregunta las teclas y deja puesto el teclado
	call redefine_las_teclas		;9f03   ; las seis
	ld a,081h		;9f06
	ld (09ecbh),a		;9f08
	ld a,0a1h		;9f0b
	ld (09ed8h),a		;9f0d
	ld hl,09c5fh		;9f10   ; la rutina: E, las cinco teclas
	ld (09381h),hl		;9f13   ; guarda de donde se lee el mando
	ret			;9f16   ; fin de redefine_y_elige
elige_la_palanca:		; Cambia de donde se lee
	ld hl,09c93h		;9f17   ; la rutina: E, igual que lee_el_mando
	ld (09381h),hl		;9f1a   ; guarda de donde se lee el mando
	ld a,081h		;9f1d
	ld (09ed8h),a		;9f1f
	ld a,0a1h		;9f22
	ld (09ecbh),a		;9f24
	ret			;9f27   ; fin de elige_la_palanca
elige_el_teclado:		; Cambia de donde se lee
	ld hl,09c5fh		;9f28   ; la rutina: E, las cinco teclas
	ld (09381h),hl		;9f2b   ; guarda de donde se lee el mando
	ld a,081h		;9f2e
	ld (09ecbh),a		;9f30
	ld a,0a1h		;9f33
	ld (09ed8h),a		;9f35
	ret			;9f38   ; fin de elige_el_teclado
lee_las_opciones:		; Del 1 al 3 y el 0
	ld ix,09f44h		;9f39   ; fila y bit del 1, el 2, el 3 y el 0
	ld e,000h		;9f3d
	ld b,004h		;9f3f
	jp una_del_mando		;9f41   ; de cinco

; ----------------------------------------------------------------------
; DATOS teclas_del_menu: Fila y bit del 1, el 2, el 3 y el 0
;   0x9f44..0x9f4c  (8 bytes)
DATA_teclas_del_menu:
	defb 0f0h,002h,0f0h,004h,0f0h,008h,0f0h,001h	; 9f44  ........

; ======================================================================
; CODIGO 0x9f4c..0xa0ce  (386 bytes)
; ======================================================================


borra_la_pantalla:		; Los colores a negro
	ld hl,06000h		;9f4c
	call apunta_para_escribir		;9f4f   ; HL, la direccion de la VRAM
	ld bc,01800h		;9f52
borra_la_pantalla_1:
	ld a,011h		;9f55
	out (098h),a		;9f57   ; a la VRAM
	ex (sp),hl			;9f59   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;9f5a   ; tiempo muerto: el VDP no va mas deprisa
	dec bc			;9f5b   ; BC, una vuelta menos
	ld a,b			;9f5c   ; queda algo en BC?
	or c			;9f5d   ; cero si los dos bytes de BC lo son
	jr nz,borra_la_pantalla_1		;9f5e   ; no: atras, a 0x9F55: a la VRAM
	ret			;9f60   ; fin de borra_la_pantalla
pinta_una_letra:		; Ocho lineas y su color
	push hl			;9f61   ; guarda HL: hace falta para otra cosa
	ld l,a			;9f62
	ld h,000h		;9f63   ; H a cero, para multiplicar solo L
	add hl,hl			;9f65   ; HL x 2, y quedan 2
	add hl,hl			;9f66   ; HL x 2, y quedan 1
	add hl,hl			;9f67   ; HL x 2, y ya esta
	ld de,0beaeh		;9f68   ; ocho bytes cada una, desde la 0
	add hl,de			;9f6b   ; HL + ocho bytes cada una, desde la 0
	ex de,hl			;9f6c   ; HL pasa a DE: ocho bytes cada una, desde la 0
	pop hl			;9f6d   ; HL otra vez: HL, la direccion de la VRAM
	call apunta_para_escribir		;9f6e   ; HL, la direccion de la VRAM
	ld b,008h		;9f71   ; 8 vueltas
pinta_una_letra_1:
	ld a,(de)			;9f73   ; lee el byte que toca: a la VRAM
	out (098h),a		;9f74   ; a la VRAM
	ex (sp),hl			;9f76   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;9f77   ; tiempo muerto: el VDP no va mas deprisa
	inc de			;9f78   ; DE al byte siguiente, para la proxima
	djnz pinta_una_letra_1		;9f79   ; repite desde 0x9F73, 8 vueltas: a la VRAM
	set 5,h		;9f7b   ; pone el bit 5 de H
	call apunta_para_escribir		;9f7d   ; HL, la direccion de la VRAM
	res 5,h		;9f80   ; quita el bit 5 de H
	ld b,008h		;9f82   ; 8 vueltas
	ex af,af'			;9f84   ; guarda A en el otro juego: a la VRAM
pinta_una_letra_2:
	out (098h),a		;9f85   ; a la VRAM
	ex (sp),hl			;9f87   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;9f88   ; tiempo muerto: el VDP no va mas deprisa
	djnz pinta_una_letra_2		;9f89   ; repite desde 0x9F85, 8 vueltas: a la VRAM
	ex af,af'			;9f8b   ; recupera el A guardado
	ret			;9f8c   ; fin de pinta_una_letra
escribe:		; Un texto: su color y cuantas letras
	ld a,(de)			;9f8d   ; lee el byte que toca
	ld c,a			;9f8e
	inc de			;9f8f   ; DE al byte siguiente, que es el que toca
	ex af,af'			;9f90   ; guarda A en el otro juego
	ld a,(de)			;9f91   ; lee el byte que toca
	ex af,af'			;9f92   ; recupera el A guardado
	inc de			;9f93   ; DE al byte siguiente, que es el que toca
escribe_1:
	push bc			;9f94   ; guarda BC mientras llama a pinta_una_letra y linea_de_letras_siguiente
	ld a,(de)			;9f95   ; lee el byte que toca
	cp 020h		;9f96   ; 0x20?
	jr c,escribe_3		;9f98   ; si: adelante, a 0x9FAA: baja ocho puntos
	push hl			;9f9a   ; guarda HL mientras llama a pinta_una_letra
	push de			;9f9b   ; guarda DE mientras llama a pinta_una_letra
	call pinta_una_letra		;9f9c   ; ocho lineas y su color
	pop de			;9f9f   ; DE otra vez: baja ocho puntos
	pop hl			;9fa0   ; HL otra vez: baja ocho puntos
	call linea_de_letras_siguiente		;9fa1   ; baja ocho puntos
escribe_2:
	inc de			;9fa4   ; DE al byte siguiente, para la proxima
	pop bc			;9fa5   ; BC otra vez, como en 0x9F94
	dec c			;9fa6
	jr nz,escribe_1		;9fa7   ; no: atras, a 0x9F94
	ret			;9fa9   ; fin de escribe
escribe_3:
	ld b,a			;9faa
escribe_4:
	call linea_de_letras_siguiente		;9fab   ; baja ocho puntos
	djnz escribe_4		;9fae   ; repite desde 0x9FAB, B vueltas: baja ocho puntos
	jr escribe_2		;9fb0   ; atras, a 0x9FA4
linea_de_letras_siguiente:		; Baja ocho puntos
	push bc			;9fb2   ; guarda BC: hace falta para otra cosa
	ld bc,00040h		;9fb3   ; 64: para sumarlo
	add hl,bc			;9fb6   ; HL + 64: para sumarlo
	pop bc			;9fb7   ; BC otra vez, como en 0x9FB2
	ld a,l			;9fb8   ; 64: para sumarlo, byte bajo, a A
	and 0c0h		;9fb9   ; 64: para sumarlo, byte bajo: solo los bits de 0xC0
	ret nz			;9fbb   ; sale de linea_de_letras_siguiente si no es cero
	ld a,h			;9fbc   ; 64: para sumarlo, byte alto, a A
	and 007h		;9fbd   ; 64: para sumarlo, byte alto: solo los bits de 7
	ret nz			;9fbf   ; sale de linea_de_letras_siguiente si no es cero
	push bc			;9fc0   ; guarda BC: hace falta para otra cosa
	ld bc,0f808h		;9fc1   ; 2040 menos, al sumarlo
	add hl,bc			;9fc4   ; 64: para sumarlo + 2040 menos, al sumarlo
	pop bc			;9fc5   ; BC otra vez, como en 0x9FC0
	ret			;9fc6   ; fin de linea_de_letras_siguiente
espera_una_tecla:		; Hasta que haya alguna
	call hay_alguna_tecla		;9fc7   ; las nueve filas
	ret nz			;9fca   ; sale de espera_una_tecla si hay_alguna_tecla vuelve con NZ
	jr espera_una_tecla		;9fcb   ; hasta que haya alguna
espera_que_suelten:		; Hasta que no haya ninguna
	call hay_alguna_tecla		;9fcd   ; las nueve filas
	ret z			;9fd0   ; sale de espera_que_suelten si hay_alguna_tecla vuelve con Z
	jr espera_que_suelten		;9fd1   ; hasta que no haya ninguna
hay_alguna_tecla:		; Las nueve filas
	ld c,0f0h		;9fd3
hay_alguna_tecla_1:
	ld a,c			;9fd5
	out (0aah),a		;9fd6
	in a,(0a9h)		;9fd8
	cp 0ffh		;9fda   ; es 0xFF?
	ret nz			;9fdc   ; sale de hay_alguna_tecla si no es igual
	inc c			;9fdd
	ld a,0f9h		;9fde
	cp c			;9fe0
	ret z			;9fe1   ; sale de hay_alguna_tecla si es igual
	jr hay_alguna_tecla_1		;9fe2   ; atras, a 0x9FD5
redefine_las_teclas:		; Las seis
	call borra_la_pantalla		;9fe4   ; los colores a negro
	call olvida_las_teclas		;9fe7   ; ninguna usada
	ld hl,041a0h		;9fea
	ld de,0a0d5h		;9fed
	call escribe		;9ff0   ; un texto
	call pide_una_tecla		;9ff3   ; que no este usada
	ld a,0f1h		;9ff6
	ex af,af'			;9ff8   ; guarda A en el otro juego: que tecla ha sido
	ld a,(0a21fh)		;9ff9   ; que tecla ha sido
	ld hl,04460h		;9ffc
	cp 024h		;9fff   ; que tecla ha sido: 0x24?
	push af			;a001   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a002   ; si no es una letra
	pop af			;a005   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_1		;a006   ; si: adelante, a 0xA00B: un texto
	call pinta_una_letra		;a008   ; ocho lineas y su color
redefine_las_teclas_1:
	ld hl,041b0h		;a00b
	ld de,0a0dch		;a00e
	call escribe		;a011   ; un texto
	call pide_una_tecla		;a014   ; que no este usada
	ld a,0f1h		;a017
	ex af,af'			;a019   ; recupera el A guardado: que tecla ha sido
	ld a,(0a21fh)		;a01a   ; que tecla ha sido
	ld hl,04470h		;a01d
	cp 024h		;a020   ; que tecla ha sido: 0x24?
	push af			;a022   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a023   ; si no es una letra
	pop af			;a026   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_2		;a027   ; si: adelante, a 0xA02C: un texto
	call pinta_una_letra		;a029   ; ocho lineas y su color
redefine_las_teclas_2:
	ld hl,04980h		;a02c
	ld de,0a0e4h		;a02f
	call escribe		;a032   ; un texto
	call pide_una_tecla		;a035   ; que no este usada
	ld a,0f1h		;a038
	ex af,af'			;a03a   ; guarda A en el otro juego: que tecla ha sido
	ld a,(0a21fh)		;a03b   ; que tecla ha sido
	ld hl,04c40h		;a03e
	cp 024h		;a041   ; que tecla ha sido: 0x24?
	push af			;a043   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a044   ; si no es una letra
	pop af			;a047   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_3		;a048   ; si: adelante, a 0xA04D: un texto
	call pinta_una_letra		;a04a   ; ocho lineas y su color
redefine_las_teclas_3:
	ld hl,04990h		;a04d
	ld de,0a0ebh		;a050
	call escribe		;a053   ; un texto
	call pide_una_tecla		;a056   ; que no este usada
	ld a,0f1h		;a059
	ex af,af'			;a05b   ; recupera el A guardado: que tecla ha sido
	ld a,(0a21fh)		;a05c   ; que tecla ha sido
	ld hl,04c50h		;a05f
	cp 024h		;a062   ; que tecla ha sido: 0x24?
	push af			;a064   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a065   ; si no es una letra
	pop af			;a068   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_4		;a069   ; si: adelante, a 0xA06E: un texto
	call pinta_una_letra		;a06b   ; ocho lineas y su color
redefine_las_teclas_4:
	ld hl,049a0h		;a06e
	ld de,0a0f6h		;a071
	call escribe		;a074   ; un texto
	call pide_una_tecla		;a077   ; que no este usada
	ld a,0f1h		;a07a
	ex af,af'			;a07c   ; guarda A en el otro juego: que tecla ha sido
	ld a,(0a21fh)		;a07d   ; que tecla ha sido
	ld hl,04c60h		;a080
	cp 024h		;a083   ; que tecla ha sido: 0x24?
	push af			;a085   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a086   ; si no es una letra
	pop af			;a089   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_5		;a08a   ; si: adelante, a 0xA08F: las seis que se piden y las que no tienen
	call pinta_una_letra		;a08c   ; ocho lineas y su color
redefine_las_teclas_5:
	ld hl,049b0h		;a08f
	ld de,0a0ceh		;a092   ; las seis que se piden y las que no tienen letra
	call escribe		;a095   ; un texto
	call pide_una_tecla		;a098   ; que no este usada
	ld a,0f1h		;a09b
	ex af,af'			;a09d   ; recupera el A guardado: que tecla ha sido
	ld a,(0a21fh)		;a09e   ; que tecla ha sido
	ld hl,04c70h		;a0a1
	cp 024h		;a0a4   ; que tecla ha sido: 0x24?
	push af			;a0a6   ; guarda A y banderas mientras llama a nombre_de_la_tecla
	call c,nombre_de_la_tecla		;a0a7   ; si no es una letra
	pop af			;a0aa   ; A y banderas otra vez: ocho lineas y su color
	jr c,redefine_las_teclas_6		;a0ab   ; si: adelante, a 0xA0B0: hasta que no haya ninguna
	call pinta_una_letra		;a0ad   ; ocho lineas y su color
redefine_las_teclas_6:
	call espera_que_suelten		;a0b0   ; hasta que no haya ninguna
	call espera_una_tecla		;a0b3   ; hasta que haya alguna
	call borra_la_pantalla		;a0b6   ; los colores a negro
	jp escribe_el_menu		;a0b9   ; cuatro lineas
nombre_de_la_tecla:		; Si no es una letra
	ld d,000h		;a0bc   ; D a cero: solo cuenta E
	push hl			;a0be   ; guarda HL: el bucle lo gasta
	ld b,a			;a0bf
	ld hl,0a0ffh		;a0c0   ; 0xA0FF: a lo que se suma
nombre_de_la_tecla_1:
	ld e,(hl)			;a0c3   ; E, de 0xA0FF: a lo que se suma
	inc e			;a0c4   ; 0xA0FF: a lo que se suma + 1
	inc e			;a0c5   ; 0xA0FF: a lo que se suma + 1
	add hl,de			;a0c6   ; 0xA0FF: a lo que se suma + DE
	djnz nombre_de_la_tecla_1		;a0c7   ; repite desde 0xA0C3, B vueltas
	ex de,hl			;a0c9   ; HL pasa a DE, y al reves
	pop hl			;a0ca   ; HL otra vez, como en 0xA0BE
	jp escribe		;a0cb   ; un texto

; ----------------------------------------------------------------------
; DATOS nombres_de_teclas: Las seis que se piden y las que no tienen letra
;   0xa0ce..0xa183  (181 bytes)
DATA_nombres_de_teclas:
	defb 005h,042h,050h,041h,055h,053h,041h,005h,042h,046h,055h,045h,047h,04fh,006h,042h	; a0ce  .BPAUSA.BFUEGO.B
	defb 041h,052h,052h,049h,042h,041h,005h,042h,041h,042h,041h,04ah,04fh,009h,042h,049h	; a0de  ARRIBA.BABAJO.BI
	defb 05ah,051h,055h,049h,045h,052h,044h,041h,007h,042h,044h,045h,052h,045h,043h,048h	; a0ee  ZQUIERDA.BDERECH
	defb 041h,001h,001h,001h,005h,0f1h,053h,048h,049h,046h,054h,004h,0f1h,043h,054h,052h	; a0fe  A.....SHIFT..CTR
	defb 04ch,005h,0f1h,047h,052h,041h,050h,048h,004h,0f1h,043h,041h,050h,053h,001h,0f1h	; a10e  L..GRAPH..CAPS..
	defb 020h,003h,0f1h,046h,020h,031h,003h,0f1h,046h,020h,032h,003h,0f1h,046h,020h,033h	; a11e   ..F 1..F 2..F 3
	defb 003h,0f1h,046h,020h,034h,003h,0f1h,046h,020h,035h,006h,0f1h,045h,053h,043h,041h	; a12e  ..F 4..F 5..ESCA
	defb 050h,045h,003h,0f1h,054h,041h,042h,004h,0f1h,053h,054h,04fh,050h,002h,0f1h,042h	; a13e  PE..TAB..STOP..B
	defb 053h,006h,0f1h,053h,045h,04ch,045h,043h,054h,005h,0f1h,045h,04eh,054h,045h,052h	; a14e  S..SELECT..ENTER
	defb 007h,0f1h,045h,053h,050h,041h,043h,049h,04fh,004h,0f1h,048h,04fh,04dh,045h,003h	; a15e  ..ESPACIO..HOME.
	defb 0f1h,049h,04eh,053h,003h,0f1h,044h,045h,04ch,001h,0f1h,00dh,001h,0f1h,00dh,001h	; a16e  .INS..DEL.......
	defb 0f1h,00dh,001h,0f1h,00dh	; a17e

; ======================================================================
; CODIGO 0xa183..0xa1d5  (82 bytes)
; ======================================================================


olvida_las_teclas:		; Ninguna usada
	ld hl,09c87h		;a183   ; fila y bit de las seis
	ld (0a21dh),hl		;a186   ; guarda la tecla que se pide
	ld hl,0a1d5h		;a189   ; la letra de cada tecla
	ld b,048h		;a18c   ; 72 vueltas
olvida_las_teclas_1:
	res 7,(hl)		;a18e   ; quita el bit 7 de la letra de cada tecla
	inc hl			;a190   ; HL al byte siguiente de la letra de cada tecla
	djnz olvida_las_teclas_1		;a191   ; repite desde 0xA18E, 72 vueltas
	ret			;a193   ; fin de olvida_las_teclas
pide_una_tecla:		; Que no este usada
	ld hl,(0a21dh)		;a194   ; la tecla que se pide
	call espera_que_suelten		;a197   ; hasta que no haya ninguna
busca_tecla_pulsada:		; Recorre las nueve filas del teclado
	ld de,0f000h		;a19a
busca_tecla_pulsada_1:
	ld a,d			;a19d
	out (0aah),a		;a19e
	in a,(0a9h)		;a1a0
	ld b,008h		;a1a2   ; 8 vueltas
busca_tecla_pulsada_2:
	rrca			;a1a4   ; A: gira a la derecha
	jr nc,apunta_la_tecla		;a1a5   ; no: su fila y su bit
	inc e			;a1a7
	djnz busca_tecla_pulsada_2		;a1a8   ; repite desde 0xA1A4, 8 vueltas
	inc d			;a1aa
	ld a,d			;a1ab
	cp 0f9h		;a1ac   ; 0xF9?
	jr nz,busca_tecla_pulsada_1		;a1ae   ; no: atras, a 0xA19D: 8 vueltas
	jr busca_tecla_pulsada		;a1b0   ; recorre las nueve filas del teclado
apunta_la_tecla:		; Su fila y su bit
	ld a,000h		;a1b2   ; 0, para guardarloa donde apunta HL
	scf			;a1b4   ; acarreo: apunta_la_tecla dice que no
apunta_la_tecla_1:
	rra			;a1b5   ; 0, para guardarloa donde apunta HL: a la derecha: el bit 0 sale al acarreo
	djnz apunta_la_tecla_1		;a1b6   ; repite desde 0xA1B5, B vueltas
	ld (hl),d			;a1b8
	inc hl			;a1b9   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;a1ba   ; lo guarda donde apunta HL
	inc hl			;a1bb   ; HL al byte siguiente, para la proxima
	push hl			;a1bc   ; guarda HL: hace falta para otra cosa (la letra de cada tecla)
	ld d,000h		;a1bd   ; D a cero: solo cuenta E
	ld hl,0a1d5h		;a1bf   ; la letra de cada tecla
	add hl,de			;a1c2   ; la letra de cada tecla + DE
	ld a,(hl)			;a1c3   ; lee la letra de cada tecla
	bit 7,a		;a1c4   ; bit 7 de la letra de cada tecla?
	jr z,apunta_la_tecla_2		;a1c6   ; no: adelante, a 0xA1CB: que tecla ha sido
	pop hl			;a1c8   ; HL otra vez, como en 0xA1BC
	jr pide_una_tecla		;a1c9   ; que no este usada
apunta_la_tecla_2:
	ld (0a21fh),a		;a1cb   ; guarda que tecla ha sido
	set 7,(hl)		;a1ce   ; pone el bit 7 de la letra de cada tecla
	pop hl			;a1d0   ; saca HL, que se guardo antes de llegar aqui
	ld (0a21dh),hl		;a1d1   ; guarda la tecla que se pide
	ret			;a1d4   ; fin de apunta_la_tecla

; ----------------------------------------------------------------------
; DATOS letras_del_teclado: La letra de cada tecla; el bit 7 dice que ya esta
;   usada
;   0xa1d5..0xa21d  (72 bytes)
DATA_letras_del_teclado:
	defb 030h,031h,032h,033h,034h,035h,036h,037h,038h,039h,02dh,03dh,05ch,07bh,07dh,03bh	; a1d5  0123456789-=\{};
	defb 03ah,020h,02ch,02eh,02fh,05eh,041h,042h,043h,044h,045h,046h,047h,048h,049h,04ah	; a1e5  : ,./^ABCDEFGHIJ
	defb 04bh,04ch,04dh,04eh,04fh,050h,051h,052h,053h,054h,055h,056h,057h,058h,059h,05ah	; a1f5  KLMNOPQRSTUVWXYZ
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; a205  ................
	defb 011h,012h,013h,014h,015h,016h,017h,018h	; a215  ........

; ----------------------------------------------------------------------
; DATOS tecla_que_se_pide: Donde se guarda y cual ha sido
;   0xa21d..0xa220  (3 bytes)
DATA_tecla_que_se_pide:
	defb 000h,000h,000h	; a21d

; ======================================================================
; CODIGO 0xa220..0xa286  (102 bytes)
; ======================================================================


escribe_los_creditos:		; Once lineas
	call borra_la_pantalla		;a220   ; los colores a negro
	ld de,0a286h		;a223   ; creditos, falta de municion y el mapa del tesoro
	ld hl,04050h		;a226
	call escribe		;a229   ; un texto
	ld de,0a297h		;a22c
	ld hl,041e0h		;a22f
	call escribe		;a232   ; un texto
	ld de,0a2a5h		;a235
	ld hl,04078h		;a238
	call escribe		;a23b   ; un texto
	ld de,0a2b4h		;a23e
	ld hl,049c8h		;a241
	call escribe		;a244   ; un texto
	ld de,0a2c7h		;a247
	ld hl,04858h		;a24a
	call escribe		;a24d   ; un texto
	ld de,0a2d4h		;a250
	ld hl,049e8h		;a253
	call escribe		;a256   ; un texto
	ld de,0a2dfh		;a259
	ld hl,04ab8h		;a25c
	call escribe		;a25f   ; un texto
	ld de,0a2f4h		;a262
	ld hl,04b78h		;a265
	call escribe		;a268   ; un texto
	ld de,0a2e4h		;a26b
	ld hl,05280h		;a26e
	call escribe		;a271   ; un texto
	ld de,0a2f1h		;a274
	ld hl,05340h		;a277
	call escribe		;a27a   ; un texto
	ld de,0a2e9h		;a27d
	ld hl,05400h		;a280
	jp escribe		;a283   ; un texto

; ----------------------------------------------------------------------
; DATOS textos: Creditos, falta de municion y el mapa del tesoro
;   0xa286..0xa3ba  (308 bytes)
DATA_textos:
	defb 00fh,081h,050h,052h,04fh,047h,052h,041h,04dh,041h,044h,04fh,020h,050h,04fh,052h	; a286  ..PROGRAMADO POR
	defb 03ah,00ch,0f1h,043h,041h,052h,04ch,04fh,053h,020h,041h,052h,049h,041h,053h,00dh	; a296  :..CARLOS ARIAS.
	defb 081h,047h,052h,041h,046h,049h,043h,04fh,053h,020h,050h,04fh,052h,03ah,011h,0f1h	; a2a6  .GRAFICOS POR:..
	defb 052h,04fh,042h,045h,052h,054h,04fh,020h,050h,02eh,020h,041h,043h,045h,056h,045h	; a2b6  ROBERTO P. ACEVE
	defb 053h,00bh,081h,04dh,055h,053h,049h,043h,041h,020h,050h,04fh,052h,03ah,009h,0f1h	; a2c6  S..MUSICA POR:..
	defb 047h,04fh,04dh,049h,04eh,04fh,04ch,041h,053h,003h,041h,021h,022h,023h,003h,041h	; a2d6  GOMINOLAS.A!"#.A
	defb 026h,027h,028h,006h,0f1h,02fh,020h,031h,039h,038h,038h,001h,041h,029h,002h,041h	; a2e6  &'(../ 1988.A).A
	defb 024h,025h,000h,000h,05ch,081h,002h,054h,045h,020h,051h,055h,045h,044h,041h,053h	; a2f6  $%..\..TE QUEDAS
	defb 054h,045h,020h,053h,049h,04eh,020h,04dh,055h,04eh,049h,043h,049h,04fh,04eh,020h	; a306  TE SIN MUNICION 
	defb 050h,041h,052h,041h,004h,01fh,041h,042h,052h,049h,052h,020h,045h,04ch,020h,052h	; a316  PARA..ABRIR EL R
	defb 045h,053h,054h,04fh,020h,044h,045h,020h,04ch,04fh,053h,020h,043h,04fh,046h,052h	; a326  ESTO DE LOS COFR
	defb 045h,053h,005h,01fh,04ch,041h,020h,050h,052h,04fh,058h,049h,04dh,041h,020h,056h	; a336  ES..LA PROXIMA V
	defb 045h,05ah,020h,054h,045h,04eh,020h,04dh,041h,053h,020h,043h,055h,049h,044h,041h	; a346  EZ TEN MAS CUIDA
	defb 044h,04fh,00fh,071h,050h,055h,04ch,053h,041h,020h,055h,04eh,041h,020h,054h,045h	; a356  DO.qPULSA UNA TE
	defb 043h,04ch,041h,04fh,021h,002h,045h,04ch,020h,043h,04fh,044h,049h,043h,049h,041h	; a366  CLAO!.EL CODICIA
	defb 044h,04fh,020h,04dh,041h,050h,041h,020h,044h,045h,04ch,020h,054h,045h,053h,04fh	; a376  DO MAPA DEL TESO
	defb 052h,04fh,008h,01fh,045h,053h,054h,041h,020h,050h,04fh,052h,046h,049h,04eh,020h	; a386  RO..ESTA PORFIN 
	defb 045h,04eh,020h,054h,055h,020h,050h,04fh,044h,045h,052h,009h,01fh,020h,020h,020h	; a396  EN TU PODER..   
	defb 020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; a3a6                  
	defb 020h,020h,020h,020h	; a3b6

; ----------------------------------------------------------------------
; DATOS cuenta_de_la_fuerza: Una de cada ocho vueltas
;   0xa3ba..0xa3bb  (1 bytes)
DATA_cuenta_de_la_fuerza:
	defb 000h	; a3ba

; ======================================================================
; CODIGO 0xa3bb..0xa43f  (132 bytes)
; ======================================================================


mira_la_pausa:		; Y espera otra tecla
	ld hl,09c91h		;a3bb
	ld a,(hl)			;a3be   ; lee el byte que toca
	out (0aah),a		;a3bf
	in a,(0a9h)		;a3c1
	inc hl			;a3c3   ; HL al byte siguiente, que es el que toca
	and (hl)			;a3c4
	ret nz			;a3c5   ; sale de mira_la_pausa si no es cero
	call espera_que_suelten		;a3c6   ; hasta que no haya ninguna
	jp espera_una_tecla		;a3c9   ; hasta que haya alguna
interrupcion_de_la_partida:		; Si hay un efecto apuntado, lo pone
	di			;a3cc   ; sin interrupciones mientras: al VDP
	push af			;a3cd   ; guarda A y banderas mientras llama a manda_un_efecto
	in a,(099h)		;a3ce   ; al VDP
	and a			;a3d0   ; es cero? (al VDP)
	jp p,interrupcion_de_la_partida_2		;a3d1   ; no era la del reloj: vuelve sin hacer nada
	push ix		;a3d4   ; guarda IX mientras llama a manda_un_efecto
	push iy		;a3d6   ; guarda IY mientras llama a manda_un_efecto
	push hl			;a3d8   ; guarda HL mientras llama a manda_un_efecto
	push de			;a3d9   ; guarda DE mientras llama a manda_un_efecto
	push bc			;a3da   ; guarda BC mientras llama a manda_un_efecto
	exx			;a3db   ; cambia al otro juego de registros
	ex af,af'			;a3dc   ; guarda A en el otro juego
	push af			;a3dd   ; guarda A y banderas mientras llama a manda_un_efecto
	push hl			;a3de   ; guarda HL mientras llama a manda_un_efecto
	push de			;a3df   ; guarda DE mientras llama a manda_un_efecto
	push bc			;a3e0   ; guarda BC mientras llama a manda_un_efecto
	ld a,(0a43fh)		;a3e1   ; el efecto pedido
	cp 0ffh		;a3e4   ; es 0xFF? (el efecto pedido)
	jr z,interrupcion_de_la_partida_1		;a3e6   ; si: adelante, a 0xA3FC
	add a,a			;a3e8   ; x 2: el efecto pedido
	ld e,a			;a3e9   ; el efecto pedido + el efecto pedido, a E
	ld d,000h		;a3ea   ; D a cero: solo cuenta E
	ld hl,0a444h		;a3ec   ; donde esta cada uno de los ocho
	add hl,de			;a3ef   ; donde esta cada uno de los ocho + DE
	ld e,(hl)			;a3f0   ; E, byte bajo de donde esta cada uno de los ocho
	inc hl			;a3f1   ; HL al byte siguiente de donde esta cada uno de los ocho
	ld d,(hl)			;a3f2   ; D, byte alto de donde esta cada uno de los ocho
	ex de,hl			;a3f3   ; HL pasa a DE: donde esta cada uno de los ocho
	ld a,0ffh		;a3f4   ; 0xFF, para el efecto pedido
	ld (0a43fh),a		;a3f6   ; guarda el efecto pedido
	call manda_un_efecto		;a3f9   ; los registros del chip
interrupcion_de_la_partida_1:
	pop bc			;a3fc   ; BC otra vez, como en 0xA3E0
	pop de			;a3fd   ; DE otra vez, como en 0xA3DF
	pop hl			;a3fe   ; HL otra vez, como en 0xA3DE
	pop af			;a3ff   ; A y banderas otra vez, como en 0xA3DD
	ex af,af'			;a400   ; recupera el A guardado
	exx			;a401   ; vuelve a los de antes
	pop bc			;a402   ; BC otra vez, como en 0xA3DA
	pop de			;a403   ; DE otra vez, como en 0xA3D9
	pop hl			;a404   ; HL otra vez, como en 0xA3D8
	pop iy		;a405   ; IY otra vez, como en 0xA3D6
	pop ix		;a407   ; IX otra vez, como en 0xA3D4
interrupcion_de_la_partida_2:
	pop af			;a409   ; A y banderas otra vez, como en 0xA3CD
	ei			;a40a   ; vuelven las interrupciones, y con ellas la musica
	ret			;a40b   ; fin de interrupcion_de_la_partida
manda_un_efecto:		; Los registros del chip
	ld b,(hl)			;a40c
	inc hl			;a40d   ; HL al byte siguiente, que es el que toca
manda_un_efecto_1:
	push bc			;a40e   ; guarda BC: hace falta para otra cosa (elige el registro del PSG)
	ld a,(hl)			;a40f   ; lee el byte que toca
	inc hl			;a410   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;a411
	inc hl			;a412   ; HL al byte siguiente, para la proxima
	out (0a0h),a		;a413   ; elige el registro del PSG
	ld a,c			;a415
	out (0a1h),a		;a416   ; su valor
	pop bc			;a418   ; BC otra vez, como en 0xA40E
	djnz manda_un_efecto_1		;a419   ; repite desde 0xA40E, B vueltas
	ret			;a41b   ; fin de manda_un_efecto
empieza_la_musica:		; Las tres voces, y la interrupcion del menu
	di			;a41c   ; sin interrupciones mientras: la rutina
	ld a,0c3h		;a41d
	ld (00038h),a		;a41f
	ld hl,08400h		;a422   ; la rutina: la musica, cincuenta veces por segundo
	ld (00039h),hl		;a425
	ld de,08bf5h		;a428   ; la partitura, primera voz
	xor a			;a42b   ; A a cero, para borra la ficha de la voz A y le apunta
	call prepara_la_voz		;a42c   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,08ceah		;a42f   ; la partitura, segunda voz
	inc a			;a432
	call prepara_la_voz		;a433   ; borra la ficha de la voz A y le apunta la partitura DE
	ld de,08d03h		;a436   ; la partitura, tercera voz
	inc a			;a439
	call prepara_la_voz		;a43a   ; borra la ficha de la voz A y le apunta la partitura DE
	ei			;a43d   ; vuelven las interrupciones, y con ellas la musica
	ret			;a43e   ; fin de empieza_la_musica

; ----------------------------------------------------------------------
; DATOS efecto_pedido: Cual hay que poner; 255, ninguno
;   0xa43f..0xa444  (5 bytes)
DATA_efecto_pedido:
	defb 0ffh,03fh,0a4h,000h,001h	; a43f

; ----------------------------------------------------------------------
; DATOS efectos: Donde esta cada uno de los ocho
;   0xa444..0xa454  (16 bytes)
DATA_efectos:
	defb 054h,0a4h,0aah,0a4h,0b9h,0a4h,072h,0a4h,063h,0a4h,09dh,0a4h,081h,0a4h,08eh,0a4h	; a444  T.....r.c.......

; ----------------------------------------------------------------------
; DATOS registros_de_los_efectos: Cuantos, y cada registro del chip con su
;   valor
;   0xa454..0xa4c8  (116 bytes)
DATA_registros_de_los_efectos:
	defb 007h,004h,032h,005h,003h,00ah,010h,00bh,032h,00ch,003h,00dh,001h,007h,03bh,007h	; a454  ..2.....2.....;.
	defb 002h,04ah,003h,000h,009h,010h,00bh,000h,00ch,007h,00dh,001h,007h,03dh,007h,000h	; a464  .J...........=..
	defb 04ah,001h,002h,008h,010h,00bh,000h,00ch,005h,00dh,001h,007h,03eh,006h,006h,01eh	; a474  J...........>...
	defb 009h,010h,00bh,0ffh,00ch,005h,00dh,001h,007h,02fh,007h,004h,000h,005h,00fh,00ah	; a484  ........./......
	defb 010h,00bh,000h,00ch,032h,00dh,001h,007h,03bh,006h,006h,00ah,009h,010h,00bh,000h	; a494  ....2...;.......
	defb 00ch,01eh,00dh,001h,007h,02fh,007h,000h,000h,001h,007h,008h,010h,00bh,000h,00ch	; a4a4  ...../..........
	defb 01eh,00dh,001h,007h,03eh,007h,000h,000h,001h,00ah,008h,010h,00bh,000h,00ch,01eh	; a4b4  ....>...........
	defb 00dh,001h,007h,03eh	; a4c4

; ======================================================================
; CODIGO 0xa4c8..0xa584  (188 bytes)
; ======================================================================


ensenia_la_isla_del_tesoro:		; A pantalla completa
	di			;a4c8   ; sin interrupciones mientras: HL, la direccion de la VRAM
	ld hl,00000h		;a4c9
	call apunta_para_escribir		;a4cc   ; HL, la direccion de la VRAM
	ld hl,064f0h		;a4cf
	ld bc,01800h		;a4d2
	call a_la_vram		;a4d5   ; BC bytes de HL
	ld hl,02000h		;a4d8
	call apunta_para_escribir		;a4db   ; HL, la direccion de la VRAM
	ld hl,07cf0h		;a4de
	ld bc,00300h		;a4e1
	jp colores_a_la_vram		;a4e4   ; ocho veces cada uno
a_la_vram:		; BC bytes de HL
	ld a,(hl)			;a4e7   ; lee el byte que toca: a la VRAM
	out (098h),a		;a4e8   ; a la VRAM
	inc hl			;a4ea   ; HL al byte siguiente, para la proxima
	dec bc			;a4eb   ; BC, una vuelta menos
	ld a,b			;a4ec   ; queda algo en BC?
	or c			;a4ed   ; cero si los dos bytes de BC lo son
	jr nz,a_la_vram		;a4ee   ; no: BC bytes de HL
	ret			;a4f0   ; fin de a_la_vram
colores_a_la_vram:		; Ocho veces cada uno
	push bc			;a4f1   ; guarda BC: el bucle lo gasta
	ld b,008h		;a4f2   ; 8 vueltas
colores_a_la_vram_1:
	ld a,(hl)			;a4f4   ; lee el byte que toca: a la VRAM
	out (098h),a		;a4f5   ; a la VRAM
	djnz colores_a_la_vram_1		;a4f7   ; repite desde 0xA4F4, 8 vueltas: a la VRAM
	inc hl			;a4f9   ; HL al byte siguiente, para la proxima
	pop bc			;a4fa   ; BC otra vez, como en 0xA4F1
	dec bc			;a4fb   ; BC, una vuelta menos
	ld a,b			;a4fc   ; queda algo en BC?
	or c			;a4fd   ; cero si los dos bytes de BC lo son
	jr nz,colores_a_la_vram		;a4fe   ; no: ocho veces cada uno
	ret			;a500   ; fin de colores_a_la_vram
apunta_para_escribir:		; HL, la direccion de la VRAM
	push af			;a501   ; guarda A y banderas: hace falta para otra cosa (al VDP)
	in a,(099h)		;a502   ; al VDP
	ld a,l			;a504
	out (099h),a		;a505   ; al VDP
	ld a,h			;a507
	and 07fh		;a508   ; A: solo los bits de 0x7F
	or 040h		;a50a   ; bit 6: es para escribir
	out (099h),a		;a50c   ; al VDP
	pop af			;a50e   ; A y banderas otra vez, como en 0xA501
	ret			;a50f   ; fin de apunta_para_escribir
apunta_para_leer:		; HL, la direccion de la VRAM
	in a,(099h)		;a510   ; al VDP
	ld a,l			;a512
	out (099h),a		;a513   ; al VDP
	ld a,h			;a515
	and 03fh		;a516   ; solo 14 bits de direccion
	out (099h),a		;a518   ; al VDP
	ret			;a51a   ; fin de apunta_para_leer
guarda_la_pantalla:		; De la VRAM a la memoria
	call apunta_para_leer		;a51b   ; HL, la direccion de la VRAM
guarda_la_pantalla_1:
	in a,(098h)		;a51e   ; a la VRAM
	ld (de),a			;a520   ; lo guarda donde apunta DE: a la VRAM
	inc de			;a521   ; DE al byte siguiente, para la proxima
	dec bc			;a522   ; BC, una vuelta menos
	ld a,b			;a523   ; queda algo en BC?
	or c			;a524   ; cero si los dos bytes de BC lo son
	jr nz,guarda_la_pantalla_1		;a525   ; no: atras, a 0xA51E: a la VRAM
	ret			;a527   ; fin de guarda_la_pantalla
repon_la_pantalla:		; De la memoria a la VRAM
	ex de,hl			;a528   ; HL pasa a DE, y al reves
	call apunta_para_escribir		;a529   ; HL, la direccion de la VRAM
	ex de,hl			;a52c   ; HL pasa a DE: HL, la direccion de la VRAM
repon_la_pantalla_1:
	ld a,(hl)			;a52d   ; lee el byte que toca: a la VRAM
	out (098h),a		;a52e   ; a la VRAM
	inc hl			;a530   ; HL al byte siguiente, para la proxima
	dec bc			;a531   ; BC, una vuelta menos
	ld a,b			;a532   ; queda algo en BC?
	or c			;a533   ; cero si los dos bytes de BC lo son
	jr nz,repon_la_pantalla_1		;a534   ; no: atras, a 0xA52D: a la VRAM
	ret			;a536   ; fin de repon_la_pantalla
llena_la_vram:		; BC veces E
	call apunta_para_escribir		;a537   ; HL, la direccion de la VRAM
	ex (sp),hl			;a53a   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a53b   ; tiempo muerto: el VDP no va mas deprisa
llena_la_vram_1:
	ld a,e			;a53c
	out (098h),a		;a53d   ; a la VRAM
	dec bc			;a53f   ; BC, una vuelta menos
	ld a,b			;a540   ; queda algo en BC?
	or c			;a541   ; cero si los dos bytes de BC lo son
	jr nz,llena_la_vram_1		;a542   ; no: atras, a 0xA53C: a la VRAM
	ret			;a544   ; fin de llena_la_vram
negro_sobre_blanco:		; Los tres tercios de la ventana: por eso no hay color
	ld hl,02000h		;a545
	ld bc,00600h		;a548
	ld e,01fh		;a54b
	push bc			;a54d   ; guarda BC mientras llama a llena_la_vram
	call llena_la_vram		;a54e   ; BC veces E
	pop bc			;a551   ; BC otra vez: BC veces E
	ld hl,02800h		;a552
	push bc			;a555   ; guarda BC mientras llama a llena_la_vram
	call llena_la_vram		;a556   ; BC veces E
	pop bc			;a559   ; BC otra vez, como en 0xA555
	ld hl,03000h		;a55a
	jp llena_la_vram		;a55d   ; BC veces E
prepara_la_pantalla:		; Registros, puntos, colores y casillas
	call pon_los_registros		;a560   ; los ocho del VDP
	call borra_los_puntos		;a563   ; A cero
	call casillas_en_orden		;a566   ; por columnas dentro de cada tercio
	ld b,0f1h		;a569
	call llena_los_colores		;a56b   ; con el valor B
	jp enciende_la_pantalla		;a56e   ; registro 1
pon_los_registros:		; Los ocho del VDP
	ld c,099h		;a571
	ld hl,0a584h		;a573   ; del 7 al 0
	ld b,008h		;a576
pon_los_registros_1:
	outi		;a578
	ld a,b			;a57a
	or 080h		;a57b   ; A, con los bits de 0x80 puestos
	out (c),a		;a57d
	and 07fh		;a57f   ; A: solo los bits de 0x7F
	jr nz,pon_los_registros_1		;a581   ; no: atras, a 0xA578
	ret			;a583   ; fin de pon_los_registros

; ----------------------------------------------------------------------
; DATOS registros_del_vdp: Del 7 al 0
;   0xa584..0xa58c  (8 bytes)
DATA_registros_del_vdp:
	defb 001h,007h,036h,003h,0ffh,006h,080h,002h	; a584  ..6.....

; ======================================================================
; CODIGO 0xa58c..0xa687  (251 bytes)
; ======================================================================


borra_los_puntos:		; A cero
	ld hl,00000h		;a58c
	ld de,04000h		;a58f
	ld b,000h		;a592   ; 0 vueltas
	jr llena_los_colores_1		;a594   ; adelante, a 0xA59E: HL, la direccion de la VRAM
llena_los_colores:		; Con el valor B
	ld hl,02000h		;a596
	ld de,01800h		;a599
	ld b,011h		;a59c   ; 17 vueltas
llena_los_colores_1:
	call apunta_para_escribir		;a59e   ; HL, la direccion de la VRAM
	ld c,098h		;a5a1
llena_los_colores_2:
	out (c),b		;a5a3
	dec de			;a5a5   ; DE, una vuelta menos
	ld a,d			;a5a6   ; queda algo en DE?
	or e			;a5a7   ; cero si los dos bytes de DE lo son
	jr nz,llena_los_colores_2		;a5a8   ; no: atras, a 0xA5A3
	ret			;a5aa   ; fin de llena_los_colores
casillas_en_orden:		; Por columnas dentro de cada tercio
	ld hl,01800h		;a5ab
	call apunta_para_escribir		;a5ae   ; HL, la direccion de la VRAM
	ld a,098h		;a5b1
	ld b,003h		;a5b3   ; 3 vueltas
casillas_en_orden_1:
	xor a			;a5b5   ; A a cero, y sin acarreo
casillas_en_orden_2:
	out (c),a		;a5b6
	add a,008h		;a5b8   ; A + 8
	jr nc,casillas_en_orden_2		;a5ba   ; no: atras, a 0xA5B6
	inc a			;a5bc
	cp 008h		;a5bd   ; 8?
	jr nz,casillas_en_orden_2		;a5bf   ; no: atras, a 0xA5B6
	djnz casillas_en_orden_1		;a5c1   ; repite desde 0xA5B5, 3 vueltas
	ret			;a5c3   ; fin de casillas_en_orden
enciende_la_pantalla:		; Registro 1
	ld c,099h		;a5c4
	ld b,0e2h		;a5c6   ; 226 vueltas
	out (c),b		;a5c8
	ld b,081h		;a5ca   ; 129 vueltas
	out (c),b		;a5cc
	ret			;a5ce   ; fin de enciende_la_pantalla
suelto_lee_un_bloque:		; Otra copia de la rutina de leer la cinta; nadie la llama
	ld hl,suelto_fin_de_lectura		;a5cf   ; la rutina: apaga el motor
	push hl			;a5d2   ; guarda HL: se saca mas adelante, en otra parte
	push af			;a5d3   ; guarda A y banderas: hace falta para otra cosa (elige el registro del PSG)
	ld a,008h		;a5d4
	out (0abh),a		;a5d6
	ld a,00eh		;a5d8
	out (0a0h),a		;a5da   ; elige el registro del PSG
	pop af			;a5dc   ; A y banderas otra vez, como en 0xA5D3
	inc d			;a5dd
	ex af,af'			;a5de   ; guarda A en el otro juego
	dec d			;a5df
	di			;a5e0   ; sin interrupciones: va a usar la pila o el VDP
	ld a,005h		;a5e1
	ld c,a			;a5e3
	cp a			;a5e4
suelto_lee_un_bloque_1:
	call suelto_lee_un_bloque_12		;a5e5   ; adelante, a 0xA655
	jr nc,suelto_lee_un_bloque_1		;a5e8   ; no: atras, a 0xA5E5
	ld hl,00415h		;a5ea
suelto_lee_un_bloque_2:
	djnz suelto_lee_un_bloque_2		;a5ed   ; repite desde 0xA5ED, B vueltas
	dec hl			;a5ef   ; HL, al byte de antes
	ld a,h			;a5f0   ; queda algo en HL?
	or l			;a5f1   ; cero si los dos bytes de HL lo son
	jr nz,suelto_lee_un_bloque_2		;a5f2   ; no: atras, a 0xA5ED
	call suelto_lee_un_bloque_11		;a5f4   ; adelante, a 0xA651
	jr nc,suelto_lee_un_bloque_1		;a5f7   ; no: atras, a 0xA5E5
suelto_lee_un_bloque_3:
	ld b,09ch		;a5f9
	call suelto_lee_un_bloque_11		;a5fb   ; adelante, a 0xA651
	jr nc,suelto_lee_un_bloque_1		;a5fe   ; no: atras, a 0xA5E5
	ld a,0c6h		;a600
	cp b			;a602
	jr nc,suelto_lee_un_bloque_1		;a603   ; no: atras, a 0xA5E5
	inc h			;a605
	jr nz,suelto_lee_un_bloque_3		;a606   ; no: atras, a 0xA5F9
suelto_lee_un_bloque_4:
	ld b,0c9h		;a608
	call suelto_lee_un_bloque_12		;a60a   ; adelante, a 0xA655
	jr nc,suelto_lee_un_bloque_1		;a60d   ; no: atras, a 0xA5E5
	ld a,b			;a60f
	cp 0d4h		;a610   ; 0xD4?
	jr nc,suelto_lee_un_bloque_4		;a612   ; no: atras, a 0xA608
	call suelto_lee_un_bloque_12		;a614   ; adelante, a 0xA655
	ret nc			;a617   ; sale de suelto_lee_un_bloque si la llamada vuelve con NC
	ld h,000h		;a618
	ld b,0b0h		;a61a
	jr suelto_lee_un_bloque_9		;a61c   ; adelante, a 0xA636
suelto_lee_un_bloque_5:
	ex af,af'			;a61e   ; recupera el A guardado: que enemigo es, o los pasos de su caida
	jr nz,suelto_lee_un_bloque_6		;a61f   ; no: adelante, a 0xA626
	ld (ix+000h),l		;a621   ; guarda que enemigo es, o los pasos de su caida
	jr suelto_lee_un_bloque_7		;a624   ; adelante, a 0xA630
suelto_lee_un_bloque_6:
	rr c		;a626   ; C: a la derecha, con el acarreo
	xor l			;a628
	ret nz			;a629   ; sale de suelto_lee_un_bloque si no es cero
	ld a,c			;a62a
	rla			;a62b   ; A: a la izquierda, con el acarreo
	ld c,a			;a62c
	inc de			;a62d   ; DE al byte siguiente, para la proxima
	jr suelto_lee_un_bloque_8		;a62e   ; adelante, a 0xA632
suelto_lee_un_bloque_7:
	inc ix		;a630   ; IX al byte siguiente
suelto_lee_un_bloque_8:
	dec de			;a632   ; DE, al byte de antes
	ex af,af'			;a633   ; guarda A en el otro juego
	ld b,0b2h		;a634
suelto_lee_un_bloque_9:
	ld l,001h		;a636
suelto_lee_un_bloque_10:
	call suelto_lee_un_bloque_11		;a638   ; adelante, a 0xA651
	ret nc			;a63b   ; sale de suelto_lee_un_bloque si la llamada vuelve con NC
	ld a,0cbh		;a63c
	cp b			;a63e
	rl l		;a63f   ; L: a la izquierda, con el acarreo
	ld b,0b0h		;a641
	jp nc,suelto_lee_un_bloque_10		;a643   ; no: atras, a 0xA638
	ld a,h			;a646
	xor l			;a647
	ld h,a			;a648
	ld a,d			;a649   ; DE es cero?
	or e			;a64a   ; cero si los dos bytes de DE lo son
	jr nz,suelto_lee_un_bloque_5		;a64b   ; no: atras, a 0xA61E: que enemigo es, o los pasos de su caida
	ld a,h			;a64d
	cp 001h		;a64e   ; 1?
	ret			;a650   ; sale con las banderas de esa comparacion de suelto_lee_un_bloque
suelto_lee_un_bloque_11:
	call suelto_lee_un_bloque_12		;a651   ; adelante, a 0xA655
	ret nc			;a654   ; sale de suelto_lee_un_bloque si la llamada vuelve con NC
suelto_lee_un_bloque_12:
	ld a,016h		;a655
suelto_lee_un_bloque_13:
	dec a			;a657
	jr nz,suelto_lee_un_bloque_13		;a658   ; no: atras, a 0xA657
	and a			;a65a   ; mira si A es cero
suelto_lee_un_bloque_14:
	inc b			;a65b
	nop			;a65c
	ret z			;a65d   ; sale de suelto_lee_un_bloque si es cero
	ld a,000h		;a65e
	in a,(0a2h)		;a660
	cpl			;a662
	xor c			;a663
	and 080h		;a664   ; A: solo los bits de 0x80
	jp z,suelto_lee_un_bloque_14		;a666   ; si: atras, a 0xA65B
	ld a,c			;a669
	cpl			;a66a
	ld c,a			;a66b
	ld a,r		;a66c   ; un numero al azar: el registro R
	and 00fh		;a66e   ; un numero al azar: solo los bits de 0x0F
	out (099h),a		;a670   ; al VDP
	ld a,057h		;a672
	out (099h),a		;a674   ; al VDP
	scf			;a676   ; acarreo: suelto_lee_un_bloque dice que no
	ret			;a677   ; sale con acarreo de suelto_lee_un_bloque
suelto_fin_de_lectura:		; Apaga el motor
	ld e,013h		;a678
	ld a,009h		;a67a
	out (0abh),a		;a67c
	ld a,001h		;a67e
	out (099h),a		;a680   ; al VDP
	ld a,057h		;a682
	out (099h),a		;a684   ; al VDP
	ret			;a686   ; fin de suelto_fin_de_lectura

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_objetos: De nueve clases: donde esta, ancho y alto
;   0xa687..0xa6ab  (36 bytes)
DATA_dibujos_de_los_objetos:
	defb 0f0h,05dh,002h,010h,0f0h,05ah,002h,010h,070h,05ch,002h,010h,030h,05eh,002h,010h	; a687  .]...Z..p\..0^..
	defb 030h,05eh,002h,010h,0e0h,059h,002h,010h,08eh,0bfh,001h,010h,02eh,0d3h,002h,010h	; a697  0^...Y..........
	defb 06eh,0d3h,003h,018h	; a6a7

; ======================================================================
; CODIGO 0xa6ab..0xabde  (1331 bytes)
; ======================================================================


abre_la_ventana:		; Al cambiar de zona, desde el pirata hacia fuera
	call prepara_la_ventana		;a6ab   ; los limites, alrededor del pirata
un_poco_mas_abierta:		; Cambia sus propios limites
	ld a,(08e4eh)		;a6ae   ; lo que falta por abrir la ventana
	dec a			;a6b1   ; lo que falta por abrir la ventana - 1
	ld (08e4eh),a		;a6b2   ; guarda lo que falta por abrir la ventana
	ret z			;a6b5   ; sale de un_poco_mas_abierta si es cero: lo que falta por abrir la ventana
	call monta_lo_que_se_ve		;a6b6   ; como monta_la_ventana, pero recortado
	call pinta_al_pirata		;a6b9   ; segun hacia donde mira y su paso
	call ensenia_la_ventana		;a6bc   ; los tres tercios del bufer, a la VRAM
	ld a,(0a7d7h)		;a6bf   ; el limite de arriba de la ventana que se abre
	sub 008h		;a6c2   ; el limite de arriba de la ventana que se abre - 8
	ld (0a7d7h),a		;a6c4   ; guarda el limite de arriba de la ventana que se abre
	ld (loseta_recortada_del_reves_1+1),a		;a6c7   ; lo escribe dentro de la instruccion de 0xA887
	ld a,(0a7dbh)		;a6ca   ; el limite de abajo de la ventana que se abre
	add a,008h		;a6cd   ; el limite de abajo de la ventana que se abre + 8
	ld (0a7dbh),a		;a6cf   ; guarda el limite de abajo de la ventana que se abre
	ld (0a88ch),a		;a6d2   ; guarda el limite de abajo, para las del reves
	ld a,(loseta_recortada_2+1)		;a6d5
	dec a			;a6d8
	ld (loseta_recortada_2+1),a		;a6d9   ; lo escribe dentro de la instruccion de 0xA7E7
	ld (loseta_recortada_del_reves_2+1),a		;a6dc   ; lo escribe dentro de la instruccion de 0xA896
	ld a,(0a7ech)		;a6df   ; el limite derecho de la ventana que se abre
	inc a			;a6e2   ; el limite derecho de la ventana que se abre + 1
	ld (0a7ech),a		;a6e3   ; guarda el limite derecho de la ventana que se abre
	ld (0a89bh),a		;a6e6   ; guarda el limite derecho, para las del reves
	ld a,(loseta_recortada_8+1)		;a6e9
	dec a			;a6ec
	ld (loseta_recortada_8+1),a		;a6ed   ; lo escribe dentro de la instruccion de 0xA82C
	ld (loseta_recortada_del_reves_8+1),a		;a6f0   ; lo escribe dentro de la instruccion de 0xA8E0
	ld a,(0a831h)		;a6f3   ; el limite de abajo, en colores
	inc a			;a6f6   ; el limite de abajo, en colores + 1
	ld (0a831h),a		;a6f7   ; guarda el limite de abajo, en colores
	ld (0a8e5h),a		;a6fa   ; guarda el limite de abajo, en colores y del reves
	ld a,(loseta_recortada_9+1)		;a6fd
	dec a			;a700
	ld (loseta_recortada_9+1),a		;a701   ; lo escribe dentro de la instruccion de 0xA83B
	ld (loseta_recortada_del_reves_9+1),a		;a704   ; lo escribe dentro de la instruccion de 0xA8EF
	ld a,(0a840h)		;a707   ; el limite derecho, en colores
	inc a			;a70a   ; el limite derecho, en colores + 1
	ld (0a840h),a		;a70b   ; guarda el limite derecho, en colores
	ld (0a8f4h),a		;a70e   ; guarda el limite derecho, en colores y del reves
	jr un_poco_mas_abierta		;a711   ; cambia sus propios limites
prepara_la_ventana:		; Los limites, alrededor del pirata
	ld a,(08e43h)		;a713   ; el cuarto de loseta, a lo alto
	ld b,a			;a716   ; el cuarto de loseta, a lo alto, a B
	rlca			;a717   ; los bits altos, abajo: el cuarto de loseta, a lo alto
	rlca			;a718   ; los bits altos, abajo: el cuarto de loseta, a lo alto
	rlca			;a719   ; los bits altos, abajo: el cuarto de loseta, a lo alto
	ld c,a			;a71a   ; el cuarto de loseta, a lo alto, a C
	ld a,058h		;a71b   ; 0x58, para el limite de arriba de la ventana que se abre
	add a,c			;a71d   ; 0x58 + el cuarto de loseta, a lo alto
	ld (0a7d7h),a		;a71e   ; guarda el limite de arriba de la ventana que se abre
	ld (loseta_recortada_del_reves_1+1),a		;a721   ; lo escribe dentro de la instruccion de 0xA887
	ld a,068h		;a724   ; 0x68, para el limite de abajo de la ventana que se abre
	add a,c			;a726   ; 0x68 + el cuarto de loseta, a lo alto
	ld (0a7dbh),a		;a727   ; guarda el limite de abajo de la ventana que se abre
	ld (0a88ch),a		;a72a   ; guarda el limite de abajo, para las del reves
	ld a,00bh		;a72d   ; 0x0B, para lo escribe dentro de la instruccion de 0xA82C
	add a,b			;a72f   ; 0x0B + el cuarto de loseta, a lo alto
	ld (loseta_recortada_8+1),a		;a730   ; lo escribe dentro de la instruccion de 0xA82C
	ld (loseta_recortada_del_reves_8+1),a		;a733   ; lo escribe dentro de la instruccion de 0xA8E0
	ld a,00dh		;a736   ; 0x0D, para el limite de abajo, en colores
	add a,b			;a738   ; 0x0D + el cuarto de loseta, a lo alto
	ld (0a831h),a		;a739   ; guarda el limite de abajo, en colores
	ld (0a8e5h),a		;a73c   ; guarda el limite de abajo, en colores y del reves
	ld a,(08e42h)		;a73f   ; el cuarto de loseta, de lado
	ld c,a			;a742   ; el cuarto de loseta, de lado, a C
	ld a,00bh		;a743   ; 0x0B, para lo escribe dentro de la instruccion de 0xA7E7
	add a,c			;a745   ; 0x0B + el cuarto de loseta, de lado
	ld (loseta_recortada_2+1),a		;a746   ; lo escribe dentro de la instruccion de 0xA7E7
	ld (loseta_recortada_9+1),a		;a749   ; lo escribe dentro de la instruccion de 0xA83B
	ld (loseta_recortada_del_reves_2+1),a		;a74c   ; lo escribe dentro de la instruccion de 0xA896
	ld (loseta_recortada_del_reves_9+1),a		;a74f   ; lo escribe dentro de la instruccion de 0xA8EF
	ld a,00dh		;a752   ; 0x0D, para el limite derecho de la ventana que se abre
	add a,c			;a754   ; 0x0D + el cuarto de loseta, de lado
	ld (0a7ech),a		;a755   ; guarda el limite derecho de la ventana que se abre
	ld (0a840h),a		;a758   ; guarda el limite derecho, en colores
	ld (0a89bh),a		;a75b   ; guarda el limite derecho, para las del reves
	ld (0a8f4h),a		;a75e   ; guarda el limite derecho, en colores y del reves
	ld a,00dh		;a761   ; 0x0D, para lo que falta por abrir la ventana
	ld (08e4eh),a		;a763   ; guarda lo que falta por abrir la ventana
	ret			;a766   ; fin de prepara_la_ventana
monta_lo_que_se_ve:		; Como monta_la_ventana, pero recortado
	xor a			;a767   ; A a cero, para la linea que se monta
	ld (08e4fh),a		;a768   ; guarda la linea que se monta
	ld (08e50h),a		;a76b   ; guarda la columna que se monta
	exx			;a76e   ; cambia al otro juego de registros: donde empieza la ventana en el plano
	ld de,01c68h		;a76f
	exx			;a772   ; vuelve a los de antes: donde empieza la ventana en el plano
	ld de,003e8h		;a773
	ld hl,(08e45h)		;a776   ; donde empieza la ventana en el plano
	ld c,007h		;a779
monta_lo_que_se_ve_1:
	ld b,007h		;a77b   ; 7 vueltas
monta_lo_que_se_ve_2:
	push bc			;a77d   ; guarda BC mientras llama a donde_esta_la_loseta y loseta_recortada
	ld a,(hl)			;a77e   ; lee donde empieza la ventana en el plano
	ld (08e36h),a		;a77f   ; guarda los colores que da el plano
	inc hl			;a782   ; HL al byte siguiente de donde empieza la ventana en el plano
	ld a,(hl)			;a783   ; lee donde empieza la ventana en el plano
	ex af,af'			;a784   ; guarda A en el otro juego: HL = 0x2328 mas 144 por A
	push hl			;a785   ; guarda HL mientras llama a donde_esta_la_loseta y loseta_recortada
	call donde_esta_la_loseta		;a786   ; HL = 0x2328 mas 144 por A
	ex af,af'			;a789   ; recupera el A guardado: dentro de los limites
	call loseta_recortada		;a78a   ; dentro de los limites
	ld a,(08e4fh)		;a78d   ; la linea que se monta
	sub 020h		;a790   ; la linea que se monta - 0x20
	ld (08e4fh),a		;a792   ; guarda la linea que se monta
	ld a,(08e50h)		;a795   ; la columna que se monta
	add a,004h		;a798   ; la columna que se monta + 4
	ld (08e50h),a		;a79a   ; guarda la columna que se monta
	pop hl			;a79d   ; HL otra vez, como en 0xA785
	inc hl			;a79e   ; HL al byte siguiente, para la proxima
	pop bc			;a79f   ; BC otra vez, como en 0xA77D
	djnz monta_lo_que_se_ve_2		;a7a0   ; repite desde 0xA77D, 7 vueltas: los colores que da el plano
	exx			;a7a2   ; cambia al otro juego de registros
	ld hl,00054h		;a7a3   ; 0x0054: a lo que se suma
	add hl,de			;a7a6   ; 0x0054: a lo que se suma + DE
	ex de,hl			;a7a7   ; HL pasa a DE, y al reves
	exx			;a7a8   ; vuelve a los de antes: la columna que se monta
	xor a			;a7a9   ; A a cero, para la columna que se monta
	ld (08e50h),a		;a7aa   ; guarda la columna que se monta
	ld a,(08e4fh)		;a7ad   ; la linea que se monta
	add a,020h		;a7b0   ; la linea que se monta + 0x20
	ld (08e4fh),a		;a7b2   ; guarda la linea que se monta
	push hl			;a7b5   ; guarda HL: hace falta para otra cosa (el ancho del plano)
	ld hl,00364h		;a7b6   ; 0x0364: a lo que se suma
	add hl,de			;a7b9   ; 0x0364: a lo que se suma + 0x0054: a lo que se suma
	ex de,hl			;a7ba   ; HL pasa a DE, y al reves
	pop hl			;a7bb   ; HL otra vez: el ancho del plano
	ld a,(08e44h)		;a7bc   ; el ancho del plano
	sub 007h		;a7bf   ; el ancho del plano - 7
	add a,a			;a7c1   ; el ancho del plano + el ancho del plano
	add a,l			;a7c2   ; el ancho del plano + el ancho del plano + L
	ld l,a			;a7c3
	ld a,h			;a7c4
	adc a,000h		;a7c5   ; A + 0, con el acarreo
	ld h,a			;a7c7
	dec c			;a7c8
	jr nz,monta_lo_que_se_ve_1		;a7c9   ; no: atras, a 0xA77B: 7 vueltas
	ret			;a7cb   ; fin de monta_lo_que_se_ve
loseta_recortada:		; Dentro de los limites
	ld b,020h		;a7cc   ; 32 vueltas
	bit 7,a		;a7ce   ; bit 7 de A?
	jp nz,loseta_recortada_del_reves		;a7d0   ; si: dentro de los limites
loseta_recortada_1:
	ld a,(08e4fh)		;a7d3   ; la linea que se monta
	cp 000h		;a7d6   ; el numero se escribe aqui desde 0xA6C4 y 0xA71E: el limite de arriba de la ventana que se abre
	jr c,loseta_recortada_5		;a7d8   ; si: adelante, a 0xA801: la linea que se monta
	cp 000h		;a7da   ; el numero se escribe aqui desde 0xA6CF y 0xA727: el limite de abajo de la ventana que se abre
	jr nc,loseta_recortada_5		;a7dc   ; no: adelante, a 0xA801: la linea que se monta
	inc a			;a7de   ; la linea que se monta + 1
	ld (08e4fh),a		;a7df   ; guarda la linea que se monta
	ld c,008h		;a7e2
	ld a,(08e50h)		;a7e4   ; la columna que se monta
loseta_recortada_2:
	cp 000h		;a7e7   ; el numero se escribe aqui desde 0xA6D9 y 0xA746: el limite de abajo, para las del reves
	jr c,loseta_recortada_6		;a7e9   ; si: adelante, a 0xA819
	cp 000h		;a7eb   ; el numero se escribe aqui desde 0xA6E3 y 0xA755: el limite derecho de la ventana que se abre
	jr nc,loseta_recortada_6		;a7ed   ; no: adelante, a 0xA819
	inc a			;a7ef   ; la columna que se monta + 1
	ldi		;a7f0   ; copia un byte
loseta_recortada_3:
	dec c			;a7f2
	jr nz,loseta_recortada_2		;a7f3   ; no: atras, a 0xA7E7
	push hl			;a7f5   ; guarda HL: hace falta para otra cosa
	ld hl,00018h		;a7f6   ; 0x0018: a lo que se suma
	add hl,de			;a7f9   ; 0x0018: a lo que se suma + DE
	ex de,hl			;a7fa   ; HL pasa a DE, y al reves
	pop hl			;a7fb   ; HL otra vez, como en 0xA7F5
loseta_recortada_4:
	djnz loseta_recortada_1		;a7fc   ; repite desde 0xA7D3, 32 vueltas: la linea que se monta
	jp loseta_recortada_7		;a7fe   ; adelante, a 0xA81F: la linea que se monta
loseta_recortada_5:
	add a,008h		;a801   ; la linea que se monta + 8
	ld (08e4fh),a		;a803   ; guarda la linea que se monta
	push hl			;a806   ; guarda HL: hace falta para otra cosa
	ld hl,000e0h		;a807   ; 0x00E0: a lo que se suma
	add hl,de			;a80a   ; 0x00E0: a lo que se suma + DE
	ex de,hl			;a80b   ; HL pasa a DE, y al reves
	pop hl			;a80c   ; HL otra vez, como en 0xA806
	push de			;a80d   ; guarda DE: hace falta para otra cosa
	ld de,00020h		;a80e   ; 32: para sumarlo
	add hl,de			;a811   ; HL + 32: para sumarlo
	pop de			;a812   ; DE otra vez, como en 0xA80D
	ld a,b			;a813   ; 32 vueltas, a A
	sub 007h		;a814   ; 32 vueltas - 7
	ld b,a			;a816   ; 32 vueltas, a B
	jr loseta_recortada_4		;a817   ; atras, a 0xA7FC
loseta_recortada_6:
	inc hl			;a819   ; HL al byte siguiente, para la proxima
	inc de			;a81a   ; DE al byte siguiente, para la proxima
	inc a			;a81b   ; la columna que se monta + 1
	dec bc			;a81c   ; BC, al byte de antes
	jr loseta_recortada_3		;a81d   ; atras, a 0xA7F2
loseta_recortada_7:
	push hl			;a81f   ; guarda HL: hace falta para otra cosa (la linea que se monta)
	exx			;a820   ; cambia al otro juego de registros: la linea que se monta
	pop hl			;a821   ; HL otra vez: la linea que se monta
	ld c,004h		;a822
	ld a,(08e4fh)		;a824   ; la linea que se monta
	rrca			;a827   ; entre 8: la linea que se monta
	rrca			;a828   ; entre 8: la linea que se monta
	rrca			;a829   ; entre 8: la linea que se monta
	sub 004h		;a82a   ; la linea que se monta - 4
loseta_recortada_8:
	cp 000h		;a82c   ; el numero se escribe aqui desde 0xA6ED y 0xA730: el limite derecho, para las del reves
	jr c,loseta_recortada_12		;a82e   ; si: adelante, a 0xA864
	cp 000h		;a830   ; el numero se escribe aqui desde 0xA6F7 y 0xA739: el limite de abajo, en colores
	jr nc,loseta_recortada_12		;a832   ; no: adelante, a 0xA864
	inc a			;a834   ; la linea que se monta + 1
	push af			;a835   ; guarda A y banderas mientras llama a un_color
	ld b,004h		;a836   ; 4 vueltas
	ld a,(08e50h)		;a838   ; la columna que se monta
loseta_recortada_9:
	cp 000h		;a83b   ; el numero se escribe aqui desde 0xA701 y 0xA749: el limite de abajo, en colores y del reves
	jr c,loseta_recortada_13		;a83d   ; si: adelante, a 0xA872
	cp 000h		;a83f   ; el numero se escribe aqui desde 0xA70B y 0xA758: el limite derecho, en colores
	jr nc,loseta_recortada_13		;a841   ; no: adelante, a 0xA872
	push bc			;a843   ; guarda BC mientras llama a un_color
	push af			;a844   ; guarda A y banderas mientras llama a un_color
	call un_color		;a845   ; cambia dos de los papeles por los que diga el plano
	pop af			;a848   ; A y banderas otra vez, como en 0xA844
	pop bc			;a849   ; BC otra vez, como en 0xA843
loseta_recortada_10:
	inc a			;a84a
	djnz loseta_recortada_9		;a84b   ; repite desde 0xA83B, 4 vueltas
	push hl			;a84d   ; guarda HL: hace falta para otra cosa
	ld hl,00018h		;a84e   ; 0x0018: a lo que se suma
	add hl,de			;a851   ; 0x0018: a lo que se suma + DE
	ex de,hl			;a852   ; HL pasa a DE, y al reves
	pop hl			;a853   ; HL otra vez, como en 0xA84D
	pop af			;a854   ; A y banderas otra vez, como en 0xA835
loseta_recortada_11:
	dec c			;a855
	jr nz,loseta_recortada_8		;a856   ; no: atras, a 0xA82C
	ld hl,0ff94h		;a858   ; 0xFF94: a lo que se suma
	add hl,de			;a85b   ; 0xFF94: a lo que se suma + 0x0018: a lo que se suma
	ex de,hl			;a85c   ; HL pasa a DE, y al reves
	exx			;a85d   ; vuelve a los de antes
	ld hl,0fc84h		;a85e   ; 0xFC84: a lo que se suma
	add hl,de			;a861   ; 0xFC84: a lo que se suma + 0xFF94: a lo que se suma
	ex de,hl			;a862   ; HL pasa a DE, y al reves
	ret			;a863   ; fin de loseta_recortada
loseta_recortada_12:
	push hl			;a864   ; guarda HL: hace falta para otra cosa
	ld hl,0001ch		;a865   ; 0x001C: a lo que se suma
	add hl,de			;a868   ; 0x001C: a lo que se suma + 0x0018: a lo que se suma
	ex de,hl			;a869   ; HL pasa a DE, y al reves
	pop hl			;a86a   ; HL otra vez, como en 0xA864
	inc hl			;a86b   ; HL al byte siguiente, para la proxima
	inc hl			;a86c   ; HL al byte siguiente, para la proxima
	inc hl			;a86d   ; HL al byte siguiente, para la proxima
	inc hl			;a86e   ; HL al byte siguiente, para la proxima
	inc a			;a86f   ; la linea que se monta + 1
	jr loseta_recortada_11		;a870   ; atras, a 0xA855
loseta_recortada_13:
	inc hl			;a872   ; HL al byte siguiente, para la proxima
	inc de			;a873   ; DE al byte siguiente, para la proxima
	jr loseta_recortada_10		;a874   ; atras, a 0xA84A
loseta_recortada_del_reves:		; Dentro de los limites
	ld bc,00364h		;a876   ; 868: para sumarlo
	ex de,hl			;a879   ; HL pasa a DE, y al reves
	add hl,bc			;a87a   ; HL + 868: para sumarlo
	ex de,hl			;a87b   ; HL pasa a DE, y al reves
	ld b,020h		;a87c   ; 32 vueltas
	ld a,(08e4fh)		;a87e   ; la linea que se monta
	add a,020h		;a881   ; la linea que se monta + 0x20
	ld (08e4fh),a		;a883   ; guarda la linea que se monta
	dec a			;a886   ; la linea que se monta - 1
loseta_recortada_del_reves_1:
	cp 000h		;a887   ; el numero se escribe aqui desde 0xA6C7 y 0xA721: el limite de arriba de la ventana que se abre
	jr c,loseta_recortada_del_reves_5		;a889   ; si: adelante, a 0xA8B1
	cp 000h		;a88b   ; el numero se escribe aqui desde 0xA6D2 y 0xA72A: el limite de abajo de la ventana que se abre
	jr nc,loseta_recortada_del_reves_5		;a88d   ; no: adelante, a 0xA8B1
	dec a			;a88f   ; la linea que se monta - 1
	ex af,af'			;a890   ; guarda A en el otro juego: la columna que se monta
	ld c,008h		;a891
	ld a,(08e50h)		;a893   ; la columna que se monta
loseta_recortada_del_reves_2:
	cp 000h		;a896   ; el numero se escribe aqui desde 0xA6DC y 0xA74C
	jr c,loseta_recortada_del_reves_6		;a898   ; si: adelante, a 0xA8C8
	cp 000h		;a89a   ; el numero se escribe aqui desde 0xA6E6 y 0xA75B: el limite derecho de la ventana que se abre
	jr nc,loseta_recortada_del_reves_6		;a89c   ; no: adelante, a 0xA8C8
	inc a			;a89e   ; la columna que se monta + 1
	ldi		;a89f   ; copia un byte a 868: para sumarlo
loseta_recortada_del_reves_3:
	dec c			;a8a1
	jr nz,loseta_recortada_del_reves_2		;a8a2   ; no: atras, a 0xA896
	push hl			;a8a4   ; guarda HL: hace falta para otra cosa
	ld hl,0ffe0h		;a8a5   ; 0xFFE0: a lo que se suma
	add hl,de			;a8a8   ; 0xFFE0: a lo que se suma + 868: para sumarlo
	ex de,hl			;a8a9   ; HL pasa a DE, y al reves
	pop hl			;a8aa   ; HL otra vez, como en 0xA8A4
	ex af,af'			;a8ab   ; recupera el A guardado
loseta_recortada_del_reves_4:
	djnz loseta_recortada_del_reves_1		;a8ac   ; repite desde 0xA887, 32 vueltas
	jp loseta_recortada_del_reves_7		;a8ae   ; adelante, a 0xA8CE
loseta_recortada_del_reves_5:
	sub 008h		;a8b1   ; la linea que se monta - 8
	push hl			;a8b3   ; guarda HL: hace falta para otra cosa
	ld hl,0ff20h		;a8b4   ; 0xFF20: a lo que se suma
	add hl,de			;a8b7   ; 0xFF20: a lo que se suma + 868: para sumarlo
	ex de,hl			;a8b8   ; HL pasa a DE, y al reves
	pop hl			;a8b9   ; HL otra vez, como en 0xA8B3
	push de			;a8ba   ; guarda DE: hace falta para otra cosa
	ld de,00020h		;a8bb   ; 32: para sumarlo
	add hl,de			;a8be   ; HL + 32: para sumarlo
	pop de			;a8bf   ; DE otra vez, como en 0xA8BA
	ex af,af'			;a8c0   ; guarda A en el otro juego
	ld a,b			;a8c1   ; 32 vueltas, a A
	sub 007h		;a8c2   ; 32 vueltas - 7
	ld b,a			;a8c4   ; 32 vueltas, a B
	ex af,af'			;a8c5   ; recupera el A guardado
	jr loseta_recortada_del_reves_4		;a8c6   ; atras, a 0xA8AC
loseta_recortada_del_reves_6:
	inc hl			;a8c8   ; HL al byte siguiente, para la proxima
	inc de			;a8c9   ; DE al byte siguiente, para la proxima
	inc a			;a8ca   ; la columna que se monta + 1
	dec bc			;a8cb   ; BC, al byte de antes
	jr loseta_recortada_del_reves_3		;a8cc   ; atras, a 0xA8A1
loseta_recortada_del_reves_7:
	push hl			;a8ce   ; guarda HL: hace falta para otra cosa
	exx			;a8cf   ; cambia al otro juego de registros
	ld bc,00054h		;a8d0   ; 84: para sumarlo
	ex de,hl			;a8d3   ; HL pasa a DE, y al reves
	add hl,bc			;a8d4   ; 0xFFE0: a lo que se suma + 84: para sumarlo
	ex de,hl			;a8d5   ; HL pasa a DE, y al reves
	pop hl			;a8d6   ; HL otra vez: la linea que se monta
	ld c,004h		;a8d7
	ld a,(08e4fh)		;a8d9   ; la linea que se monta
	rrca			;a8dc   ; entre 8: la linea que se monta
	rrca			;a8dd   ; entre 8: la linea que se monta
	rrca			;a8de   ; entre 8: la linea que se monta
	dec a			;a8df   ; la linea que se monta - 1
loseta_recortada_del_reves_8:
	cp 000h		;a8e0   ; el numero se escribe aqui desde 0xA6F0 y 0xA733
	jr c,loseta_recortada_del_reves_12		;a8e2   ; si: adelante, a 0xA918
	cp 000h		;a8e4   ; el numero se escribe aqui desde 0xA6FA y 0xA73C: el limite de abajo, en colores
	jr nc,loseta_recortada_del_reves_12		;a8e6   ; no: adelante, a 0xA918
	dec a			;a8e8   ; la linea que se monta - 1
	push af			;a8e9   ; guarda A y banderas mientras llama a un_color
	ld b,004h		;a8ea   ; 4 vueltas
	ld a,(08e50h)		;a8ec   ; la columna que se monta
loseta_recortada_del_reves_9:
	cp 000h		;a8ef   ; el numero se escribe aqui desde 0xA704 y 0xA74F
	jr c,loseta_recortada_del_reves_13		;a8f1   ; si: adelante, a 0xA926
	cp 000h		;a8f3   ; el numero se escribe aqui desde 0xA70E y 0xA75E: el limite derecho, en colores
	jr nc,loseta_recortada_del_reves_13		;a8f5   ; no: adelante, a 0xA926
	push bc			;a8f7   ; guarda BC mientras llama a un_color
	push af			;a8f8   ; guarda A y banderas mientras llama a un_color
	call un_color		;a8f9   ; cambia dos de los papeles por los que diga el plano
	pop af			;a8fc   ; A y banderas otra vez, como en 0xA8F8
	pop bc			;a8fd   ; BC otra vez, como en 0xA8F7
loseta_recortada_del_reves_10:
	inc a			;a8fe
	djnz loseta_recortada_del_reves_9		;a8ff   ; repite desde 0xA8EF, 4 vueltas
	push hl			;a901   ; guarda HL: hace falta para otra cosa
	ld hl,0ffe0h		;a902   ; 0xFFE0: a lo que se suma
	add hl,de			;a905   ; 0xFFE0: a lo que se suma + DE
	ex de,hl			;a906   ; HL pasa a DE, y al reves
	pop hl			;a907   ; HL otra vez, como en 0xA901
	pop af			;a908   ; A y banderas otra vez, como en 0xA8E9
loseta_recortada_del_reves_11:
	dec c			;a909
	jr nz,loseta_recortada_del_reves_8		;a90a   ; no: atras, a 0xA8E0
	ld hl,00020h		;a90c   ; 0x0020: a lo que se suma
	add hl,de			;a90f   ; 0x0020: a lo que se suma + 0xFFE0: a lo que se suma
	ex de,hl			;a910   ; HL pasa a DE, y al reves
	exx			;a911   ; vuelve a los de antes
	ld hl,00020h		;a912   ; 0x0020: a lo que se suma
	add hl,de			;a915   ; 0x0020: a lo que se suma + 0x0020: a lo que se suma
	ex de,hl			;a916   ; HL pasa a DE, y al reves
	ret			;a917   ; fin de loseta_recortada_del_reves
loseta_recortada_del_reves_12:
	push hl			;a918   ; guarda HL: hace falta para otra cosa
	ld hl,0ffe4h		;a919   ; 0xFFE4: a lo que se suma
	add hl,de			;a91c   ; 0xFFE4: a lo que se suma + 0xFFE0: a lo que se suma
	ex de,hl			;a91d   ; HL pasa a DE, y al reves
	pop hl			;a91e   ; HL otra vez, como en 0xA918
	inc hl			;a91f   ; HL al byte siguiente, para la proxima
	inc hl			;a920   ; HL al byte siguiente, para la proxima
	inc hl			;a921   ; HL al byte siguiente, para la proxima
	inc hl			;a922   ; HL al byte siguiente, para la proxima
	dec a			;a923   ; la linea que se monta - 1
	jr loseta_recortada_del_reves_11		;a924   ; atras, a 0xA909
loseta_recortada_del_reves_13:
	inc hl			;a926   ; HL al byte siguiente, para la proxima
	inc de			;a927   ; DE al byte siguiente, para la proxima
	jr loseta_recortada_del_reves_10		;a928   ; atras, a 0xA8FE
mueve_lo_demas_de_lado:		; Balas y enemigos, al correr la pantalla
	push ix		;a92a   ; guarda IX: el bucle lo gasta
	push bc			;a92c   ; guarda BC: el bucle lo gasta
	push de			;a92d   ; guarda DE: el bucle lo gasta
	ld a,(08e23h)		;a92e   ; la X del pirata
	add a,b			;a931   ; la X del pirata + B
	ld (08e23h),a		;a932   ; guarda la X del pirata
	ld c,b			;a935
	ld b,00ch		;a936   ; 12 vueltas
	ld de,00007h		;a938   ; 7: para sumarlo
	ld hl,08e68h		;a93b   ; 0x8E68: a lo que se suma
mueve_lo_demas_de_lado_1:
	ld a,(hl)			;a93e   ; lee el byte que toca
	add a,c			;a93f   ; 0x8E68: a lo que se suma + C
	ld (hl),a			;a940   ; lo guarda donde apunta HL
	add hl,de			;a941   ; 0x8E68: a lo que se suma + 7: para sumarlo
	djnz mueve_lo_demas_de_lado_1		;a942   ; repite desde 0xA93E, 12 vueltas
	sra c		;a944   ; C: entre 2, con signo
	sra c		;a946   ; C: entre 2, con signo
	sra c		;a948   ; C: entre 2, con signo
	ld b,009h		;a94a   ; 9 vueltas
	ld de,00007h		;a94c   ; 7: para sumarlo
	ld ix,0900ch		;a94f   ; los enemigos
mueve_lo_demas_de_lado_2:
	ld a,(ix+001h)		;a953   ; columna del enemigo
	add a,c			;a956   ; columna del enemigo + C
	ld (ix+001h),a		;a957   ; guarda columna del enemigo
	add ix,de		;a95a   ; IX, 7 mas: a lo que sigue
	djnz mueve_lo_demas_de_lado_2		;a95c   ; repite desde 0xA953, 9 vueltas: columna del enemigo
	ld a,(08e59h)		;a95e   ; la columna de la bala de canion
	add a,c			;a961   ; la columna de la bala de canion + C
	ld (08e59h),a		;a962   ; guarda la columna de la bala de canion
	pop de			;a965   ; DE otra vez, como en 0xA92D
	pop bc			;a966   ; BC otra vez, como en 0xA92C
	pop ix		;a967   ; IX otra vez, como en 0xA92A
	ret			;a969   ; fin de mueve_lo_demas_de_lado
mueve_lo_demas_a_lo_alto:		; Balas y enemigos, al correr la pantalla
	push ix		;a96a   ; guarda IX: el bucle lo gasta
	push bc			;a96c   ; guarda BC: el bucle lo gasta
	push de			;a96d   ; guarda DE: el bucle lo gasta
	ld a,(08e24h)		;a96e   ; la Y del pirata
	add a,b			;a971   ; la Y del pirata + B
	ld (08e24h),a		;a972   ; guarda la Y del pirata
	ld c,b			;a975
	ld b,00ch		;a976   ; 12 vueltas
	ld de,00007h		;a978   ; 7: para sumarlo
	ld hl,08e69h		;a97b   ; 0x8E69: a lo que se suma
mueve_lo_demas_a_lo_alto_1:
	ld a,(hl)			;a97e   ; lee el byte que toca
	add a,c			;a97f   ; 0x8E69: a lo que se suma + C
	ld (hl),a			;a980   ; lo guarda donde apunta HL
	add hl,de			;a981   ; 0x8E69: a lo que se suma + 7: para sumarlo
	djnz mueve_lo_demas_a_lo_alto_1		;a982   ; repite desde 0xA97E, 12 vueltas
	sra c		;a984   ; C: entre 2, con signo
	sra c		;a986   ; C: entre 2, con signo
	sra c		;a988   ; C: entre 2, con signo
	ld ix,0900ch		;a98a   ; los enemigos
	ld b,009h		;a98e   ; 9 vueltas
	ld de,00007h		;a990   ; 7: para sumarlo
mueve_lo_demas_a_lo_alto_2:
	ld a,(ix+002h)		;a993   ; fila del enemigo
	add a,c			;a996   ; fila del enemigo + C
	ld (ix+002h),a		;a997   ; guarda fila del enemigo
	add ix,de		;a99a   ; IX, 7 mas: a lo que sigue
	djnz mueve_lo_demas_a_lo_alto_2		;a99c   ; repite desde 0xA993, 9 vueltas: fila del enemigo
	ld a,(08e5ah)		;a99e   ; la fila de la bala de canion
	add a,c			;a9a1   ; la fila de la bala de canion + C
	ld (08e5ah),a		;a9a2   ; guarda la fila de la bala de canion
	pop de			;a9a5   ; DE otra vez, como en 0xA96D
	pop bc			;a9a6   ; BC otra vez, como en 0xA96C
	pop ix		;a9a7   ; IX otra vez, como en 0xA96A
	ret			;a9a9   ; fin de mueve_lo_demas_a_lo_alto
borra_el_bufer:		; Puntos y colores
	ld hl,003e8h		;a9aa
	ld de,003e9h		;a9ad
	ld bc,0187fh		;a9b0   ; 6271 bytes
	ld (hl),000h		;a9b3
	ldir		;a9b5   ; copia BC bytes de HL a DE
	ld hl,01c68h		;a9b7
	ld de,01c69h		;a9ba
	ld bc,0030fh		;a9bd   ; 783 bytes
	ld (hl),007h		;a9c0
	ldir		;a9c2   ; copia BC bytes de HL a DE
	ret			;a9c4   ; fin de borra_el_bufer
loseta_del_plano:		; HL, la casilla B, C del plano HL
	dec b			;a9c5
	dec c			;a9c6
	ld a,b			;a9c7
	cp 000h		;a9c8   ; 0?
	jr z,loseta_del_plano_2		;a9ca   ; si: adelante, a 0xA9D9
	ld a,(08e44h)		;a9cc   ; el ancho del plano
	ld e,a			;a9cf   ; el ancho del plano, a E
	ld d,000h		;a9d0   ; D a cero: solo cuenta E
	sla e		;a9d2   ; x 2: el ancho del plano
	rl d		;a9d4   ; D a cero: solo cuenta E: a la izquierda, con el acarreo
loseta_del_plano_1:
	add hl,de			;a9d6   ; HL + DE
	djnz loseta_del_plano_1		;a9d7   ; repite desde 0xA9D6, B vueltas
loseta_del_plano_2:
	ld e,c			;a9d9
	ld d,000h		;a9da   ; D a cero: solo cuenta E
	sla e		;a9dc   ; E: x 2
	rl d		;a9de   ; D a cero: solo cuenta E: a la izquierda, con el acarreo
	add hl,de			;a9e0   ; HL + DE
	ret			;a9e1   ; fin de loseta_del_plano
mira_los_pasadizos:		; Al disparar en su sitio, se cambia de zona
	ld a,(08e41h)		;a9e2   ; la zona del barco
	ld h,a			;a9e5   ; la zona del barco, a H
	ld a,(08e31h)		;a9e6   ; la columna del plano
	sla a		;a9e9   ; la columna del plano: x 2
	sla a		;a9eb   ; la columna del plano: x 2
	ld c,a			;a9ed   ; la columna del plano, a C
	ld a,(08e23h)		;a9ee   ; la X del pirata
	srl a		;a9f1   ; entre 8: la X del pirata
	srl a		;a9f3   ; entre 8: la X del pirata
	srl a		;a9f5   ; entre 8: la X del pirata
	add a,c			;a9f7   ; la X del pirata + la columna del plano
	ld c,a			;a9f8   ; la X del pirata + la columna del plano, a C
	ld a,(08e42h)		;a9f9   ; el cuarto de loseta, de lado
	add a,c			;a9fc   ; el cuarto de loseta, de lado + la X del pirata + la columna del plano
	ld c,a			;a9fd   ; el cuarto de loseta, a C
	ld a,(08e32h)		;a9fe   ; la fila del plano
	sla a		;aa01   ; la fila del plano: x 2
	sla a		;aa03   ; la fila del plano: x 2
	ld b,a			;aa05   ; la fila del plano, a B
	ld a,(08e24h)		;aa06   ; la Y del pirata
	srl a		;aa09   ; entre 8: la Y del pirata
	srl a		;aa0b   ; entre 8: la Y del pirata
	srl a		;aa0d   ; entre 8: la Y del pirata
	add a,b			;aa0f   ; la Y del pirata + la fila del plano
	ld b,a			;aa10   ; la Y del pirata + la fila del plano, a B
	ld a,(08e43h)		;aa11   ; el cuarto de loseta, a lo alto
	add a,b			;aa14   ; el cuarto de loseta, a lo alto + la Y del pirata + la fila del plano
	ld l,a			;aa15   ; el cuarto de loseta, a L
	ld b,006h		;aa16   ; 6 vueltas
	ld ix,0904bh		;aa18   ; los pasadizos
	ld de,00006h		;aa1c
mira_los_pasadizos_1:
	ld a,h			;aa1f   ; la zona del barco, a A
	cp (ix+002h)		;aa20   ; en que zona esta
	jr nz,mira_los_pasadizos_2		;aa23   ; no: adelante, a 0xAA31
	ld a,c			;aa25   ; el cuarto de loseta, a A
	cp (ix+000h)		;aa26   ; columna del pasadizo
	jr nz,mira_los_pasadizos_2		;aa29   ; no: adelante, a 0xAA31
	ld a,l			;aa2b   ; el cuarto de loseta, a A
	cp (ix+001h)		;aa2c   ; fila del pasadizo
	jr z,centra_la_pantalla		;aa2f   ; si: antes de cambiar
mira_los_pasadizos_2:
	add ix,de		;aa31   ; IX + DE
	djnz mira_los_pasadizos_1		;aa33   ; repite desde 0xAA1F, 6 vueltas: en que zona esta
	ret			;aa35   ; fin de mira_los_pasadizos
centra_la_pantalla:		; Antes de cambiar
	pop bc			;aa36   ; saca BC, que se guardo antes de llegar aqui
	ld a,(08e23h)		;aa37   ; la X del pirata
	srl a		;aa3a   ; entre 8: la X del pirata
	srl a		;aa3c   ; entre 8: la X del pirata
	srl a		;aa3e   ; entre 8: la X del pirata
	sub 00bh		;aa40   ; la X del pirata - 0x0B
	ld (08e30h),a		;aa42   ; guarda lo que falta por correr de lado
	ld a,(08e24h)		;aa45   ; la Y del pirata
	srl a		;aa48   ; entre 8: la Y del pirata
	srl a		;aa4a   ; entre 8: la Y del pirata
	srl a		;aa4c   ; entre 8: la Y del pirata
	sub 00bh		;aa4e   ; la Y del pirata - 0x0B
	ld (08e2fh),a		;aa50   ; guarda lo que falta por correr a lo alto
centra_la_pantalla_1:
	ld bc,(08e2fh)		;aa53   ; lo que falta por correr a lo alto
	ld a,b			;aa57   ; BC es cero? (lo que falta por correr a lo alto)
	or c			;aa58   ; cero si los dos bytes de BC lo son
	jr z,cambia_de_zona		;aa59   ; si: la que diga el pasadizo
	call corre_la_pantalla		;aa5b   ; lo que haya pedido el pirata, de ocho en ocho puntos
	call monta_la_ventana		;aa5e   ; siete por siete losetas del plano, al bufer
	call pinta_al_pirata		;aa61   ; segun hacia donde mira y su paso
	call ensenia_la_ventana		;aa64   ; los tres tercios del bufer, a la VRAM
	jr centra_la_pantalla_1		;aa67   ; atras, a 0xAA53: lo que falta por correr a lo alto
cambia_de_zona:		; La que diga el pasadizo
	ld a,(ix+003h)		;aa69   ; a que zona lleva
	ld (08e41h),a		;aa6c   ; guarda la zona del barco
	ld e,a			;aa6f   ; a que zona lleva, a E
	ld d,000h		;aa70   ; D a cero: solo cuenta E
	ld hl,08e63h		;aa72   ; los anchos de las zonas
	add hl,de			;aa75   ; los anchos de las zonas + DE
	ld de,08e44h		;aa76   ; el ancho del plano
	ldi		;aa79   ; copia un byte de los anchos de las zonas al ancho del plano
	add a,a			;aa7b   ; x 2: a que zona lleva
	ld e,a			;aa7c   ; a que zona lleva + a que zona lleva, a E
	ld d,000h		;aa7d   ; D a cero: solo cuenta E
	ld hl,08e5bh		;aa7f   ; los planos de las zonas
	add hl,de			;aa82   ; los planos de las zonas + DE
	ld a,(hl)			;aa83   ; lee los planos de las zonas
	inc hl			;aa84   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;aa85   ; H, de los planos de las zonas
	ld l,a			;aa86   ; los planos de las zonas, a L
	ld c,(ix+004h)		;aa87   ; a que columna
	ld b,(ix+005h)		;aa8a   ; a que fila
	ld (08e31h),bc		;aa8d   ; guarda la columna del plano
	call loseta_del_plano		;aa91   ; HL, la casilla B, C del plano HL
	ld (08e45h),hl		;aa94   ; guarda donde empieza la ventana en el plano
	call borra_a_los_enemigos		;aa97   ; los nueve
	call borra_las_balas		;aa9a   ; las doce
	jp abre_la_ventana		;aa9d   ; al cambiar de zona, desde el pirata hacia fuera
dispara:		; Una bala, si queda alguna
	ld a,(08e27h)		;aaa0   ; el arma
	and a			;aaa3   ; es cero? (el arma)
	ret z			;aaa4   ; sale de dispara si es cero: el arma
	ld ix,08e67h		;aaa5   ; las balas
	ld b,004h		;aaa9   ; 4 vueltas
	ld de,00007h		;aaab   ; 7: para sumarlo
dispara_1:
	ld a,(ix+000h)		;aaae   ; que bala es
	and a			;aab1   ; es cero? (que bala es)
	jr z,gasta_una_bala		;aab2   ; si: con la pistola
	add ix,de		;aab4   ; IX, 7 mas: a lo que sigue
	djnz dispara_1		;aab6   ; repite desde 0xAAAE, 4 vueltas: que bala es
	ret			;aab8   ; fin de dispara
gasta_una_bala:		; Con la pistola; las otras armas no gastan
	ld a,(08e27h)		;aab9   ; el arma
	cp 001h		;aabc   ; el arma: 1?
	jr nz,pon_la_bala		;aabe   ; no: en las manos, y hacia donde mira
	ld a,(08e29h)		;aac0   ; las balas de la pistola
	dec a			;aac3   ; las balas de la pistola - 1
	daa			;aac4
	ld (08e29h),a		;aac5   ; guarda las balas de la pistola
	jr nz,gasta_una_bala_1		;aac8   ; no: adelante, a 0xAAD1: que bala es
	xor a			;aaca   ; A a cero, para el arma
	ld (08e27h),a		;aacb   ; guarda el arma
	call borra_el_arma		;aace   ; del marcador
gasta_una_bala_1:
	ld a,001h		;aad1   ; 1, para que bala es
pon_la_bala:		; En las manos, y hacia donde mira
	ld (ix+000h),a		;aad3   ; guarda que bala es
	ld a,(08e23h)		;aad6   ; la X del pirata
	add a,004h		;aad9   ; la X del pirata + 4
	ld (ix+001h),a		;aadb   ; guarda X de la bala
	ld a,(08e24h)		;aade   ; la Y del pirata
	add a,004h		;aae1   ; la Y del pirata + 4
	ld (ix+002h),a		;aae3   ; guarda Y de la bala
	xor a			;aae6   ; A a cero, para que dibujo toca
	ld (ix+003h),a		;aae7   ; guarda que dibujo toca
	ld (ix+004h),a		;aaea   ; guarda lo que avanza de lado
	ld (ix+005h),a		;aaed   ; guarda lo que avanza a lo alto
	ld a,(08e20h)		;aaf0   ; hacia donde mira el pirata
	ld (ix+006h),a		;aaf3   ; guarda hacia donde miraba quien la tiro
	and a			;aaf6   ; es cero? (hacia donde mira el pirata)
	jr z,pon_la_bala_2		;aaf7   ; si: adelante, a 0xAB0F: lo que avanza a lo alto
	cp 001h		;aaf9   ; 1?
	jr z,pon_la_bala_1		;aafb   ; si: adelante, a 0xAB08: lo que avanza de lado
	cp 002h		;aafd   ; 2?
	jr z,pon_la_bala_3		;aaff   ; si: adelante, a 0xAB16: lo que avanza a lo alto
	ld a,0f4h		;ab01   ; 0xF4, para lo que avanza de lado
	ld (ix+004h),a		;ab03   ; guarda lo que avanza de lado
	jr pon_la_bala_4		;ab06   ; adelante, a 0xAB1B: el mando leido
pon_la_bala_1:
	ld a,00ch		;ab08   ; 0x0C, para lo que avanza de lado
	ld (ix+004h),a		;ab0a   ; guarda lo que avanza de lado
	jr pon_la_bala_4		;ab0d   ; adelante, a 0xAB1B: el mando leido
pon_la_bala_2:
	ld a,0f4h		;ab0f   ; 0xF4, para lo que avanza a lo alto
	ld (ix+005h),a		;ab11   ; guarda lo que avanza a lo alto
	jr pon_la_bala_4		;ab14   ; adelante, a 0xAB1B: el mando leido
pon_la_bala_3:
	ld a,00ch		;ab16   ; 0x0C, para lo que avanza a lo alto
	ld (ix+005h),a		;ab18   ; guarda lo que avanza a lo alto
pon_la_bala_4:
	ld d,00ch		;ab1b   ; 0x0C, para lo que avanza de lado
	ld e,0f4h		;ab1d   ; 0xF4, para lo que avanza de lado
	ld a,(08e40h)		;ab1f   ; el mando leido
	bit 0,a		;ab22   ; bit 0 del mando leido?
	jr z,pon_la_bala_5		;ab24   ; no: adelante, a 0xAB29: lo que avanza de lado
	ld (ix+004h),d		;ab26   ; guarda lo que avanza de lado
pon_la_bala_5:
	bit 1,a		;ab29   ; bit 1 del mando leido?
	jr z,pon_la_bala_6		;ab2b   ; no: adelante, a 0xAB30: lo que avanza a lo alto
	ld (ix+004h),e		;ab2d   ; guarda lo que avanza de lado
pon_la_bala_6:
	bit 2,a		;ab30   ; bit 2 del mando leido?
	jr z,pon_la_bala_7		;ab32   ; no: adelante, a 0xAB37: lo que avanza a lo alto
	ld (ix+005h),d		;ab34   ; guarda lo que avanza a lo alto
pon_la_bala_7:
	bit 3,a		;ab37   ; bit 3 del mando leido?
	jp z,pon_la_bala_8		;ab39   ; no: adelante, a 0xAB3F: el efecto pedido
	ld (ix+005h),e		;ab3c   ; guarda lo que avanza a lo alto
pon_la_bala_8:
	xor a			;ab3f   ; A a cero, para el efecto pedido
	ld (0a43fh),a		;ab40   ; guarda el efecto pedido
	jp pinta_las_balas		;ab43   ; dos cifras
mueve_las_balas:		; Las doce
	ld b,00ch		;ab46   ; 12 vueltas
	ld ix,08e67h		;ab48   ; las balas
mueve_las_balas_1:
	push bc			;ab4c   ; guarda BC: hace falta para otra cosa (que bala es)
	ld a,(ix+000h)		;ab4d   ; que bala es
	and a			;ab50   ; es cero? (que bala es)
	jr nz,una_bala		;ab51   ; no: avanza, y mira si da en algo
mueve_las_balas_2:
	ld de,00007h		;ab53   ; 7: para sumarlo
	add ix,de		;ab56   ; IX, 7 mas: a lo que sigue
	pop bc			;ab58   ; BC otra vez, como en 0xAB4C
	djnz mueve_las_balas_1		;ab59   ; repite desde 0xAB4C, 12 vueltas: que bala es
	ret			;ab5b   ; fin de mueve_las_balas
una_bala:		; Avanza, y mira si da en algo
	ld a,(ix+001h)		;ab5c   ; X de la bala
	add a,(ix+004h)		;ab5f   ; lo que avanza de lado
	ld (ix+001h),a		;ab62   ; guarda X de la bala
	ld c,a			;ab65   ; X de la bala, a C
	ld a,(ix+002h)		;ab66   ; Y de la bala
	add a,(ix+005h)		;ab69   ; lo que avanza a lo alto
	ld (ix+002h),a		;ab6c   ; guarda Y de la bala
	ld b,a			;ab6f   ; Y de la bala, a B
	push bc			;ab70   ; guarda BC mientras llama a mira_si_da_en_un_cofre
	ld a,(ix+000h)		;ab71   ; que bala es
	cp 001h		;ab74   ; que bala es: 1?
	call z,mira_si_da_en_un_cofre		;ab76   ; una bala de pistola, desde enfrente
	pop bc			;ab79   ; BC otra vez: B y C entre ocho
	push bc			;ab7a   ; guarda BC mientras llama a de_puntos_a_casillas
	ld de,00101h		;ab7b
	call de_puntos_a_casillas		;ab7e   ; B y C entre ocho
	pop bc			;ab81   ; BC otra vez: si ha dejado la ventana
	jr nz,fuera_bala		;ab82   ; no: hueco libre
	call se_sale		;ab84   ; si ha dejado la ventana
	jr nc,pinta_la_bala		;ab87   ; no: bala, o de las otras, que giran
fuera_bala:		; Hueco libre
	ld (ix+000h),000h		;ab89   ; que bala es, a cero
	jr mueve_las_balas_2		;ab8d   ; atras, a 0xAB53
pinta_la_bala:		; Bala, o de las otras, que giran
	ld a,(ix+000h)		;ab8f   ; que bala es
	cp 001h		;ab92   ; que bala es: 1?
	jr z,pinta_la_bala_7		;ab94   ; si: adelante, a 0xABD6
	cp 002h		;ab96   ; que bala es: 2?
	jr z,pinta_la_bala_1		;ab98   ; si: adelante, a 0xABA2: las que giran
	ld hl,0ac02h		;ab9a
	ld de,0abf6h		;ab9d
	jr pinta_la_bala_2		;aba0   ; adelante, a 0xABA8: que dibujo toca
pinta_la_bala_1:
	ld hl,0abeah		;aba2
	ld de,0abdeh		;aba5   ; las que giran, tres de cada, con su ancho y su alto
pinta_la_bala_2:
	ld a,(ix+003h)		;aba8   ; que dibujo toca
	inc a			;abab   ; que dibujo toca + 1
	cp 003h		;abac   ; que dibujo toca: 3?
	jr c,pinta_la_bala_3		;abae   ; si: adelante, a 0xABB1: que dibujo toca
	xor a			;abb0   ; A a cero, para que dibujo toca
pinta_la_bala_3:
	ld (ix+003h),a		;abb1   ; guarda que dibujo toca
	bit 0,(ix+006h)		;abb4   ; mira el bit 0: hacia donde miraba quien la tiro
	jr z,pinta_la_bala_6		;abb8   ; si: adelante, a 0xABD3
pinta_la_bala_4:
	add a,a			;abba   ; cuatro bytes por dibujo
	add a,a			;abbb   ; direccion, ancho y alto
	ld e,a			;abbc
	ld d,000h		;abbd   ; D a cero: solo cuenta E
	add hl,de			;abbf   ; HL + DE
	ld e,(hl)			;abc0   ; E, byte bajo de la direccion leida
	inc hl			;abc1   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;abc2   ; D, byte alto de la direccion leida
	inc hl			;abc3   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;abc4   ; lee el byte que toca
	inc hl			;abc5   ; HL al byte siguiente, que es el que toca
	ld l,(hl)			;abc6
	ld h,a			;abc7
pinta_la_bala_5:
	ld c,(ix+001h)		;abc8   ; X de la bala
	ld b,(ix+002h)		;abcb   ; Y de la bala
	call pinta_una_figura		;abce   ; con mascara, en cualquier punto
	jr mueve_las_balas_2		;abd1   ; atras, a 0xAB53
pinta_la_bala_6:
	ex de,hl			;abd3   ; HL pasa a DE, y al reves
	jr pinta_la_bala_4		;abd4   ; atras, a 0xABBA: cuatro bytes por dibujo
pinta_la_bala_7:
	ld de,05ae0h		;abd6
	ld hl,00108h		;abd9
	jr pinta_la_bala_5		;abdc   ; atras, a 0xABC8: X de la bala

; ----------------------------------------------------------------------
; DATOS dibujos_de_las_balas: Las que giran, tres de cada, con su ancho y su
;   alto
;   0xabde..0xac0e  (48 bytes)
DATA_dibujos_de_las_balas:
	defb 0f0h,05ah,002h,010h,030h,05bh,002h,010h,070h,05bh,002h,010h,0b0h,05bh,002h,010h	; abde  .Z..0[..p[...[..
	defb 0f0h,05bh,002h,010h,030h,05ch,002h,010h,070h,05ch,002h,010h,0b0h,05ch,002h,010h	; abee  .[..0\..p\...\..
	defb 0f0h,05ch,002h,010h,030h,05dh,002h,010h,070h,05dh,002h,010h,0b0h,05dh,002h,010h	; abfe  .\..0]..p]...]..

; ======================================================================
; CODIGO 0xac0e..0xb410  (2050 bytes)
; ======================================================================


se_sale:		; Si ha dejado la ventana
	ld a,0b8h		;ac0e
	cp c			;ac10
	jr nc,se_sale_1		;ac11   ; no: adelante, a 0xAC17
	ld a,c			;ac13
	cp 0f9h		;ac14   ; 0xF9?
	ret c			;ac16   ; sale de se_sale si es menor
se_sale_1:
	ld a,0b8h		;ac17
	cp b			;ac19
	ret nc			;ac1a   ; sale de se_sale si es mayor o igual
	ld a,b			;ac1b
	cp 0f9h		;ac1c   ; 0xF9?
	ret			;ac1e   ; sale con las banderas de esa comparacion de se_sale
pinta_una_figura:		; Con mascara, en cualquier punto
	ld (08e2dh),bc		;ac1f   ; guarda el sitio de la figura
	call recorta_por_los_lados		;ac23   ; Y por arriba
	push hl			;ac26   ; guarda HL, que saldra en BC
	push de			;ac27   ; guarda DE mientras llama a linea_del_bufer
	call linea_del_bufer		;ac28   ; HL, los puntos de la casilla B, C
	pop de			;ac2b   ; DE otra vez: para los bordes
	call prepara_la_mascara		;ac2c   ; para los bordes
	ld a,(08e2dh)		;ac2f   ; el sitio de la figura
	pop bc			;ac32   ; BC, con lo que habia en HL
	and 007h		;ac33   ; el sitio de la figura: solo los bits de 7
	sub 008h		;ac35   ; el sitio de la figura - 8
	cpl			;ac37
	add a,a			;ac38   ; el sitio de la figura + el sitio de la figura
	add a,a			;ac39   ; el sitio de la figura + el sitio de la + el sitio de la figura + el sitio de la
	ld (pinta_una_figura_3+1),a		;ac3a   ; lo escribe dentro de la instruccion de 0xAC4F
	ld (corre_la_mascara_2_2+1),a		;ac3d   ; guarda cuanto se corre el dibujo
	push bc			;ac40   ; guarda BC: hace falta para otra cosa
	exx			;ac41   ; cambia al otro juego de registros
	pop bc			;ac42   ; BC otra vez: la mascara del borde
pinta_una_figura_1:
	push bc			;ac43   ; guarda BC: se saca mas adelante, en otra parte
	ld e,b			;ac44
	exx			;ac45   ; vuelve a los de antes: la mascara del borde
	ld a,(08e51h)		;ac46   ; la mascara del borde
	ld b,a			;ac49   ; la mascara del borde, a B
	ld c,000h		;ac4a
	push hl			;ac4c   ; guarda HL: se saca mas adelante, en otra parte
	push hl			;ac4d   ; guarda HL: se saca mas adelante, en otra parte
pinta_una_figura_2:
	ld a,(de)			;ac4e   ; lee el byte que toca
pinta_una_figura_3:
	jr pinta_una_figura_3		;ac4f   ; adelante, a 0xAC4F
corre_la_mascara_2:		; Un punto por cada dos instrucciones; se entra segun los que falten
	srl a		;ac51   ; A: entre 2
	rr c		;ac53   ; C: a la derecha, con el acarreo
	srl a		;ac55   ; A: entre 2
	rr c		;ac57   ; C: a la derecha, con el acarreo
	srl a		;ac59   ; A: entre 2
	rr c		;ac5b   ; C: a la derecha, con el acarreo
	srl a		;ac5d   ; A: entre 2
	rr c		;ac5f   ; C: a la derecha, con el acarreo
	srl a		;ac61   ; A: entre 2
	rr c		;ac63   ; C: a la derecha, con el acarreo
	srl a		;ac65   ; A: entre 2
	rr c		;ac67   ; C: a la derecha, con el acarreo
	srl a		;ac69   ; A: entre 2
	rr c		;ac6b   ; C: a la derecha, con el acarreo
	or b			;ac6d
	and (hl)			;ac6e
	ld (hl),a			;ac6f   ; lo guarda donde apunta HL
	inc hl			;ac70   ; HL al byte siguiente, para la proxima
	ld b,c			;ac71
	ld c,000h		;ac72
	inc de			;ac74   ; DE al byte siguiente, para la proxima
	exx			;ac75   ; cambia al otro juego de registros: la mascara del borde, del reves
	dec b			;ac76
	exx			;ac77   ; vuelve a los de antes: la mascara del borde, del reves
	jr nz,pinta_una_figura_2		;ac78   ; no: atras, a 0xAC4E
	ld a,(08e52h)		;ac7a   ; la mascara del borde, del reves
	or b			;ac7d   ; la mascara del borde, del reves, junto con B
	and (hl)			;ac7e   ; la mascara del borde, del reves, solo lo comun con .
	ld (hl),a			;ac7f   ; lo guarda donde apunta HL: la mascara del borde, del reves
	pop hl			;ac80   ; saca HL, que se guardo antes de llegar aqui
	exx			;ac81   ; cambia al otro juego de registros
	ld b,e			;ac82
	exx			;ac83   ; vuelve a los de antes
	ld bc,00000h		;ac84
corre_la_mascara_2_1:
	ld a,(de)			;ac87   ; lee el byte que toca
corre_la_mascara_2_2:
	jr corre_la_mascara_2_2		;ac88   ; adelante, a 0xAC88
corre_el_dibujo_2:		; Un punto por cada dos instrucciones; se entra segun los que falten
	srl a		;ac8a   ; A: entre 2
	rr c		;ac8c   ; C: a la derecha, con el acarreo
	srl a		;ac8e   ; A: entre 2
	rr c		;ac90   ; C: a la derecha, con el acarreo
	srl a		;ac92   ; A: entre 2
	rr c		;ac94   ; C: a la derecha, con el acarreo
	srl a		;ac96   ; A: entre 2
	rr c		;ac98   ; C: a la derecha, con el acarreo
	srl a		;ac9a   ; A: entre 2
	rr c		;ac9c   ; C: a la derecha, con el acarreo
	srl a		;ac9e   ; A: entre 2
	rr c		;aca0   ; C: a la derecha, con el acarreo
	srl a		;aca2   ; A: entre 2
	rr c		;aca4   ; C: a la derecha, con el acarreo
	or b			;aca6
	or (hl)			;aca7
	ld (hl),a			;aca8   ; lo guarda donde apunta HL
	inc hl			;aca9   ; HL al byte siguiente, para la proxima
	ld b,c			;acaa
	ld c,000h		;acab
	inc de			;acad   ; DE al byte siguiente, para la proxima
	exx			;acae   ; cambia al otro juego de registros
	dec b			;acaf
	exx			;acb0   ; vuelve a los de antes
	jr nz,corre_la_mascara_2_1		;acb1   ; no: atras, a 0xAC87
	ld a,b			;acb3
	or (hl)			;acb4
	ld (hl),a			;acb5   ; lo guarda donde apunta HL
	ld bc,0001ch		;acb6   ; 28: para sumarlo
	pop hl			;acb9   ; saca HL, que se guardo antes de llegar aqui
	add hl,bc			;acba   ; HL + 28: para sumarlo
	exx			;acbb   ; cambia al otro juego de registros
	pop bc			;acbc   ; saca BC, que se guardo antes de llegar aqui
	dec c			;acbd
	jr nz,pinta_una_figura_1		;acbe   ; no: atras, a 0xAC43: la mascara del borde
	exx			;acc0   ; vuelve a los de antes
	ret			;acc1   ; fin de corre_el_dibujo_2
prepara_la_mascara:		; Para los bordes
	push bc			;acc2   ; guarda BC: el bucle lo gasta
	ld a,(08e2dh)		;acc3   ; el sitio de la figura
	cpl			;acc6
	and 007h		;acc7   ; el sitio de la figura: solo los bits de 7
	ld c,0feh		;acc9
	ld b,a			;accb   ; el sitio de la figura, a B
	and a			;accc   ; mira si A es cero
	jr z,prepara_la_mascara_2		;accd   ; si: adelante, a 0xACD3: la mascara del borde
prepara_la_mascara_1:
	sla c		;accf   ; C: x 2
	djnz prepara_la_mascara_1		;acd1   ; repite desde 0xACCF, B vueltas: la mascara del borde
prepara_la_mascara_2:
	ld a,c			;acd3
	ld (08e51h),a		;acd4   ; guarda la mascara del borde
	cpl			;acd7
	ld (08e52h),a		;acd8   ; guarda la mascara del borde, del reves
	pop bc			;acdb   ; BC otra vez, como en 0xACC2
	ret			;acdc   ; fin de prepara_la_mascara
pinta_los_objetos:		; Los que caigan en la ventana
	ld ix,08ebbh		;acdd   ; los objetos
	call lo_que_se_ve		;ace1   ; las casillas del plano que caben en la ventana
pinta_los_objetos_1:
	ld a,(ix+000h)		;ace4   ; que objeto es
	and a			;ace7   ; es cero? (que objeto es)
	jr z,pinta_los_objetos_2		;ace8   ; si: adelante, a 0xAD1C
	cp 0ffh		;acea   ; es 0xFF?
	ret z			;acec   ; sale de pinta_los_objetos si es igual
	ld a,(08e41h)		;aced   ; la zona del barco
	cp (ix+005h)		;acf0   ; en que zona esta
	jr nz,pinta_los_objetos_2		;acf3   ; no: adelante, a 0xAD1C
	ld a,(ix+001h)		;acf5   ; columna del objeto
	add a,(ix+003h)		;acf8   ; ancho del objeto
	dec a			;acfb   ; columna del objeto - 1
	cp l			;acfc   ; columna del objeto, contra L
	jr c,pinta_los_objetos_2		;acfd   ; si: adelante, a 0xAD1C
	ld a,(ix+001h)		;acff   ; columna del objeto
	cp c			;ad02   ; columna del objeto, contra C
	jr nc,pinta_los_objetos_2		;ad03   ; no: adelante, a 0xAD1C
	ld a,(ix+004h)		;ad05   ; alto del objeto
	srl a		;ad08   ; entre 8: alto del objeto
	srl a		;ad0a   ; entre 8: alto del objeto
	srl a		;ad0c   ; entre 8: alto del objeto
	add a,(ix+002h)		;ad0e   ; fila del objeto
	dec a			;ad11   ; alto del objeto - 1
	cp h			;ad12   ; alto del objeto, contra H
	jr c,pinta_los_objetos_2		;ad13   ; si: adelante, a 0xAD1C
	ld a,(ix+002h)		;ad15   ; fila del objeto
	cp b			;ad18   ; fila del objeto, contra B
	call c,pinta_un_objeto		;ad19   ; en su casilla
pinta_los_objetos_2:
	ld de,00006h		;ad1c   ; 6: para sumarlo
	add ix,de		;ad1f   ; IX, 6 mas: a lo que sigue
	jr pinta_los_objetos_1		;ad21   ; atras, a 0xACE4: que objeto es
pinta_un_objeto:		; En su casilla
	push bc			;ad23   ; guarda BC mientras llama a dibujo_del_objeto y pinta_una_figura
	push hl			;ad24   ; guarda HL mientras llama a dibujo_del_objeto y pinta_una_figura
	ld a,(ix+001h)		;ad25   ; columna del objeto
	sub l			;ad28   ; columna del objeto - L
	sla a		;ad29   ; A: x 2
	sla a		;ad2b   ; A: x 2
	sla a		;ad2d   ; A: x 2
	ld c,a			;ad2f
	ld a,(ix+002h)		;ad30   ; fila del objeto
	sub h			;ad33   ; fila del objeto - H
	sla a		;ad34   ; A: x 2
	sla a		;ad36   ; A: x 2
	sla a		;ad38   ; A: x 2
	ld b,a			;ad3a
	ld a,(ix+000h)		;ad3b   ; que objeto es
	call dibujo_del_objeto		;ad3e   ; DE, el de la clase A
	ld l,(ix+004h)		;ad41   ; alto del objeto
	ld h,(ix+003h)		;ad44   ; ancho del objeto
	call pinta_una_figura		;ad47   ; con mascara, en cualquier punto
	pop hl			;ad4a   ; HL otra vez, como en 0xAD24
	pop bc			;ad4b   ; BC otra vez, como en 0xAD23
	ret			;ad4c   ; fin de pinta_un_objeto
dibujo_del_objeto:		; DE, el de la clase A
	add a,a			;ad4d   ; cuatro bytes por clase
	add a,a			;ad4e   ; direccion, ancho y alto
	ld hl,0a683h		;ad4f   ; 0xA683: a lo que se suma
	ld e,a			;ad52
	ld d,000h		;ad53   ; D a cero: solo cuenta E
	add hl,de			;ad55   ; 0xA683: a lo que se suma + DE
	ld e,(hl)			;ad56   ; E, byte bajo de la direccion leida
	inc hl			;ad57   ; HL al byte siguiente, que es el que toca
	ld d,(hl)			;ad58   ; D, byte alto de la direccion leida
	inc hl			;ad59   ; HL al byte siguiente, para la proxima
	ret			;ad5a   ; fin de dibujo_del_objeto
recorta_por_los_lados:		; Y por arriba
	ld a,0b8h		;ad5b
	cp c			;ad5d
	jr nc,recorta_por_los_lados_1		;ad5e   ; no: adelante, a 0xAD66
	ld a,c			;ad60
	neg		;ad61   ; A, con el signo cambiado
	add a,0b8h		;ad63   ; A + 0xB8
	ld c,a			;ad65
recorta_por_los_lados_1:
	ld a,0bfh		;ad66
	cp b			;ad68
	jr nc,recorta_por_los_lados_3		;ad69   ; no: adelante, a 0xAD84
	ld a,b			;ad6b
	neg		;ad6c   ; A, con el signo cambiado
	ld b,a			;ad6e
	sub l			;ad6f
	neg		;ad70   ; A, con el signo cambiado
	ld l,a			;ad72
	push hl			;ad73   ; guarda HL: el bucle lo gasta
	ld l,h			;ad74
	sla l		;ad75   ; L: x 2
	xor a			;ad77   ; A a cero, y sin acarreo
recorta_por_los_lados_2:
	add a,l			;ad78
	djnz recorta_por_los_lados_2		;ad79   ; repite desde 0xAD78, B vueltas
	ld l,a			;ad7b
	ld h,000h		;ad7c
	add hl,de			;ad7e   ; HL + DE
	ex de,hl			;ad7f   ; HL pasa a DE, y al reves
	pop hl			;ad80   ; HL otra vez: 0 vueltas
	ld b,000h		;ad81   ; 0 vueltas
	ret			;ad83   ; fin de recorta_por_los_lados
recorta_por_los_lados_3:
	ld a,l			;ad84
	add a,b			;ad85
	sub 0c0h		;ad86   ; A - 0xC0
	ret c			;ad88   ; sale de recorta_por_los_lados si hay acarreo
	sub l			;ad89
	neg		;ad8a   ; A, con el signo cambiado
	ld l,a			;ad8c
	ret			;ad8d   ; fin de recorta_por_los_lados
recorta_del_reves:		; Lo mismo, para las figuras al reves
	ld a,0bfh		;ad8e
	cp b			;ad90
	jr nc,recorta_del_reves_2		;ad91   ; no: adelante, a 0xADAC
	ld a,b			;ad93
	sub 0bfh		;ad94   ; A - 0xBF
	ld b,a			;ad96
	sub l			;ad97
	neg		;ad98   ; A, con el signo cambiado
	ld l,a			;ad9a
	push hl			;ad9b   ; guarda HL: el bucle lo gasta
	ld l,h			;ad9c
	ld h,000h		;ad9d
	sla l		;ad9f   ; L: x 2
	xor a			;ada1   ; A a cero, y sin acarreo
recorta_del_reves_1:
	add a,l			;ada2
	djnz recorta_del_reves_1		;ada3   ; repite desde 0xADA2, B vueltas
	ld l,a			;ada5
	add hl,de			;ada6   ; HL + DE
	ex de,hl			;ada7   ; HL pasa a DE, y al reves
	pop hl			;ada8   ; HL otra vez: 191 vueltas
	ld b,0bfh		;ada9   ; 191 vueltas
	ret			;adab   ; fin de recorta_del_reves
recorta_del_reves_2:
	ld a,l			;adac
	dec a			;adad
	sub b			;adae
	ret c			;adaf   ; sale de recorta_del_reves si hay acarreo
	sub l			;adb0
	neg		;adb1   ; A, con el signo cambiado
	ld l,a			;adb3
	ret			;adb4   ; fin de recorta_del_reves
lo_que_se_ve:		; Las casillas del plano que caben en la ventana
	ld a,(08e31h)		;adb5   ; la columna del plano
	dec a			;adb8   ; la columna del plano - 1
	sla a		;adb9   ; la columna del plano: x 2
	sla a		;adbb   ; la columna del plano: x 2
	ld l,a			;adbd   ; la columna del plano, a L
	ld a,(08e42h)		;adbe   ; el cuarto de loseta, de lado
	add a,l			;adc1   ; el cuarto de loseta, de lado + la columna del plano
	ld l,a			;adc2   ; el cuarto de loseta, a L
	add a,018h		;adc3   ; el cuarto de loseta + 0x18
	ld c,a			;adc5   ; el cuarto de loseta, a C
	ld a,(08e32h)		;adc6   ; la fila del plano
	dec a			;adc9   ; la fila del plano - 1
	sla a		;adca   ; la fila del plano: x 2
	sla a		;adcc   ; la fila del plano: x 2
	ld h,a			;adce   ; la fila del plano, a H
	ld a,(08e43h)		;adcf   ; el cuarto de loseta, a lo alto
	add a,h			;add2   ; el cuarto de loseta, a lo alto + la fila del plano
	ld h,a			;add3   ; el cuarto de loseta, a lo alto + la fila del plano, a H
	add a,018h		;add4   ; el cuarto de loseta, a lo alto + la fila del plano + 0x18
	ld b,a			;add6   ; el cuarto de loseta, a lo alto + la fila del plano, a B
	ret			;add7   ; fin de lo_que_se_ve
reparte_los_objetos:		; Al azar, entre los sitios de cada zona
	ld hl,09097h		;add8   ; parejas de columna y fila, zona por zona
	ld b,06ah		;addb   ; 106 vueltas
reparte_los_objetos_1:
	res 7,(hl)		;addd   ; quita el bit 7 de parejas de columna y fila, zona por zona
	inc hl			;addf   ; HL al byte siguiente de parejas de columna y fila, zona por zona
	inc hl			;ade0   ; HL al byte siguiente de parejas de columna y fila, zona por zona
	djnz reparte_los_objetos_1		;ade1   ; repite desde 0xADDD, 106 vueltas: los objetos
	ld hl,08ebbh		;ade3   ; los objetos
	ld de,08ebch		;ade6
	ld bc,000efh		;ade9   ; 239 bytes
	ld (hl),000h		;adec   ; 0, en los objetos
	ldir		;adee   ; copia los objetos
	ld a,00fh		;adf0   ; 0x0F, para el azar que cabe en esta lista
	ld (0ae91h),a		;adf2   ; guarda el azar que cabe en esta lista
	ld hl,0906fh		;adf5   ; la clase de cada objeto, en orden
	ld (08e51h),hl		;adf8   ; guarda la mascara del borde
	xor a			;adfb   ; A a cero, para un tercer apunte
	ld (08e4dh),a		;adfc   ; guarda un tercer apunte
	ld hl,09097h		;adff   ; parejas de columna y fila, zona por zona
	ld (08e4bh),hl		;ae02   ; guarda un apunte de paso
	ld b,00bh		;ae05
	ld ix,08ebbh		;ae07   ; los objetos
	call reparte_unos_cuantos		;ae0b   ; B objetos en los sitios de esta lista
	ld a,003h		;ae0e   ; 3, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae10   ; guarda el azar que cabe en esta lista
	ld b,004h		;ae13
	ld a,001h		;ae15   ; 1, para un tercer apunte
	ld (08e4dh),a		;ae17   ; guarda un tercer apunte
	ld hl,090b7h		;ae1a
	ld (08e4bh),hl		;ae1d   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae20   ; B objetos en los sitios de esta lista
	ld a,001h		;ae23   ; 1, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae25   ; guarda el azar que cabe en esta lista
	ld b,002h		;ae28
	ld hl,090bfh		;ae2a
	ld (08e4bh),hl		;ae2d   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae30   ; B objetos en los sitios de esta lista
	ld a,00fh		;ae33   ; 0x0F, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae35   ; guarda el azar que cabe en esta lista
	ld b,007h		;ae38
	ld a,002h		;ae3a   ; 2, para un tercer apunte
	ld (08e4dh),a		;ae3c   ; guarda un tercer apunte
	ld hl,090c3h		;ae3f
	ld (08e4bh),hl		;ae42   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae45   ; B objetos en los sitios de esta lista
	ld a,003h		;ae48   ; 3, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae4a   ; guarda el azar que cabe en esta lista
	ld b,003h		;ae4d   ; 3 vueltas
	ld hl,090e1h		;ae4f
	ld (08e4bh),hl		;ae52   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae55   ; B objetos en los sitios de esta lista
	ld a,003h		;ae58   ; 3, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae5a   ; guarda el azar que cabe en esta lista
	ld b,004h		;ae5d   ; 4 vueltas
	ld a,003h		;ae5f   ; 3, para un tercer apunte
	ld (08e4dh),a		;ae61   ; guarda un tercer apunte
	ld hl,090e9h		;ae64
	ld (08e4bh),hl		;ae67   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae6a   ; B objetos en los sitios de esta lista
	ld a,007h		;ae6d   ; 7, para el azar que cabe en esta lista
	ld (0ae91h),a		;ae6f   ; guarda el azar que cabe en esta lista
	ld b,008h		;ae72   ; 8 vueltas
	ld hl,090f1h		;ae74
	ld (08e4bh),hl		;ae77   ; guarda un apunte de paso
	call reparte_unos_cuantos		;ae7a   ; B objetos en los sitios de esta lista
	ld (08e55h),ix		;ae7d   ; guarda el final de la lista de objetos
	ret			;ae81   ; fin de reparte_los_objetos
reparte_unos_cuantos:		; B objetos en los sitios de esta lista
	ld hl,(08e51h)		;ae82   ; la mascara del borde
	ld a,(hl)			;ae85   ; lee la mascara del borde
	ld (ix+000h),a		;ae86   ; guarda que objeto es
	inc hl			;ae89   ; HL al byte siguiente de la mascara del borde
	ld (08e51h),hl		;ae8a   ; guarda la mascara del borde
reparte_unos_cuantos_1:
	call numero_al_azar		;ae8d   ; con la memoria como dado
	and 00fh		;ae90   ; el numero se escribe aqui desde 0xADF2 y 0xAE10 y 0xAE25: B objetos en los sitios de esta lista
	add a,a			;ae92   ; x 2: se escribe aqui desde
	ld hl,(08e4bh)		;ae93   ; un apunte de paso
	ld e,a			;ae96
	ld d,000h		;ae97   ; D a cero: solo cuenta E
	add hl,de			;ae99   ; un apunte de paso + DE
	ld a,(hl)			;ae9a   ; lee un apunte de paso
	bit 7,a		;ae9b   ; bit 7 de un apunte de paso?
	jr nz,reparte_unos_cuantos_1		;ae9d   ; si: atras, a 0xAE8D: con la memoria como dado
	set 7,(hl)		;ae9f   ; pone el bit 7 de un apunte de paso
	ld (ix+002h),a		;aea1   ; guarda fila del objeto
	dec hl			;aea4   ; HL, al byte de antes de un apunte de paso
	ld a,(hl)			;aea5   ; lee un apunte de paso
	ld (ix+001h),a		;aea6   ; guarda columna del objeto
	ld a,(08e4dh)		;aea9   ; un tercer apunte
	ld (ix+005h),a		;aeac   ; guarda en que zona esta
	ld a,(ix+000h)		;aeaf   ; que objeto es
	add a,a			;aeb2   ; x 4: que objeto es
	add a,a			;aeb3   ; x 4: que objeto es
	ld e,a			;aeb4   ; que objeto es + que objeto es + que objeto es +, a E
	ld d,000h		;aeb5   ; D a cero: solo cuenta E
	ld hl,0a685h		;aeb7   ; 0xA685: a lo que se suma
	add hl,de			;aeba   ; 0xA685: a lo que se suma + DE
	ld a,(hl)			;aebb   ; lee el byte que toca: ancho del objeto
	ld (ix+003h),a		;aebc   ; guarda ancho del objeto
	inc hl			;aebf   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;aec0   ; lee el byte que toca: alto del objeto
	ld (ix+004h),a		;aec1   ; guarda alto del objeto
	ld de,00006h		;aec4   ; 6: para sumarlo
	add ix,de		;aec7   ; IX, 6 mas: a lo que sigue
	djnz reparte_unos_cuantos		;aec9   ; repite desde 0xAE82, 8 vueltas: la mascara del borde
	ret			;aecb   ; fin de reparte_unos_cuantos
numero_al_azar:		; Con la memoria como dado
	push hl			;aecc   ; guarda HL: hace falta para otra cosa (el dado)
	ld hl,(08e53h)		;aecd   ; el dado
	ld a,h			;aed0   ; el dado, byte alto, a A
	and 01fh		;aed1   ; el dado, byte alto: solo los bits de 0x1F
	ld h,a			;aed3   ; el dado, byte alto, a H
	ld a,000h		;aed4   ; 0 menos L
	xor (hl)			;aed6   ; 0 menos L, comparado, bit a bit, con .
	inc hl			;aed7   ; HL al byte siguiente, que es el que toca
	xor (hl)			;aed8   ; 0 menos L, comparado, bit a bit, con .
	inc hl			;aed9   ; HL al byte siguiente, para la proxima
	add a,h			;aeda   ; 0 menos L + el dado, byte alto
	sub l			;aedb   ; 0 menos L + el dado, byte alto - L
	ld (08e53h),hl		;aedc   ; guarda el dado
	pop hl			;aedf   ; HL otra vez, como en 0xAECC
	ret			;aee0   ; fin de numero_al_azar
mira_lo_que_coge:		; Si esta encima de un objeto
	call casilla_del_pirata		;aee1   ; en el plano, par
	ld ix,08ebbh		;aee4   ; los objetos
mira_lo_que_coge_1:
	ld a,(ix+000h)		;aee8   ; que objeto es
	and a			;aeeb   ; es cero? (que objeto es)
	jr z,mira_lo_que_coge_2		;aeec   ; si: adelante, a 0xAF09
	cp 0ffh		;aeee   ; es 0xFF?
	ret z			;aef0   ; sale de mira_lo_que_coge si es igual
	ld a,(08e41h)		;aef1   ; la zona del barco
	cp (ix+005h)		;aef4   ; en que zona esta
	jr nz,mira_lo_que_coge_2		;aef7   ; no: adelante, a 0xAF09
	ld a,(ix+001h)		;aef9   ; columna del objeto
	res 0,a		;aefc   ; quita el bit 0 de columna del objeto
	cp l			;aefe   ; columna del objeto, contra L
	jr nz,mira_lo_que_coge_2		;aeff   ; no: adelante, a 0xAF09
	ld a,(ix+002h)		;af01   ; fila del objeto
	res 0,a		;af04   ; quita el bit 0 de fila del objeto
	cp h			;af06   ; fila del objeto, contra H
	jr z,lo_coge		;af07   ; si: segun lo que sea
mira_lo_que_coge_2:
	ld de,00006h		;af09   ; 6: para sumarlo
	add ix,de		;af0c   ; IX, 6 mas: a lo que sigue
	jr mira_lo_que_coge_1		;af0e   ; atras, a 0xAEE8: que objeto es
lo_coge:		; Segun lo que sea
	ld a,(ix+000h)		;af10   ; que objeto es
	cp 007h		;af13   ; que objeto es: 7?
	jr z,coge_una_vida		;af15   ; si: una calavera mas
	ld hl,0a43fh		;af17   ; el efecto pedido
	ld (hl),004h		;af1a   ; 4, en el efecto pedido
	cp 008h		;af1c   ; que objeto es: 8?
	jr z,coge_la_proteccion		;af1e   ; si: cien vueltas sin que le toquen
	cp 009h		;af20   ; que objeto es: 9?
	jp z,coge_el_mapa		;af22   ; si: Y se acaba el juego
	cp 006h		;af25   ; que objeto es: 6?
	jr z,coge_la_antorcha		;af27   ; si: la lleva en la mano hasta el canion de cubierta
	cp 004h		;af29   ; que objeto es: 4?
	ld (ix+000h),000h		;af2b   ; que objeto es, a cero
	jr nc,bebe		;af2f   ; no: con el 4, fuerza llena
	ld (08e27h),a		;af31   ; guarda el arma
	cp 001h		;af34   ; que objeto es: 1?
	jp nz,coge_otra_arma		;af36   ; no: no gasta balas
	ld a,030h		;af39   ; 0x30, para las balas de la pistola
	ld (08e29h),a		;af3b   ; guarda las balas de la pistola
	call pinta_las_balas		;af3e   ; dos cifras
	ld a,(08e3eh)		;af41   ; las pistolas cogidas
	inc a			;af44   ; las pistolas cogidas + 1
	ld (08e3eh),a		;af45   ; guarda las pistolas cogidas
	ld a,001h		;af48
	jp pinta_el_arma		;af4a   ; en el marcador, si no hay proteccion
coge_otra_arma:		; No gasta balas
	xor a			;af4d   ; A a cero, para las balas de la pistola
	ld (08e29h),a		;af4e   ; guarda las balas de la pistola
	call pinta_las_balas		;af51   ; dos cifras
	ld a,002h		;af54
	jp pinta_el_arma		;af56   ; en el marcador, si no hay proteccion
bebe:		; Con el 4, fuerza llena; el 5 lleva el mismo dibujo y emborracha
	jr nz,bebe_1		;af59   ; no: adelante, a 0xAF63: lo que le dura la borrachera
	ld a,0c0h		;af5b   ; 0xC0, para la fuerza
	ld (08e25h),a		;af5d   ; guarda la fuerza
	jp pinta_las_botellas		;af60   ; seis
bebe_1:
	ld a,014h		;af63   ; 0x14, para lo que le dura la borrachera
	ld (08e28h),a		;af65   ; guarda lo que le dura la borrachera
	ret			;af68   ; fin de bebe
coge_la_antorcha:		; La lleva en la mano hasta el canion de cubierta
	ld a,0ffh		;af69   ; 0xFF, para la antorcha
	ld (08e58h),a		;af6b   ; guarda la antorcha, 255 en la mano, y luego los pasos del canionazo
	ld (ix+000h),000h		;af6e   ; que objeto es, a cero
	ret			;af72   ; fin de coge_la_antorcha
coge_una_vida:		; Una calavera mas
	ld a,(08e26h)		;af73   ; las vidas
	inc a			;af76   ; las vidas + 1
	ld (08e26h),a		;af77   ; guarda las vidas
	ld (ix+000h),000h		;af7a   ; que objeto es, a cero
	ld de,0bafeh		;af7e
	cp 002h		;af81   ; las vidas: 2?
	jr z,coge_una_vida_1		;af83   ; si: adelante, a 0xAF8F: el efecto pedido
	ld de,0bb7eh		;af85
	cp 001h		;af88   ; las vidas: 1?
	jr z,coge_una_vida_1		;af8a   ; si: adelante, a 0xAF8F: el efecto pedido
	ld de,0ba7eh		;af8c   ; una por cada numero de calaveras
coge_una_vida_1:
	ld hl,04690h		;af8f
	ld bc,02004h		;af92
	ld a,003h		;af95   ; 3, para el efecto pedido
	ld (0a43fh),a		;af97   ; guarda el efecto pedido
	jp pinta_un_dibujo		;af9a   ; B columnas y C lineas de DE, en HL de la VRAM
coge_la_proteccion:		; Cien vueltas sin que le toquen
	ld a,064h		;af9d   ; 0x64, para lo que dura la proteccion
	ld (08e3ch),a		;af9f   ; guarda lo que dura la proteccion
	ld (ix+000h),000h		;afa2   ; que objeto es, a cero
	ld a,008h		;afa6
	jp pinta_ese_objeto		;afa8   ; en el marcador
coge_el_mapa:		; Y se acaba el juego
	call monta_la_ventana		;afab   ; siete por siete losetas del plano, al bufer
	call mueve_a_los_enemigos		;afae   ; los nueve
	call mueve_las_balas		;afb1   ; las doce
	call pinta_al_pirata		;afb4   ; segun hacia donde mira y su paso
	call ensenia_la_ventana		;afb7   ; los tres tercios del bufer, a la VRAM
	call calla_las_tres_voces		;afba   ; las tres, a una partitura vacia
	call espera_larga		;afbd   ; diez esperas
	call borra_la_pantalla		;afc0   ; los colores a negro
	ld hl,04000h		;afc3
	ld de,003e8h		;afc6
	ld bc,01800h		;afc9
	call guarda_la_pantalla		;afcc   ; de la VRAM a la memoria
	ld de,0a369h		;afcf
	ld hl,04800h		;afd2
	call escribe		;afd5   ; un texto
	call espera_larga		;afd8   ; diez esperas
	call borra_la_pantalla		;afdb   ; los colores a negro
	call ensenia_la_isla_del_tesoro		;afde   ; A pantalla completa
	ld de,0a358h		;afe1
	ld hl,05238h		;afe4
	call escribe		;afe7   ; un texto
	call espera_que_suelten		;afea   ; hasta que no haya ninguna
	call espera_una_tecla		;afed   ; hasta que haya alguna
	call borra_la_pantalla		;aff0   ; los colores a negro
	ld hl,003e8h		;aff3
	ld de,04000h		;aff6
	ld bc,01800h		;aff9
	call repon_la_pantalla		;affc   ; de la memoria a la VRAM
	jp partida_nueva		;afff   ; menu, y todo a su sitio
espera_larga:		; Diez esperas
	ld b,00ah		;b002   ; 10 vueltas
espera_larga_1:
	push bc			;b004   ; guarda BC mientras llama a espera
	call espera		;b005   ; copia la memoria sobre si misma
	pop bc			;b008   ; BC otra vez, como en 0xB004
	djnz espera_larga_1		;b009   ; repite desde 0xB004, 10 vueltas
	ret			;b00b   ; fin de espera_larga
suelto_sale_del_juego:		; Recupera la pila del principio y vuelve; nadie la llama
	di			;b00c   ; sin interrupciones mientras: la pila del BASIC
	ld sp,(09667h)		;b00d   ; la pila del BASIC
	ret			;b011   ; fin de suelto_sale_del_juego
pon_las_trampas:		; En el plano, y su aguante al azar
	ld hl,0c1cbh		;b012   ; la loseta de la pasarela en el plano
	ld (hl),02fh		;b015   ; 0x2F, en la loseta de la pasarela en el plano
	ld ix,09100h		;b017   ; las trampas
	ld hl,09179h		;b01b   ; lo que duran sus tres pasos
pon_las_trampas_1:
	ld a,(ix+000h)		;b01e   ; zona de la trampa
	cp 0ffh		;b021   ; es 0xFF? (zona de la trampa)
	ret z			;b023   ; sale de pon_las_trampas si es igual (zona de la trampa)
	ld e,a			;b024   ; zona de la trampa, a E
	ld d,000h		;b025   ; D a cero: solo cuenta E
	push hl			;b027   ; guarda HL mientras llama a loseta_del_plano
	ld hl,08e63h		;b028   ; los anchos de las zonas
	add hl,de			;b02b   ; los anchos de las zonas + DE
	ld a,(hl)			;b02c   ; lee los anchos de las zonas
	ld (08e44h),a		;b02d   ; guarda el ancho del plano
	sla e		;b030   ; x 2: el ancho del plano
	ld d,000h		;b032   ; D a cero: solo cuenta E
	ld hl,08e5bh		;b034   ; los planos de las zonas
	add hl,de			;b037   ; los planos de las zonas + DE
	ld a,(hl)			;b038   ; lee los planos de las zonas
	inc hl			;b039   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;b03a   ; H, de los planos de las zonas
	ld l,a			;b03b   ; los planos de las zonas, a L
	ld c,(ix+001h)		;b03c   ; columna de la trampa
	ld b,(ix+002h)		;b03f   ; fila de la trampa
	call loseta_del_plano		;b042   ; HL, la casilla B, C del plano HL
	inc hl			;b045   ; HL al byte siguiente, que es el que toca
	ld (hl),023h		;b046
	pop hl			;b048   ; HL otra vez: lo que tarda en crujir
	ld a,(hl)			;b049   ; lee el byte que toca: lo que tarda en crujir
	ld (ix+003h),a		;b04a   ; guarda lo que tarda en crujir
	inc hl			;b04d   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b04e   ; lee el byte que toca: lo que tarda en abrirse
	ld (ix+004h),a		;b04f   ; guarda lo que tarda en abrirse
	inc hl			;b052   ; HL al byte siguiente, que es el que toca
	ld a,(hl)			;b053   ; lee el byte que toca: lo que tarda en ceder
	ld (ix+005h),a		;b054   ; guarda lo que tarda en ceder
	inc hl			;b057   ; HL al byte siguiente, para la proxima
	ld de,00006h		;b058   ; 6: para sumarlo
	add ix,de		;b05b   ; IX, 6 mas: a lo que sigue
	jr pon_las_trampas_1		;b05d   ; atras, a 0xB01E: zona de la trampa
pisa_una_trampa:		; Cruje, se abre y se cae
	ld a,(08e23h)		;b05f   ; la X del pirata
	srl a		;b062   ; entre 8: la X del pirata
	srl a		;b064   ; entre 8: la X del pirata
	srl a		;b066   ; entre 8: la X del pirata
	inc a			;b068   ; la X del pirata + 1
	ld c,a			;b069   ; la X del pirata, a C
	ld a,(08e42h)		;b06a   ; el cuarto de loseta, de lado
	add a,c			;b06d   ; el cuarto de loseta, de lado + la X del pirata
	ld c,a			;b06e   ; el cuarto de loseta, de lado + la X del pirata, a C
	and 003h		;b06f   ; el cuarto de loseta, de lado + la X del pirata: solo los bits de 3
	cp 001h		;b071   ; el cuarto de loseta, de lado + la X del pirata: 1?
	jr z,pisa_una_trampa_1		;b073   ; si: adelante, a 0xB078: la columna del plano
	cp 002h		;b075   ; el cuarto de loseta, de lado + la X del pirata: 2?
	ret nz			;b077   ; sale de pisa_una_trampa si no es igual
pisa_una_trampa_1:
	srl c		;b078   ; el cuarto de loseta, de lado + la X del pirata: entre 2
	srl c		;b07a   ; el cuarto de loseta, de lado + la X del pirata: entre 2
	ld a,(08e31h)		;b07c   ; la columna del plano
	add a,c			;b07f   ; la columna del plano + el cuarto de loseta
	ld c,a			;b080   ; la columna del plano + el cuarto de loseta, a C
	ld a,(08e24h)		;b081   ; la Y del pirata
	srl a		;b084   ; entre 8: la Y del pirata
	srl a		;b086   ; entre 8: la Y del pirata
	srl a		;b088   ; entre 8: la Y del pirata
	inc a			;b08a   ; la Y del pirata + 1
	ld b,a			;b08b   ; la Y del pirata, a B
	ld a,(08e43h)		;b08c   ; el cuarto de loseta, a lo alto
	add a,b			;b08f   ; el cuarto de loseta, a lo alto + la Y del pirata
	ld b,a			;b090   ; el cuarto de loseta, a lo alto + la Y del pirata, a B
	and 003h		;b091   ; el cuarto de loseta, a lo alto + la Y del pirata: solo los bits de 3
	cp 001h		;b093   ; el cuarto de loseta, a lo alto + la Y del pirata: 1?
	jr z,pisa_una_trampa_2		;b095   ; si: adelante, a 0xB09A: la fila del plano
	cp 002h		;b097   ; el cuarto de loseta, a lo alto + la Y del pirata: 2?
	ret nz			;b099   ; sale de pisa_una_trampa si no es igual
pisa_una_trampa_2:
	srl b		;b09a   ; el cuarto de loseta, a lo alto + la Y del pirata: entre 2
	srl b		;b09c   ; el cuarto de loseta, a lo alto + la Y del pirata: entre 2
	ld a,(08e32h)		;b09e   ; la fila del plano
	add a,b			;b0a1   ; la fila del plano + el cuarto de loseta
	ld b,a			;b0a2   ; la fila del plano + el cuarto de loseta, a B
	ld ix,09100h		;b0a3   ; las trampas
busca_la_trampa:		; La de esta casilla
	ld a,(ix+000h)		;b0a7   ; zona de la trampa
	cp 0ffh		;b0aa   ; es 0xFF? (zona de la trampa)
	ret z			;b0ac   ; sale de busca_la_trampa si es igual (zona de la trampa)
	ld a,(08e41h)		;b0ad   ; la zona del barco
	cp (ix+000h)		;b0b0   ; zona de la trampa
	jr nz,cambia_la_loseta_3		;b0b3   ; no: adelante, a 0xB110
	ld a,(ix+001h)		;b0b5   ; columna de la trampa
	cp c			;b0b8   ; columna de la trampa, contra C
	jp nz,cambia_la_loseta_3		;b0b9   ; no: adelante, a 0xB110
	ld a,(ix+002h)		;b0bc   ; fila de la trampa
	cp b			;b0bf   ; fila de la trampa, contra B
	jr nz,cambia_la_loseta_3		;b0c0   ; no: adelante, a 0xB110
	ld a,(ix+003h)		;b0c2   ; lo que tarda en crujir
	and a			;b0c5   ; es cero? (lo que tarda en crujir)
	jr z,cambia_la_loseta_1		;b0c6   ; si: adelante, a 0xB0ED: lo que tarda en abrirse
	dec a			;b0c8
	ld (ix+003h),a		;b0c9   ; guarda lo que tarda en crujir
	and a			;b0cc   ; mira si A es cero
	ret nz			;b0cd   ; sale de busca_la_trampa si no es cero: lo que tarda en crujir
	ld a,021h		;b0ce
cambia_la_loseta:		; La que se ve en el plano
	ex af,af'			;b0d0   ; guarda A en el otro juego: la zona del barco
	ld a,(08e41h)		;b0d1   ; la zona del barco
	add a,a			;b0d4   ; x 2: la zona del barco
	ld e,a			;b0d5   ; la zona del barco + la zona del barco, a E
	ld d,000h		;b0d6   ; D a cero: solo cuenta E
	ld hl,08e5bh		;b0d8   ; los planos de las zonas
	add hl,de			;b0db   ; los planos de las zonas + DE
	ld a,(hl)			;b0dc   ; lee los planos de las zonas
	inc hl			;b0dd   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;b0de   ; H, de los planos de las zonas
	ld l,a			;b0df   ; los planos de las zonas, a L
	ld c,(ix+001h)		;b0e0   ; columna de la trampa
	ld b,(ix+002h)		;b0e3   ; fila de la trampa
	call loseta_del_plano		;b0e6   ; HL, la casilla B, C del plano HL
	inc hl			;b0e9   ; HL al byte siguiente, que es el que toca
	ex af,af'			;b0ea   ; recupera el A guardado
	ld (hl),a			;b0eb   ; lo guarda donde apunta HL: HL, la casilla B, C del plano HL
	ret			;b0ec   ; fin de cambia_la_loseta
cambia_la_loseta_1:
	ld a,(ix+004h)		;b0ed   ; lo que tarda en abrirse
	and a			;b0f0   ; es cero? (lo que tarda en abrirse)
	jr z,cambia_la_loseta_2		;b0f1   ; si: adelante, a 0xB0FD: lo que tarda en ceder
	dec a			;b0f3
	ld (ix+004h),a		;b0f4   ; guarda lo que tarda en abrirse
	and a			;b0f7   ; mira si A es cero
	ret nz			;b0f8   ; sale de cambia_la_loseta si no es cero: lo que tarda en abrirse
	ld a,026h		;b0f9
	jr cambia_la_loseta		;b0fb   ; la que se ve en el plano
cambia_la_loseta_2:
	ld a,(ix+005h)		;b0fd   ; lo que tarda en ceder
	and a			;b100   ; es cero? (lo que tarda en ceder)
	jr z,se_cae_por_ella		;b101   ; si: A la zona de abajo
	dec a			;b103
	ld (ix+005h),a		;b104   ; guarda lo que tarda en ceder
	and a			;b107   ; mira si A es cero
	ret nz			;b108   ; sale de cambia_la_loseta si no es cero: lo que tarda en ceder
	call se_cae_por_ella		;b109   ; A la zona de abajo
	ld a,025h		;b10c
	jr cambia_la_loseta		;b10e   ; la que se ve en el plano
cambia_la_loseta_3:
	ld de,00006h		;b110   ; 6: para sumarlo
	add ix,de		;b113   ; IX, 6 mas: a lo que sigue
	jr busca_la_trampa		;b115   ; la de esta casilla
se_cae_por_ella:		; A la zona de abajo
	ld a,(08e38h)		;b117   ; los pasos de la caida
	and a			;b11a   ; es cero? (los pasos de la caida)
	ret nz			;b11b   ; sale de se_cae_por_ella si no es cero: los pasos de la caida
	ld (08e39h),a		;b11c   ; guarda si cae por una trampa
	ld a,00ah		;b11f   ; 0x0A, para los pasos de la caida
	ld (08e38h),a		;b121   ; guarda los pasos de la caida
	ld a,(08e23h)		;b124   ; la X del pirata
	and 0f8h		;b127   ; la X del pirata: solo los bits de 0xF8
	ld (08e23h),a		;b129   ; guarda la X del pirata
	ld a,(08e24h)		;b12c   ; la Y del pirata
	and 0f8h		;b12f   ; la Y del pirata: solo los bits de 0xF8
	ld (08e24h),a		;b131   ; guarda la Y del pirata
	ld hl,09669h		;b134   ; que dibujo va en cada uno
	ld (08e3ah),hl		;b137   ; guarda por donde va la caida
	ld a,001h		;b13a   ; 1, para el efecto pedido
	ld (0a43fh),a		;b13c   ; guarda el efecto pedido
	ret			;b13f   ; fin de se_cae_por_ella
se_ha_alejado:		; El enemigo deja el sitio a otro
	ld a,030h		;b140
	cp c			;b142
	jr nc,se_ha_alejado_1		;b143   ; no: adelante, a 0xB14A
	ld a,c			;b145
	cp 0e8h		;b146   ; 0xE8?
	jr c,se_ha_alejado_2		;b148   ; si: adelante, a 0xB152: que enemigo es
se_ha_alejado_1:
	ld a,030h		;b14a
	cp b			;b14c
	ret nc			;b14d   ; sale de se_ha_alejado si es mayor o igual
	ld a,b			;b14e
	cp 0e8h		;b14f   ; 0xE8?
	ret nc			;b151   ; sale de se_ha_alejado si es mayor o igual
se_ha_alejado_2:
	ld (ix+000h),000h		;b152   ; que enemigo es, o los pasos de su caida, a cero
	ld a,(08e37h)		;b156   ; los enemigos que faltan por salir
	inc a			;b159   ; los enemigos que faltan por salir + 1
	ld (08e37h),a		;b15a   ; guarda los enemigos que faltan por salir
	ret			;b15d   ; fin de se_ha_alejado
saca_enemigos:		; Por los bordes, mientras falten
	ld b,009h		;b15e   ; 9 vueltas
	ld ix,0900ch		;b160   ; los enemigos
saca_enemigos_1:
	push bc			;b164   ; guarda BC: hace falta para otra cosa (que enemigo es, o los pasos de su caida)
saca_enemigos_2:
	ld a,(ix+000h)		;b165   ; que enemigo es, o los pasos de su caida
	and a			;b168   ; es cero? (que enemigo es, o los pasos de su caida)
	jr z,saca_enemigos_4		;b169   ; si: adelante, a 0xB174: los enemigos que faltan por salir
saca_enemigos_3:
	ld de,00007h		;b16b   ; 7: para sumarlo
	add ix,de		;b16e   ; IX, 7 mas: a lo que sigue
	pop bc			;b170   ; BC otra vez, como en 0xB164
	djnz saca_enemigos_1		;b171   ; repite desde 0xB164, 9 vueltas: que enemigo es, o los pasos de su caida
	ret			;b173   ; fin de saca_enemigos
saca_enemigos_4:
	ld a,(08e37h)		;b174   ; los enemigos que faltan por salir
	and a			;b177   ; es cero? (los enemigos que faltan por salir)
	jr nz,saca_enemigos_5		;b178   ; no: adelante, a 0xB17C: los enemigos que faltan por salir
	pop bc			;b17a   ; saca BC, que se guardo antes de llegar aqui
	ret			;b17b   ; fin de saca_enemigos
saca_enemigos_5:
	dec a			;b17c
	ld (08e37h),a		;b17d   ; guarda los enemigos que faltan por salir
	ex af,af'			;b180   ; guarda A en el otro juego: con la memoria como dado
	ld a,b			;b181   ; 9 vueltas, a A
	ex af,af'			;b182   ; recupera el A guardado: con la memoria como dado
	call numero_al_azar		;b183   ; con la memoria como dado
	bit 0,a		;b186   ; bit 0 de A?
	jr z,saca_enemigos_8		;b188   ; no: adelante, a 0xB19E: con la memoria como dado
	bit 1,a		;b18a   ; bit 1 de A?
	jr z,saca_enemigos_7		;b18c   ; no: adelante, a 0xB19A
	ld b,0f6h		;b18e
saca_enemigos_6:
	call numero_al_azar		;b190   ; con la memoria como dado
	and 03fh		;b193   ; A: solo los bits de 0x3F
	sub 014h		;b195   ; A - 0x14
	ld c,a			;b197
	jr saca_enemigos_11		;b198   ; adelante, a 0xB1B2: en esas casillas
saca_enemigos_7:
	ld b,022h		;b19a
	jr saca_enemigos_6		;b19c   ; atras, a 0xB190: con la memoria como dado
saca_enemigos_8:
	bit 1,a		;b19e   ; bit 1 de A?
	jr z,saca_enemigos_10		;b1a0   ; no: adelante, a 0xB1AE
	ld c,022h		;b1a2
saca_enemigos_9:
	call numero_al_azar		;b1a4   ; con la memoria como dado
	and 03fh		;b1a7   ; A: solo los bits de 0x3F
	sub 014h		;b1a9   ; A - 0x14
	ld b,a			;b1ab
	jr saca_enemigos_11		;b1ac   ; adelante, a 0xB1B2: en esas casillas
saca_enemigos_10:
	ld c,0f6h		;b1ae
	jr saca_enemigos_9		;b1b0   ; atras, a 0xB1A4: con la memoria como dado
saca_enemigos_11:
	call no_hay_otro_enemigo		;b1b2   ; en esas casillas
	jr nc,saca_enemigos_2		;b1b5   ; no: atras, a 0xB165: que enemigo es, o los pasos de su caida
	ld (ix+001h),c		;b1b7   ; guarda columna del enemigo
	ld (ix+002h),b		;b1ba   ; guarda fila del enemigo
	call numero_al_azar		;b1bd   ; con la memoria como dado
	and 001h		;b1c0   ; A: solo los bits de 1
	inc a			;b1c2
	ld (ix+000h),a		;b1c3   ; guarda que enemigo es, o los pasos de su caida
	ld (ix+003h),000h		;b1c6   ; sus cuartos de casilla y su dibujo, a cero
	ld (ix+005h),000h		;b1ca   ; lo que falta para que tire, a cero
	call mira_hacia_el_pirata		;b1ce   ; el rumbo del enemigo
	jr saca_enemigos_3		;b1d1   ; atras, a 0xB16B
mira_hacia_el_pirata:		; El rumbo del enemigo
	ld b,(ix+002h)		;b1d3   ; fila del enemigo
	ld a,018h		;b1d6
	add a,b			;b1d8   ; A + fila del enemigo
	ld b,a			;b1d9
	ld a,(08e24h)		;b1da   ; la Y del pirata
	srl a		;b1dd   ; entre 8: la Y del pirata
	srl a		;b1df   ; entre 8: la Y del pirata
	srl a		;b1e1   ; entre 8: la Y del pirata
	add a,018h		;b1e3   ; la Y del pirata + 0x18
	ld e,a			;b1e5   ; la Y del pirata, a E
	ld c,(ix+001h)		;b1e6   ; columna del enemigo
	ld a,018h		;b1e9
	add a,c			;b1eb   ; A + columna del enemigo
	ld c,a			;b1ec
	ld a,(08e23h)		;b1ed   ; la X del pirata
	srl a		;b1f0   ; entre 8: la X del pirata
	srl a		;b1f2   ; entre 8: la X del pirata
	srl a		;b1f4   ; entre 8: la X del pirata
	add a,018h		;b1f6   ; la X del pirata + 0x18
	cp c			;b1f8   ; la X del pirata, contra C
	ld a,e			;b1f9   ; la Y del pirata, a A
	jr z,mira_hacia_el_pirata_2		;b1fa   ; si: adelante, a 0xB218: hacia donde va
	jr c,mira_hacia_el_pirata_1		;b1fc   ; si: adelante, a 0xB20B
	cp b			;b1fe   ; la Y del pirata, contra B
	ld a,001h		;b1ff
	jr z,mira_hacia_el_pirata_3		;b201   ; si: adelante, a 0xB224: hacia donde va
	ld a,004h		;b203
	jr c,mira_hacia_el_pirata_3		;b205   ; si: adelante, a 0xB224: hacia donde va
	ld a,005h		;b207
	jr mira_hacia_el_pirata_3		;b209   ; adelante, a 0xB224: hacia donde va
mira_hacia_el_pirata_1:
	cp b			;b20b   ; la Y del pirata, contra B
	ld a,003h		;b20c
	jr z,mira_hacia_el_pirata_3		;b20e   ; si: adelante, a 0xB224: hacia donde va
	ld a,007h		;b210
	jr c,mira_hacia_el_pirata_3		;b212   ; si: adelante, a 0xB224: hacia donde va
	ld a,006h		;b214
	jr mira_hacia_el_pirata_3		;b216   ; adelante, a 0xB224: hacia donde va
mira_hacia_el_pirata_2:
	cp b			;b218   ; la Y del pirata, contra B
	ld a,(ix+004h)		;b219   ; hacia donde va
	jr z,mira_hacia_el_pirata_3		;b21c   ; si: adelante, a 0xB224: hacia donde va
	ld a,000h		;b21e   ; 0, para hacia donde va
	jr c,mira_hacia_el_pirata_3		;b220   ; si: adelante, a 0xB224: hacia donde va
	ld a,002h		;b222   ; 2, para hacia donde va
mira_hacia_el_pirata_3:
	ld (ix+004h),a		;b224   ; guarda hacia donde va
	ret			;b227   ; fin de mira_hacia_el_pirata
mueve_a_los_enemigos:		; Los nueve
	ld ix,0900ch		;b228   ; los enemigos
	ld a,009h		;b22c
mueve_a_los_enemigos_1:
	ex af,af'			;b22e   ; guarda A en el otro juego: que enemigo es, o los pasos de su caida
	ld a,(ix+000h)		;b22f   ; que enemigo es, o los pasos de su caida
	cp 001h		;b232   ; que enemigo es, o los pasos de su caida: 1?
	jr z,enemigo_a_pie		;b234   ; si: de cerca
	cp 002h		;b236   ; que enemigo es, o los pasos de su caida: 2?
	jp z,enemigo_que_tira		;b238   ; si: el otro
	and a			;b23b   ; es cero? (que enemigo es, o los pasos de su caida)
	jp nz,cae_el_enemigo		;b23c   ; no: sus ultimas imagenes
mueve_a_los_enemigos_2:
	ld de,00007h		;b23f   ; 7: para sumarlo
	add ix,de		;b242   ; IX, 7 mas: a lo que sigue
	ex af,af'			;b244   ; recupera el A guardado
	dec a			;b245
	jr nz,mueve_a_los_enemigos_1		;b246   ; no: atras, a 0xB22E: que enemigo es, o los pasos de su caida
	ret			;b248   ; fin de mueve_a_los_enemigos
enemigo_a_pie:		; De cerca
	ld a,080h		;b249   ; 0x80, para otro apunte de paso
	ld (08e4ch),a		;b24b   ; guarda otro apunte de paso
	ld a,020h		;b24e   ; 0x20, para un tercer apunte
	ld (08e4dh),a		;b250   ; guarda un tercer apunte
	ld a,(ix+006h)		;b253   ; lo que falta para cambiar de rumbo
	dec a			;b256   ; lo que falta para cambiar de rumbo - 1
	and 03fh		;b257   ; lo que falta para cambiar de rumbo: solo los bits de 0x3F
	ld (ix+006h),a		;b259   ; guarda lo que falta para cambiar de rumbo
	push af			;b25c   ; guarda A y banderas mientras llama a mira_hacia_el_pirata
	call z,mira_hacia_el_pirata		;b25d   ; el rumbo del enemigo
	pop af			;b260   ; A y banderas otra vez: con la memoria como dado
	jr nz,enemigo_a_pie_1		;b261   ; no: adelante, a 0xB26B: dos clases
	call numero_al_azar		;b263   ; con la memoria como dado
	and 03fh		;b266   ; A: solo los bits de 0x3F
	ld (ix+006h),a		;b268   ; guarda lo que falta para cambiar de rumbo
enemigo_a_pie_1:
	ld a,003h		;b26b
	ld hl,0b410h		;b26d   ; dos clases
da_un_paso:		; Si no choca
	push hl			;b270   ; guarda HL mientras llama a no_hay_pared
	push af			;b271   ; guarda A y banderas mientras llama a no_hay_pared
	ld c,(ix+001h)		;b272   ; columna del enemigo
	ld b,(ix+002h)		;b275   ; fila del enemigo
	call no_hay_pared		;b278   ; en esas casillas
	jr c,da_un_paso_1		;b27b   ; si: adelante, a 0xB286: otro apunte de paso
	ld (ix+000h),000h		;b27d   ; que enemigo es, o los pasos de su caida, a cero
	pop af			;b281   ; A y banderas otra vez, como en 0xB271
	pop hl			;b282   ; HL otra vez, como en 0xB270
	jp mueve_a_los_enemigos_2		;b283   ; atras, a 0xB23F
da_un_paso_1:
	ld hl,08e4ch		;b286   ; otro apunte de paso
	ld a,(ix+003h)		;b289   ; sus cuartos de casilla y su dibujo
	ld (08e4bh),a		;b28c   ; guarda un apunte de paso
	ld a,(ix+004h)		;b28f   ; hacia donde va
	cp 000h		;b292   ; hacia donde va: 0?
	jr nz,da_un_paso_2		;b294   ; no: adelante, a 0xB29B: un cuarto de casilla
	call paso_hacia_arriba		;b296   ; un cuarto de casilla
	jr da_un_paso_9		;b299   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_2:
	cp 001h		;b29b   ; hacia donde va: 1?
	jr nz,da_un_paso_3		;b29d   ; no: adelante, a 0xB2A4: un cuarto de casilla
	call paso_a_la_derecha		;b29f   ; un cuarto de casilla
	jr da_un_paso_9		;b2a2   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_3:
	cp 002h		;b2a4   ; hacia donde va: 2?
	jr nz,da_un_paso_4		;b2a6   ; no: adelante, a 0xB2AD: un cuarto de casilla
	call paso_hacia_abajo		;b2a8   ; un cuarto de casilla
	jr da_un_paso_9		;b2ab   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_4:
	cp 003h		;b2ad   ; hacia donde va: 3?
	jr nz,da_un_paso_5		;b2af   ; no: adelante, a 0xB2B6: un cuarto de casilla
	call paso_a_la_izquierda		;b2b1   ; un cuarto de casilla
	jr da_un_paso_9		;b2b4   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_5:
	cp 004h		;b2b6   ; hacia donde va: 4?
	jr nz,da_un_paso_6		;b2b8   ; no: adelante, a 0xB2C2: un cuarto de casilla
	call paso_a_la_derecha		;b2ba   ; un cuarto de casilla
	call paso_hacia_arriba		;b2bd   ; un cuarto de casilla
	jr da_un_paso_9		;b2c0   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_6:
	cp 005h		;b2c2   ; hacia donde va: 5?
	jr nz,da_un_paso_7		;b2c4   ; no: adelante, a 0xB2CE: un cuarto de casilla
	call paso_a_la_derecha		;b2c6   ; un cuarto de casilla
	call paso_hacia_abajo		;b2c9   ; un cuarto de casilla
	jr da_un_paso_9		;b2cc   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_7:
	cp 006h		;b2ce   ; hacia donde va: 6?
	jr nz,da_un_paso_8		;b2d0   ; no: adelante, a 0xB2DA: un cuarto de casilla
	call paso_a_la_izquierda		;b2d2   ; un cuarto de casilla
	call paso_hacia_abajo		;b2d5   ; un cuarto de casilla
	jr da_un_paso_9		;b2d8   ; adelante, a 0xB2E0: lo que falta para que tire
da_un_paso_8:
	call paso_a_la_izquierda		;b2da   ; un cuarto de casilla
	call paso_hacia_arriba		;b2dd   ; un cuarto de casilla
da_un_paso_9:
	ld a,(ix+005h)		;b2e0   ; lo que falta para que tire
	inc a			;b2e3   ; lo que falta para que tire + 1
	pop hl			;b2e4   ; saca HL, que se guardo antes de llegar aqui
	and h			;b2e5   ; lo que falta para que tire, solo lo comun con H
	ld (ix+005h),a		;b2e6   ; guarda lo que falta para que tire
	call z,dispara_un_enemigo		;b2e9   ; si esta en su linea
	pop hl			;b2ec   ; saca HL, que se guardo antes de llegar aqui
	call se_ha_alejado		;b2ed   ; el enemigo deja el sitio a otro
	jp c,mueve_a_los_enemigos_2		;b2f0   ; si: atras, a 0xB23F
	push hl			;b2f3   ; guarda HL mientras llama a cabe_ahi
	call cabe_ahi		;b2f4   ; ni pared ni otro enemigo
	pop hl			;b2f7   ; HL otra vez: sus cuartos de casilla y su dibujo
	ld a,(ix+003h)		;b2f8   ; sus cuartos de casilla y su dibujo
	jr c,da_un_paso_10		;b2fb   ; si: adelante, a 0xB314: columna del enemigo
	ld a,014h		;b2fd   ; 0x14, para lo que falta para cambiar de rumbo
	ld (ix+006h),a		;b2ff   ; guarda lo que falta para cambiar de rumbo
	ld a,r		;b302   ; un numero al azar: el registro R
	and 007h		;b304   ; un numero al azar: solo los bits de 7
	ld (ix+004h),a		;b306   ; guarda hacia donde va
	ld c,(ix+001h)		;b309   ; columna del enemigo
	ld b,(ix+002h)		;b30c   ; fila del enemigo
	ld a,(08e4bh)		;b30f   ; un apunte de paso
	jr da_un_paso_11		;b312   ; adelante, a 0xB326: sus cuartos de casilla y su dibujo
da_un_paso_10:
	ld (ix+001h),c		;b314   ; guarda columna del enemigo
	ld (ix+002h),b		;b317   ; guarda fila del enemigo
	and 003h		;b31a   ; sus cuartos de casilla y su dibujo: solo los bits de 3
	inc a			;b31c   ; sus cuartos de casilla y su dibujo + 1
	and 003h		;b31d   ; sus cuartos de casilla y su dibujo: solo los bits de 3
	ld e,a			;b31f   ; sus cuartos de casilla y su dibujo, a E
	ld a,(ix+003h)		;b320   ; sus cuartos de casilla y su dibujo
	and 0fch		;b323   ; sus cuartos de casilla y su dibujo: solo los bits de 0xFC
	or e			;b325   ; sus cuartos de casilla y su dibujo, junto con sus cuartos de casilla y su dibujo
da_un_paso_11:
	ld (ix+003h),a		;b326   ; guarda sus cuartos de casilla y su dibujo
	and 003h		;b329   ; sus cuartos de casilla y su dibujo: solo los bits de 3
	ld (08e4bh),a		;b32b   ; guarda un apunte de paso
	ld a,c			;b32e
	cp 0feh		;b32f   ; 0xFE?
	cp 017h		;b331   ; 0x17?
	jp nc,mueve_a_los_enemigos_2		;b333   ; no: atras, a 0xB23F
	ld a,b			;b336
	cp 017h		;b337   ; 0x17?
	jp nc,mueve_a_los_enemigos_2		;b339   ; no: atras, a 0xB23F
	ld a,(ix+003h)		;b33c   ; sus cuartos de casilla y su dibujo
	rlca			;b33f   ; los bits altos, abajo: sus cuartos de casilla y su dibujo
	rl c		;b340   ; C: a la izquierda, con el acarreo
	rlca			;b342   ; los bits altos, abajo: sus cuartos de casilla y su dibujo
	rl c		;b343   ; C: a la izquierda, con el acarreo
	sla c		;b345   ; C: x 2
	rlca			;b347   ; los bits altos, abajo: sus cuartos de casilla y su dibujo
	rl b		;b348   ; B: a la izquierda, con el acarreo
	rlca			;b34a   ; los bits altos, abajo: sus cuartos de casilla y su dibujo
	rl b		;b34b   ; B: a la izquierda, con el acarreo
	sla b		;b34d   ; B: x 2
	ld a,(ix+004h)		;b34f   ; hacia donde va
	and 003h		;b352   ; hacia donde va: solo los bits de 3
	call pinta_una_figura_grande		;b354   ; A, hacia donde mira
	jp mueve_a_los_enemigos_2		;b357   ; atras, a 0xB23F
enemigo_que_tira:		; El otro
	ld a,040h		;b35a   ; 0x40, para otro apunte de paso
	ld (08e4ch),a		;b35c   ; guarda otro apunte de paso
	ld a,010h		;b35f   ; 0x10, para un tercer apunte
	ld (08e4dh),a		;b361   ; guarda un tercer apunte
	ld a,(ix+006h)		;b364   ; lo que falta para cambiar de rumbo
	and a			;b367   ; es cero? (lo que falta para cambiar de rumbo)
	jr z,enemigo_que_tira_1		;b368   ; si: adelante, a 0xB370: el rumbo del enemigo
	dec a			;b36a
	ld (ix+006h),a		;b36b   ; guarda lo que falta para cambiar de rumbo
	jr enemigo_que_tira_2		;b36e   ; adelante, a 0xB373
enemigo_que_tira_1:
	call mira_hacia_el_pirata		;b370   ; el rumbo del enemigo
enemigo_que_tira_2:
	ld a,007h		;b373
	ld hl,0b430h		;b375
	jp da_un_paso		;b378   ; si no choca
paso_hacia_arriba:		; Un cuarto de casilla
	ld a,(ix+003h)		;b37b   ; sus cuartos de casilla y su dibujo
	and 030h		;b37e   ; sus cuartos de casilla y su dibujo: solo los bits de 0x30
	jr nz,paso_hacia_arriba_1		;b380   ; no: adelante, a 0xB383: sus cuartos de casilla y su dibujo
	dec b			;b382
paso_hacia_arriba_1:
	inc hl			;b383   ; HL al byte siguiente, para la proxima
	sub (hl)			;b384   ; sus cuartos de casilla y su dibujo - .
	and 030h		;b385   ; A: solo los bits de 0x30
	ld e,a			;b387
	ld a,(ix+003h)		;b388   ; sus cuartos de casilla y su dibujo
	and 0cfh		;b38b   ; sus cuartos de casilla y su dibujo: solo los bits de 0xCF
	or e			;b38d   ; sus cuartos de casilla y su dibujo, junto con E
	ld (ix+003h),a		;b38e   ; guarda sus cuartos de casilla y su dibujo
	ret			;b391   ; fin de paso_hacia_arriba
paso_a_la_derecha:		; Un cuarto de casilla
	ld a,(ix+003h)		;b392   ; sus cuartos de casilla y su dibujo
	and 0c0h		;b395   ; sus cuartos de casilla y su dibujo: solo los bits de 0xC0
	add a,(hl)			;b397   ; sus cuartos de casilla y su dibujo + .
	and 0c0h		;b398   ; A: solo los bits de 0xC0
	ld e,a			;b39a
	jr nz,paso_a_la_derecha_1		;b39b   ; no: adelante, a 0xB39E: sus cuartos de casilla y su dibujo
	inc c			;b39d
paso_a_la_derecha_1:
	ld a,(ix+003h)		;b39e   ; sus cuartos de casilla y su dibujo
	and 03fh		;b3a1   ; sus cuartos de casilla y su dibujo: solo los bits de 0x3F
	or e			;b3a3   ; sus cuartos de casilla y su dibujo, junto con E
	ld (ix+003h),a		;b3a4   ; guarda sus cuartos de casilla y su dibujo
	ret			;b3a7   ; fin de paso_a_la_derecha
paso_hacia_abajo:		; Un cuarto de casilla
	ld a,(ix+003h)		;b3a8   ; sus cuartos de casilla y su dibujo
	and 030h		;b3ab   ; sus cuartos de casilla y su dibujo: solo los bits de 0x30
	inc hl			;b3ad   ; HL al byte siguiente, que es el que toca
	add a,(hl)			;b3ae   ; sus cuartos de casilla y su dibujo + .
	and 030h		;b3af   ; A: solo los bits de 0x30
	ld e,a			;b3b1
	jr nz,paso_hacia_abajo_1		;b3b2   ; no: adelante, a 0xB3B5: sus cuartos de casilla y su dibujo
	inc b			;b3b4
paso_hacia_abajo_1:
	ld a,(ix+003h)		;b3b5   ; sus cuartos de casilla y su dibujo
	and 0cfh		;b3b8   ; sus cuartos de casilla y su dibujo: solo los bits de 0xCF
	or e			;b3ba   ; sus cuartos de casilla y su dibujo, junto con E
	ld (ix+003h),a		;b3bb   ; guarda sus cuartos de casilla y su dibujo
	ret			;b3be   ; fin de paso_hacia_abajo
paso_a_la_izquierda:		; Un cuarto de casilla
	ld a,(ix+003h)		;b3bf   ; sus cuartos de casilla y su dibujo
	and 0c0h		;b3c2   ; sus cuartos de casilla y su dibujo: solo los bits de 0xC0
	jr nz,paso_a_la_izquierda_1		;b3c4   ; no: adelante, a 0xB3C7: sus cuartos de casilla y su dibujo
	dec c			;b3c6
paso_a_la_izquierda_1:
	sub (hl)			;b3c7   ; sus cuartos de casilla y su dibujo - .
	and 0c0h		;b3c8   ; A: solo los bits de 0xC0
	ld e,a			;b3ca
	ld a,(ix+003h)		;b3cb   ; sus cuartos de casilla y su dibujo
	and 03fh		;b3ce   ; sus cuartos de casilla y su dibujo: solo los bits de 0x3F
	or e			;b3d0   ; sus cuartos de casilla y su dibujo, junto con E
	ld (ix+003h),a		;b3d1   ; guarda sus cuartos de casilla y su dibujo
	ret			;b3d4   ; fin de paso_a_la_izquierda
cae_el_enemigo:		; Sus ultimas imagenes
	and 0f0h		;b3d5   ; A: solo los bits de 0xF0
	sub 010h		;b3d7   ; A - 0x10
	jr nz,cae_el_enemigo_1		;b3d9   ; no: adelante, a 0xB3E2: que enemigo es, o los pasos de su caida
	ld (ix+000h),000h		;b3db   ; que enemigo es, o los pasos de su caida, a cero
	jp mueve_a_los_enemigos_2		;b3df   ; atras, a 0xB23F
cae_el_enemigo_1:
	ld c,a			;b3e2
	ld a,(ix+000h)		;b3e3   ; que enemigo es, o los pasos de su caida
	and 00fh		;b3e6   ; que enemigo es, o los pasos de su caida: solo los bits de 0x0F
	or c			;b3e8   ; que enemigo es, junto con C
	ld (ix+000h),a		;b3e9   ; guarda que enemigo es, o los pasos de su caida
	bit 4,a		;b3ec   ; bit 4 de que enemigo es, o los pasos de su caida?
	jp z,mueve_a_los_enemigos_2		;b3ee   ; no: atras, a 0xB23F
	and 00fh		;b3f1   ; que enemigo es, o los pasos de su caida: solo los bits de 0x0F
	ld hl,0b410h		;b3f3   ; dos clases
	cp 001h		;b3f6   ; que enemigo es, o los pasos de su caida: 1?
	jr z,cae_el_enemigo_2		;b3f8   ; si: adelante, a 0xB3FD: columna del enemigo
	ld hl,0b430h		;b3fa
cae_el_enemigo_2:
	ld c,(ix+001h)		;b3fd   ; columna del enemigo
	ld b,(ix+002h)		;b400   ; fila del enemigo
	ld a,(ix+003h)		;b403   ; sus cuartos de casilla y su dibujo
	ld (08e4bh),a		;b406   ; guarda un apunte de paso
	ld a,0ffh		;b409
	push hl			;b40b   ; guarda HL: se saca mas adelante, en otra parte
	push af			;b40c   ; guarda A y banderas: se saca mas adelante, en otra parte
	jp da_un_paso_9		;b40d   ; atras, a 0xB2E0: lo que falta para que tire

; ----------------------------------------------------------------------
; DATOS dibujos_de_los_enemigos: Dos clases: cuatro de cada lado, y sus
;   mascaras
;   0xb410..0xb450  (64 bytes)
DATA_dibujos_de_los_enemigos:
	defb 018h,0b4h,020h,0b4h,018h,0b4h,028h,0b4h,028h,050h,0b8h,050h,048h,051h,0b8h,050h	; b410  .. ...(.(P.PHQ.P
	defb 0d8h,051h,068h,052h,0f8h,052h,068h,052h,088h,053h,018h,054h,0a8h,054h,018h,054h	; b420  .QhR.RhR.S.T.T.T
	defb 038h,0b4h,040h,0b4h,038h,0b4h,048h,0b4h,018h,04bh,0a8h,04bh,038h,04ch,0a8h,04bh	; b430  8.@.8.H..K.K8L.K
	defb 0c8h,04ch,058h,04dh,0e8h,04dh,058h,04dh,078h,04eh,008h,04fh,098h,04fh,008h,04fh	; b440  .LXM.MXMxN.O.O.O

; ======================================================================
; CODIGO 0xb450..0xb8a8  (1112 bytes)
; ======================================================================


cabe_ahi:		; Ni pared ni otro enemigo
	call no_hay_otro_enemigo		;b450   ; en esas casillas
	ret nc			;b453   ; sale de cabe_ahi si no_hay_otro_enemigo vuelve con NC
no_hay_pared:		; En esas casillas
	ld a,017h		;b454
	cp c			;b456
	ret c			;b457   ; sale de no_hay_pared si es menor
	ld a,015h		;b458
	cp b			;b45a
	jr c,no_hay_pared_3		;b45b   ; si: adelante, a 0xB46C
	ld e,003h		;b45d
no_hay_pared_1:
	ld d,003h		;b45f
	push bc			;b461   ; guarda BC mientras llama a mira_un_rectangulo
	call mira_un_rectangulo		;b462   ; NZ si alguna casilla tiene el bit 6 del color, que aqui quiere decir que no se pasa
	pop bc			;b465   ; BC otra vez, como en 0xB461
	jr nz,no_hay_pared_2		;b466   ; no: adelante, a 0xB46A
	scf			;b468   ; acarreo: no_hay_pared dice que no
	ret			;b469   ; sale con acarreo de no_hay_pared
no_hay_pared_2:
	xor a			;b46a   ; A a cero y Z
	ret			;b46b   ; sale con A a cero y Z de no_hay_pared
no_hay_pared_3:
	ld a,017h		;b46c
	cp b			;b46e
	jr c,no_hay_pared_4		;b46f   ; si: adelante, a 0xB477
	ld a,018h		;b471   ; 0x18 menos B
	sub b			;b473   ; 0x18 menos B - B
	ld e,a			;b474
	jr no_hay_pared_1		;b475   ; atras, a 0xB45F: NZ si alguna casilla tiene el bit 6
no_hay_pared_4:
	ld a,b			;b477
	cp 0feh		;b478   ; 0xFE?
	ret c			;b47a   ; sale de no_hay_pared si es menor
	add a,003h		;b47b   ; A + 3
	ld e,a			;b47d
	jr no_hay_pared_1		;b47e   ; atras, a 0xB45F: NZ si alguna casilla tiene el bit 6
no_hay_otro_enemigo:		; En esas casillas
	push iy		;b480   ; guarda IY: hace falta para otra cosa
	push bc			;b482   ; guarda BC: hace falta para otra cosa
	ld a,c			;b483
	and 0fch		;b484   ; A: solo los bits de 0xFC
	ld c,a			;b486
	ld a,b			;b487
	and 0fch		;b488   ; A: solo los bits de 0xFC
	ld b,a			;b48a
	ld l,009h		;b48b
	ld iy,0900ch		;b48d   ; los enemigos
	ld de,00007h		;b491
	ex af,af'			;b494   ; guarda A en el otro juego
	ld h,a			;b495
	ex af,af'			;b496   ; recupera el A guardado
no_hay_otro_enemigo_1:
	ld a,l			;b497
	cp h			;b498
	jr z,no_hay_otro_enemigo_2		;b499   ; si: adelante, a 0xB4AB
	ld a,(iy+001h)		;b49b   ; columna del enemigo
	and 0fch		;b49e   ; columna del enemigo: solo los bits de 0xFC
	cp c			;b4a0   ; columna del enemigo, contra C
	jr nz,no_hay_otro_enemigo_2		;b4a1   ; no: adelante, a 0xB4AB
	ld a,(iy+002h)		;b4a3   ; fila del enemigo
	and 0fch		;b4a6   ; fila del enemigo: solo los bits de 0xFC
	cp b			;b4a8   ; fila del enemigo, contra B
	jr z,no_hay_otro_enemigo_3		;b4a9   ; si: adelante, a 0xB4B5
no_hay_otro_enemigo_2:
	add iy,de		;b4ab   ; IY + DE
	dec l			;b4ad
	jr nz,no_hay_otro_enemigo_1		;b4ae   ; no: atras, a 0xB497: columna del enemigo
	pop bc			;b4b0   ; BC otra vez, como en 0xB482
	pop iy		;b4b1   ; IY otra vez, como en 0xB480
	scf			;b4b3   ; acarreo: no_hay_otro_enemigo dice que no
	ret			;b4b4   ; sale con acarreo de no_hay_otro_enemigo
no_hay_otro_enemigo_3:
	pop bc			;b4b5   ; saca BC, que se guardo antes de llegar aqui
	pop iy		;b4b6   ; saca IY, que se guardo antes de llegar aqui
	xor a			;b4b8   ; A a cero y Z
	ret			;b4b9   ; sale con A a cero y Z de no_hay_otro_enemigo
llena_los_cofres:		; Reparte los nueve contenidos
	ld hl,09207h		;b4ba   ; que llevan los cofres
	ld b,009h		;b4bd   ; 9 vueltas
llena_los_cofres_1:
	res 7,(hl)		;b4bf   ; quita el bit 7 de que llevan los cofres
	inc hl			;b4c1   ; HL al byte siguiente de que llevan los cofres
	djnz llena_los_cofres_1		;b4c2   ; repite desde 0xB4BF, 9 vueltas: los cofres
	ld ix,091b5h		;b4c4   ; los cofres
	ld b,009h		;b4c8   ; 9 vueltas
	ld d,000h		;b4ca
llena_los_cofres_2:
	res 7,(ix+002h)		;b4cc   ; quita el bit 7: fila del cofre
	call numero_al_azar		;b4d0   ; con la memoria como dado
llena_los_cofres_3:
	and 00fh		;b4d3   ; A: solo los bits de 0x0F
	cp 009h		;b4d5   ; 9?
	jr c,llena_los_cofres_4		;b4d7   ; si: adelante, a 0xB4DB: que llevan los cofres
	sub 007h		;b4d9   ; A - 7
llena_los_cofres_4:
	ld e,a			;b4db
	ld hl,09207h		;b4dc   ; que llevan los cofres
	add hl,de			;b4df   ; que llevan los cofres + DE
	ld c,(hl)			;b4e0   ; C, de que llevan los cofres
	bit 7,c		;b4e1   ; bit 7 de que llevan los cofres?
	jr z,llena_los_cofres_5		;b4e3   ; no: adelante, a 0xB4E8: lo que lleva
	dec a			;b4e5
	jr llena_los_cofres_3		;b4e6   ; atras, a 0xB4D3
llena_los_cofres_5:
	ld (ix+003h),c		;b4e8   ; guarda lo que lleva
	set 7,(hl)		;b4eb   ; pone el bit 7 de que llevan los cofres
	ld e,006h		;b4ed
	add ix,de		;b4ef   ; IX + DE
	djnz llena_los_cofres_2		;b4f1   ; repite desde 0xB4CC, 9 vueltas: quita el bit 7: fila del cofre
	ret			;b4f3   ; fin de llena_los_cofres
mira_si_da_en_un_cofre:		; Una bala de pistola, desde enfrente
	call lo_que_se_ve		;b4f4   ; las casillas del plano que caben en la ventana
	ld a,l			;b4f7
	ld (08e4bh),a		;b4f8   ; guarda un apunte de paso
	ld a,h			;b4fb
	ld (08e4ch),a		;b4fc   ; guarda otro apunte de paso
	ld c,(ix+001h)		;b4ff   ; X de la bala
	ld b,(ix+002h)		;b502   ; Y de la bala
	srl c		;b505   ; entre 8: Y de la bala
	srl c		;b507   ; entre 8: Y de la bala
	srl c		;b509   ; entre 8: Y de la bala
	srl b		;b50b   ; Y de la bala: entre 2
	srl b		;b50d   ; Y de la bala: entre 2
	srl b		;b50f   ; Y de la bala: entre 2
	ld a,(08e4bh)		;b511   ; un apunte de paso
	add a,c			;b514   ; un apunte de paso + X de la bala
	and 0fch		;b515   ; un apunte de paso + X de la bala: solo los bits de 0xFC
	ld c,a			;b517   ; un apunte de paso + X de la bala, a C
	ld a,(08e4ch)		;b518   ; otro apunte de paso
	add a,b			;b51b   ; otro apunte de paso + Y de la bala
	and 0fch		;b51c   ; otro apunte de paso + Y de la bala: solo los bits de 0xFC
	ld b,a			;b51e   ; otro apunte de paso + Y de la bala, a B
	ld hl,091b5h		;b51f   ; los cofres
	ld a,009h		;b522   ; 9, a comparar con los cofres
mira_si_da_en_un_cofre_1:
	ex af,af'			;b524   ; guarda A en el otro juego: la zona del barco
	ld a,(08e41h)		;b525   ; la zona del barco
	cp (hl)			;b528   ; la zona del barco, contra los cofres
	jr nz,abre_el_cofre_1		;b529   ; no: adelante, a 0xB59E
	inc hl			;b52b   ; HL al byte siguiente de los cofres
	ld a,(hl)			;b52c   ; lee los cofres
	cp c			;b52d   ; los cofres, contra un apunte de paso + X de la bala
	jr nz,abre_el_cofre_2		;b52e   ; no: adelante, a 0xB59F
	inc hl			;b530   ; HL al byte siguiente de los cofres
	ld a,(hl)			;b531   ; lee los cofres
	cp b			;b532   ; los cofres, contra otro apunte de paso + Y de la bala
	jr nz,abre_el_cofre_3		;b533   ; no: adelante, a 0xB5A0
	push bc			;b535   ; guarda BC mientras llama a tira_desde_enfrente
	call tira_desde_enfrente		;b536   ; el pirata tiene que estar dos casillas por debajo
	pop bc			;b539   ; BC otra vez: que bala es, a cero
	ret z			;b53a   ; sale de mira_si_da_en_un_cofre si es cero: el pirata tiene que estar dos casillas
	ld (ix+000h),000h		;b53b   ; que bala es, a cero
	set 7,(hl)		;b53f   ; pone el bit 7 de lo que hay en HL
	inc hl			;b541   ; HL al byte siguiente, para la proxima
abre_el_cofre:		; Cambia sus dos losetas y deja lo que habia
	srl c		;b542   ; C: entre 2
	srl c		;b544   ; C: entre 2
	srl b		;b546   ; B: entre 2
	srl b		;b548   ; B: entre 2
	inc b			;b54a
	inc c			;b54b
	ld a,(08e41h)		;b54c   ; la zona del barco
	add a,a			;b54f   ; x 2: la zona del barco
	ld e,a			;b550   ; la zona del barco + la zona del barco, a E
	ld d,000h		;b551   ; D a cero: solo cuenta E
	push hl			;b553   ; guarda HL mientras llama a loseta_del_plano
	ld hl,08e5bh		;b554   ; los planos de las zonas
	add hl,de			;b557   ; los planos de las zonas + DE
	ld a,(hl)			;b558   ; lee los planos de las zonas
	inc hl			;b559   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;b55a   ; H, de los planos de las zonas
	ld l,a			;b55b   ; los planos de las zonas, a L
	push hl			;b55c   ; guarda HL mientras llama a loseta_del_plano
	push bc			;b55d   ; guarda BC mientras llama a loseta_del_plano
	call loseta_del_plano		;b55e   ; HL, la casilla B, C del plano HL
	inc hl			;b561   ; HL al byte siguiente, que es el que toca
	ld (hl),01bh		;b562
	pop bc			;b564   ; BC otra vez: HL, la casilla B, C del plano HL
	pop hl			;b565   ; HL otra vez: HL, la casilla B, C del plano HL
	dec b			;b566
	call loseta_del_plano		;b567   ; HL, la casilla B, C del plano HL
	inc hl			;b56a   ; HL al byte siguiente, que es el que toca
	ld (hl),01ch		;b56b
	pop hl			;b56d   ; HL otra vez: el final de la lista de objetos
	ld a,(hl)			;b56e   ; lee el byte que toca
	push af			;b56f   ; guarda A y banderas: el bucle lo gasta
	ld de,(08e55h)		;b570   ; el final de la lista de objetos
	ld bc,00003h		;b574   ; 3 bytes
	ldir		;b577   ; copia BC bytes de HL a DE en: el final de la lista de objetos
	pop af			;b579   ; A y banderas otra vez, como en 0xB56F
	add a,a			;b57a   ; x 4: A y banderas otra vez, como
	add a,a			;b57b   ; x 4: A y banderas otra vez, como
	ld hl,0a685h		;b57c   ; 0xA685: a lo que se suma
	ld c,a			;b57f
	ld b,000h		;b580   ; 0 vueltas
	add hl,bc			;b582   ; 0xA685: a lo que se suma + BC
	ldi		;b583   ; copia un byte de 0xA685: a lo que se suma
	ldi		;b585   ; copia un byte de 0xA685: a lo que se suma
	ld a,(08e41h)		;b587   ; la zona del barco
	ld (de),a			;b58a   ; lo guarda en el final de la lista de objetos
	inc de			;b58b   ; DE al byte siguiente de el final de la lista de objetos
	ld (08e55h),de		;b58c   ; guarda el final de la lista de objetos
	ld a,(08e3dh)		;b590   ; los cofres abiertos
	inc a			;b593   ; los cofres abiertos + 1
	ld (08e3dh),a		;b594   ; guarda los cofres abiertos
	ld a,007h		;b597   ; 7, para el efecto pedido
	ld (0a43fh),a		;b599   ; guarda el efecto pedido
	ex af,af'			;b59c   ; guarda A en el otro juego
	ret			;b59d   ; fin de abre_el_cofre
abre_el_cofre_1:
	inc hl			;b59e   ; HL al byte siguiente, para la proxima
abre_el_cofre_2:
	inc hl			;b59f   ; HL al byte siguiente, para la proxima
abre_el_cofre_3:
	ld de,00004h		;b5a0   ; 4: para sumarlo
	add hl,de			;b5a3   ; los cofres + 4: para sumarlo
	ex af,af'			;b5a4   ; recupera el A guardado
	dec a			;b5a5   ; 9, a comparar con los cofres - 1
	jp nz,mira_si_da_en_un_cofre_1		;b5a6   ; no: atras, a 0xB524: la zona del barco
	ret			;b5a9   ; fin de abre_el_cofre
tira_desde_enfrente:		; El pirata tiene que estar dos casillas por debajo
	ld bc,(08e23h)		;b5aa   ; la X del pirata
	srl c		;b5ae   ; entre 8: la X del pirata
	srl c		;b5b0   ; entre 8: la X del pirata
	srl c		;b5b2   ; entre 8: la X del pirata
	srl b		;b5b4   ; la X del pirata, byte alto: entre 2
	srl b		;b5b6   ; la X del pirata, byte alto: entre 2
	srl b		;b5b8   ; la X del pirata, byte alto: entre 2
	ld a,(08e4bh)		;b5ba   ; un apunte de paso
	add a,c			;b5bd   ; un apunte de paso + la X del pirata, byte bajo
	and 0fch		;b5be   ; un apunte de paso + la X del pirata, byte bajo: solo los bits de 0xFC
	ld c,a			;b5c0   ; un apunte de paso + la X del pirata, byte bajo, a C
	ld a,(08e4ch)		;b5c1   ; otro apunte de paso
	add a,b			;b5c4   ; otro apunte de paso + B
	add a,004h		;b5c5   ; A + 4
	and 0fch		;b5c7   ; A: solo los bits de 0xFC
	ld b,a			;b5c9
	ld a,(hl)			;b5ca   ; lee el byte que toca
	cp b			;b5cb
	ret nz			;b5cc   ; sale de tira_desde_enfrente si no es igual
	dec hl			;b5cd   ; HL, al byte de antes
	ld a,(hl)			;b5ce   ; lee el byte que toca
	inc hl			;b5cf   ; HL al byte siguiente, para la proxima
	cp c			;b5d0   ; A, contra un apunte de paso + la X del pirata
	ret			;b5d1   ; sale con las banderas de esa comparacion de tira_desde_enfrente
cierra_los_cofres:		; Los diez, al empezar
	ld hl,091b7h		;b5d2   ; 0x91B7: a lo que se suma
	ld b,00ah		;b5d5   ; 10 vueltas
	ld de,00006h		;b5d7   ; 6: para sumarlo
cierra_los_cofres_1:
	res 7,(hl)		;b5da   ; quita el bit 7 de 0x91B7: a lo que se suma
	add hl,de			;b5dc   ; 0x91B7: a lo que se suma + 6: para sumarlo
	djnz cierra_los_cofres_1		;b5dd   ; repite desde 0xB5DA, 10 vueltas: las dos losetas de cada uno
	ld de,091f3h		;b5df   ; las dos losetas de cada uno
	ld b,00ah		;b5e2   ; 10 vueltas
	ld ix,091b5h		;b5e4   ; los cofres
cierra_los_cofres_2:
	push bc			;b5e8   ; guarda BC mientras llama a loseta_del_plano
	ld a,(ix+000h)		;b5e9   ; zona del cofre
	ld c,a			;b5ec   ; zona del cofre, a C
	ld b,000h		;b5ed   ; 0 vueltas
	ld hl,08e63h		;b5ef   ; los anchos de las zonas
	add hl,bc			;b5f2   ; los anchos de las zonas + BC
	ld a,(hl)			;b5f3   ; lee los anchos de las zonas
	ld (08e44h),a		;b5f4   ; guarda el ancho del plano
	sla c		;b5f7   ; zona del cofre: x 2
	ld hl,08e5bh		;b5f9   ; los planos de las zonas
	add hl,bc			;b5fc   ; los planos de las zonas + BC
	ld a,(hl)			;b5fd   ; lee los planos de las zonas
	inc hl			;b5fe   ; HL al byte siguiente de los planos de las zonas
	ld h,(hl)			;b5ff   ; H, de los planos de las zonas
	ld l,a			;b600   ; los planos de las zonas, a L
	push hl			;b601   ; guarda HL mientras llama a loseta_del_plano
	push de			;b602   ; guarda DE mientras llama a loseta_del_plano
	ld c,(ix+001h)		;b603   ; columna del cofre
	ld b,(ix+002h)		;b606   ; fila del cofre
	srl c		;b609   ; entre 4: fila del cofre
	srl c		;b60b   ; entre 4: fila del cofre
	srl b		;b60d   ; fila del cofre: entre 2
	srl b		;b60f   ; fila del cofre: entre 2
	inc b			;b611   ; fila del cofre + 1
	inc c			;b612   ; columna del cofre + 1
	push bc			;b613   ; guarda BC mientras llama a loseta_del_plano
	call loseta_del_plano		;b614   ; HL, la casilla B, C del plano HL
	pop bc			;b617   ; BC otra vez, como en 0xB613
	pop de			;b618   ; DE otra vez, como en 0xB602
	ld a,(de)			;b619   ; lee el byte que toca
	inc de			;b61a   ; DE al byte siguiente, para la proxima
	inc hl			;b61b   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;b61c   ; lo guarda donde apunta HL
	pop hl			;b61d   ; HL otra vez: HL, la casilla B, C del plano HL
	dec b			;b61e
	push de			;b61f   ; guarda DE mientras llama a loseta_del_plano
	call loseta_del_plano		;b620   ; HL, la casilla B, C del plano HL
	pop de			;b623   ; DE otra vez, como en 0xB61F
	ld a,(de)			;b624   ; lee el byte que toca
	inc de			;b625   ; DE al byte siguiente, para la proxima
	inc hl			;b626   ; HL al byte siguiente, que es el que toca
	ld (hl),a			;b627   ; lo guarda donde apunta HL
	ld bc,00006h		;b628   ; 6: para sumarlo
	add ix,bc		;b62b   ; IX, 6 mas: a lo que sigue
	pop bc			;b62d   ; BC otra vez, como en 0xB5E8
	djnz cierra_los_cofres_2		;b62e   ; repite desde 0xB5E8, B vueltas: zona del cofre
	ret			;b630   ; fin de cierra_los_cofres
borra_a_los_enemigos:		; Los nueve
	ld hl,0900ch		;b631   ; los enemigos
	ld b,009h		;b634   ; 9 vueltas
	ld de,00007h		;b636   ; 7: para sumarlo
borra_a_los_enemigos_1:
	ld (hl),000h		;b639   ; 0, en los enemigos
	add hl,de			;b63b   ; los enemigos + 7: para sumarlo
	djnz borra_a_los_enemigos_1		;b63c   ; repite desde 0xB639, 9 vueltas
	ret			;b63e   ; fin de borra_a_los_enemigos
borra_las_balas:		; Las doce
	ld hl,08e67h		;b63f   ; las balas
	ld de,00007h		;b642   ; 7: para sumarlo
	ld b,00ch		;b645   ; 12 vueltas
borra_las_balas_1:
	ld (hl),000h		;b647   ; 0, en las balas
	add hl,de			;b649   ; las balas + 7: para sumarlo
	djnz borra_las_balas_1		;b64a   ; repite desde 0xB647, 12 vueltas
	ret			;b64c   ; fin de borra_las_balas
balas_contra_enemigos:		; Cada una con cada uno
	push iy		;b64d   ; guarda IY: el bucle lo gasta
	ld ix,08e67h		;b64f   ; las balas
	ld b,004h		;b653   ; 4 vueltas
balas_contra_enemigos_1:
	push bc			;b655   ; guarda BC: hace falta para otra cosa (que bala es)
	ld a,(ix+000h)		;b656   ; que bala es
	and a			;b659   ; es cero? (que bala es)
	jr nz,balas_contra_enemigos_3		;b65a   ; no: adelante, a 0xB667: los enemigos
balas_contra_enemigos_2:
	ld de,00007h		;b65c   ; 7: para sumarlo
	add ix,de		;b65f   ; IX, 7 mas: a lo que sigue
	pop bc			;b661   ; BC otra vez, como en 0xB655
	djnz balas_contra_enemigos_1		;b662   ; repite desde 0xB655, 4 vueltas: que bala es
	pop iy		;b664   ; IY otra vez, como en 0xB64D
	ret			;b666   ; fin de balas_contra_enemigos
balas_contra_enemigos_3:
	ld iy,0900ch		;b667   ; los enemigos
	ld b,009h		;b66b   ; 9 vueltas
balas_contra_enemigos_4:
	push bc			;b66d   ; guarda BC mientras llama a se_tocan
	ld a,(iy+000h)		;b66e   ; que enemigo es, o los pasos de su caida
	cp 001h		;b671   ; que enemigo es, o los pasos de su caida: 1?
	jr z,balas_contra_enemigos_5		;b673   ; si: adelante, a 0xB67B: columna del enemigo
	cp 002h		;b675   ; que enemigo es, o los pasos de su caida: 2?
	jr z,balas_contra_enemigos_5		;b677   ; si: adelante, a 0xB67B: columna del enemigo
	jr balas_contra_enemigos_6		;b679   ; adelante, a 0xB6A9
balas_contra_enemigos_5:
	ld a,(iy+001h)		;b67b   ; columna del enemigo
	add a,018h		;b67e   ; columna del enemigo + 0x18
	ld c,a			;b680   ; columna del enemigo, a C
	ld a,(iy+002h)		;b681   ; fila del enemigo
	add a,018h		;b684   ; fila del enemigo + 0x18
	ld b,a			;b686   ; fila del enemigo, a B
	ld e,(ix+001h)		;b687   ; X de la bala
	ld d,(ix+002h)		;b68a   ; Y de la bala
	srl e		;b68d   ; X de la bala: entre 2
	srl e		;b68f   ; X de la bala: entre 2
	srl e		;b691   ; X de la bala: entre 2
	srl d		;b693   ; Y de la bala: entre 2
	srl d		;b695   ; Y de la bala: entre 2
	srl d		;b697   ; Y de la bala: entre 2
	ld a,018h		;b699
	add a,e			;b69b   ; A + X de la bala
	ld e,a			;b69c
	ld a,018h		;b69d
	add a,d			;b69f   ; A + Y de la bala
	ld d,a			;b6a0
	ld hl,00202h		;b6a1
	call se_tocan		;b6a4   ; sin acarreo si dos cajas se cruzan
	jr nc,balas_contra_enemigos_7		;b6a7   ; no: adelante, a 0xB6B3: que bala es, a cero
balas_contra_enemigos_6:
	pop bc			;b6a9   ; BC otra vez, como en 0xB66D
	ld de,00007h		;b6aa   ; 7: para sumarlo
	add iy,de		;b6ad   ; IY, 7 mas: a lo que sigue
	djnz balas_contra_enemigos_4		;b6af   ; repite desde 0xB66D, 9 vueltas: que enemigo es, o los pasos de su caida
	jr balas_contra_enemigos_2		;b6b1   ; atras, a 0xB65C
balas_contra_enemigos_7:
	ld (ix+000h),000h		;b6b3   ; que bala es, a cero
	ld a,(iy+000h)		;b6b7   ; que enemigo es, o los pasos de su caida
	or 070h		;b6ba   ; que enemigo es, o los pasos de su caida, con los bits de 0x70 puestos
	ld (iy+000h),a		;b6bc   ; guarda que enemigo es, o los pasos de su caida
	xor a			;b6bf   ; A a cero, para el efecto pedido
	ld (0a43fh),a		;b6c0   ; guarda el efecto pedido
	pop bc			;b6c3   ; saca BC, que se guardo antes de llegar aqui
	jp balas_contra_enemigos_2		;b6c4   ; atras, a 0xB65C
se_tocan:		; Sin acarreo si dos cajas se cruzan
	ld a,e			;b6c7
	cp c			;b6c8
	ret c			;b6c9   ; sale de se_tocan si es menor
	ld a,c			;b6ca
	add a,l			;b6cb
	cp e			;b6cc
	ret c			;b6cd   ; sale de se_tocan si es menor
	ld a,d			;b6ce
	cp b			;b6cf
	ret c			;b6d0   ; sale de se_tocan si es menor
	ld a,b			;b6d1
	add a,h			;b6d2
	cp d			;b6d3
	ret			;b6d4   ; sale con las banderas de esa comparacion de se_tocan
mira_si_lo_matan:		; Enemigos y balas
	ld a,(08e38h)		;b6d5   ; los pasos de la caida
	and a			;b6d8   ; es cero? (los pasos de la caida)
	ret nz			;b6d9   ; sale de mira_si_lo_matan si no es cero: los pasos de la caida
	ld a,(08e23h)		;b6da   ; la X del pirata
	srl a		;b6dd   ; entre 8: la X del pirata
	srl a		;b6df   ; entre 8: la X del pirata
	srl a		;b6e1   ; entre 8: la X del pirata
	add a,019h		;b6e3   ; la X del pirata + 0x19
	ld e,a			;b6e5   ; la X del pirata, a E
	ld a,(08e24h)		;b6e6   ; la Y del pirata
	srl a		;b6e9   ; entre 8: la Y del pirata
	srl a		;b6eb   ; entre 8: la Y del pirata
	srl a		;b6ed   ; entre 8: la Y del pirata
	add a,019h		;b6ef   ; la Y del pirata + 0x19
	ld d,a			;b6f1   ; la Y del pirata, a D
	ld b,009h		;b6f2   ; 9 vueltas
	ld ix,0900ch		;b6f4   ; los enemigos
mira_si_lo_matan_1:
	push bc			;b6f8   ; guarda BC mientras llama a se_tocan
	ld a,(ix+000h)		;b6f9   ; que enemigo es, o los pasos de su caida
	and a			;b6fc   ; es cero? (que enemigo es, o los pasos de su caida)
	jr z,mira_si_lo_matan_2		;b6fd   ; si: adelante, a 0xB723: 8 vueltas
	ld a,(ix+001h)		;b6ff   ; columna del enemigo
	add a,018h		;b702   ; columna del enemigo + 0x18
	ld c,a			;b704   ; columna del enemigo, a C
	ld a,(ix+002h)		;b705   ; fila del enemigo
	add a,018h		;b708   ; fila del enemigo + 0x18
	ld b,a			;b70a   ; fila del enemigo, a B
	ld hl,00202h		;b70b
	call se_tocan		;b70e   ; sin acarreo si dos cajas se cruzan
	jr c,mira_si_lo_matan_2		;b711   ; si: adelante, a 0xB723: 8 vueltas
	ld a,(ix+000h)		;b713   ; que enemigo es, o los pasos de su caida
	ld c,a			;b716   ; que enemigo es, o los pasos de su caida, a C
	and 0f0h		;b717   ; que enemigo es, o los pasos de su caida: solo los bits de 0xF0
	jr nz,mira_si_lo_matan_2		;b719   ; no: adelante, a 0xB723: 8 vueltas
	ld a,c			;b71b   ; que enemigo es, o los pasos de su caida, a A
	or 070h		;b71c   ; que enemigo es, o los pasos de su caida, con los bits de 0x70 puestos
	ld (ix+000h),a		;b71e   ; guarda que enemigo es, o los pasos de su caida
	jr lo_matan		;b721   ; si no lleva la proteccion
mira_si_lo_matan_2:
	ld bc,00007h		;b723   ; 7: para sumarlo
	add ix,bc		;b726   ; IX, 7 mas: a lo que sigue
	pop bc			;b728   ; BC otra vez: 8 vueltas
	djnz mira_si_lo_matan_1		;b729   ; repite desde 0xB6F8, 9 vueltas: que enemigo es, o los pasos de su caida
	ld b,008h		;b72b   ; 8 vueltas
	ld ix,08e83h		;b72d   ; las balas de los enemigos
mira_si_lo_matan_3:
	push bc			;b731   ; guarda BC mientras llama a se_tocan
	ld a,(ix+000h)		;b732   ; que enemigo es, o los pasos de su caida
	and a			;b735   ; es cero? (que enemigo es, o los pasos de su caida)
	jr z,mira_si_lo_matan_4		;b736   ; si: adelante, a 0xB75E
	ld a,(ix+001h)		;b738   ; columna del enemigo
	srl a		;b73b   ; entre 8: columna del enemigo
	srl a		;b73d   ; entre 8: columna del enemigo
	srl a		;b73f   ; entre 8: columna del enemigo
	add a,018h		;b741   ; columna del enemigo + 0x18
	ld c,a			;b743   ; columna del enemigo, a C
	ld a,(ix+002h)		;b744   ; fila del enemigo
	srl a		;b747   ; entre 8: fila del enemigo
	srl a		;b749   ; entre 8: fila del enemigo
	srl a		;b74b   ; entre 8: fila del enemigo
	add a,018h		;b74d   ; fila del enemigo + 0x18
	ld b,a			;b74f   ; fila del enemigo, a B
	ld hl,00101h		;b750
	call se_tocan		;b753   ; sin acarreo si dos cajas se cruzan
	jr c,mira_si_lo_matan_4		;b756   ; si: adelante, a 0xB75E
	ld (ix+000h),000h		;b758   ; que enemigo es, o los pasos de su caida, a cero
	jr lo_matan		;b75c   ; si no lleva la proteccion
mira_si_lo_matan_4:
	ld bc,00007h		;b75e   ; 7: para sumarlo
	add ix,bc		;b761   ; IX, 7 mas: a lo que sigue
	pop bc			;b763   ; BC otra vez, como en 0xB731
	djnz mira_si_lo_matan_3		;b764   ; repite desde 0xB731, 8 vueltas: que enemigo es, o los pasos de su caida
	ret			;b766   ; fin de mira_si_lo_matan
lo_matan:		; Si no lleva la proteccion
	ld a,(08e3ch)		;b767   ; lo que dura la proteccion
	and a			;b76a   ; es cero? (lo que dura la proteccion)
	jr nz,lo_matan_1		;b76b   ; no: adelante, a 0xB782
	ld a,002h		;b76d   ; 2, para el efecto pedido
	ld (0a43fh),a		;b76f   ; guarda el efecto pedido
	ld a,001h		;b772   ; 1, para si cae por una trampa
	ld (08e39h),a		;b774   ; guarda si cae por una trampa
	ld a,008h		;b777   ; 8, para los pasos de la caida
	ld (08e38h),a		;b779   ; guarda los pasos de la caida
	ld hl,09673h		;b77c   ; que dibujo va en cada uno
	ld (08e3ah),hl		;b77f   ; guarda por donde va la caida
lo_matan_1:
	pop bc			;b782   ; saca BC, que se guardo antes de llegar aqui
	ret			;b783   ; fin de lo_matan
pinta_el_arma:		; En el marcador, si no hay proteccion
	ld c,a			;b784
	ld a,(08e3ch)		;b785   ; lo que dura la proteccion
	and a			;b788   ; es cero? (lo que dura la proteccion)
	ret nz			;b789   ; sale de pinta_el_arma si no es cero: lo que dura la proteccion
	ld a,c			;b78a
pinta_ese_objeto:		; En el marcador
	call dibujo_del_objeto		;b78b   ; DE, el de la clase A
	ld b,(hl)			;b78e
	inc hl			;b78f   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;b790
	push bc			;b791   ; guarda BC mientras llama a borra_el_arma
	push de			;b792   ; guarda DE mientras llama a borra_el_arma
	call borra_el_arma		;b793   ; del marcador
	pop de			;b796   ; DE otra vez, como en 0xB792
	pop bc			;b797   ; BC otra vez, como en 0xB791
	ld hl,04ec8h		;b798
	jp pinta_al_reves		;b79b   ; las lineas de BC, de atras adelante
dispara_un_enemigo:		; Si esta en su linea
	ld a,015h		;b79e
	cp c			;b7a0
	ret c			;b7a1   ; sale de dispara_un_enemigo si es menor
	cp b			;b7a2
	ret c			;b7a3   ; sale de dispara_un_enemigo si es menor
	ld a,(08e23h)		;b7a4   ; la X del pirata
	srl a		;b7a7   ; entre 8: la X del pirata
	srl a		;b7a9   ; entre 8: la X del pirata
	srl a		;b7ab   ; entre 8: la X del pirata
	sub c			;b7ad   ; la X del pirata - C
	cp 002h		;b7ae   ; 2?
	jr c,dispara_un_enemigo_1		;b7b0   ; si: adelante, a 0xB7B6: la Y del pirata
	cp 0ffh		;b7b2   ; es 0xFF?
	jr c,dispara_un_enemigo_3		;b7b4   ; si: adelante, a 0xB7CE: la Y del pirata
dispara_un_enemigo_1:
	ld a,(08e24h)		;b7b6   ; la Y del pirata
	srl a		;b7b9   ; entre 8: la Y del pirata
	srl a		;b7bb   ; entre 8: la Y del pirata
	srl a		;b7bd   ; entre 8: la Y del pirata
	cp b			;b7bf   ; la Y del pirata, contra B
	ld a,(ix+004h)		;b7c0   ; hacia donde va
	jr nc,dispara_un_enemigo_2		;b7c3   ; no: adelante, a 0xB7C9
	and a			;b7c5   ; es cero? (hacia donde va)
	ret nz			;b7c6   ; sale de dispara_un_enemigo si no es cero
	jr dispara_un_enemigo_6		;b7c7   ; adelante, a 0xB7F6: las balas de los enemigos
dispara_un_enemigo_2:
	cp 002h		;b7c9   ; hacia donde va: 2?
	ret nz			;b7cb   ; sale de dispara_un_enemigo si no es igual
	jr dispara_un_enemigo_6		;b7cc   ; adelante, a 0xB7F6: las balas de los enemigos
dispara_un_enemigo_3:
	ld a,(08e24h)		;b7ce   ; la Y del pirata
	srl a		;b7d1   ; entre 8: la Y del pirata
	srl a		;b7d3   ; entre 8: la Y del pirata
	srl a		;b7d5   ; entre 8: la Y del pirata
	sub b			;b7d7   ; la Y del pirata - B
	cp 002h		;b7d8   ; 2?
	jr c,dispara_un_enemigo_4		;b7da   ; si: adelante, a 0xB7DF: la X del pirata
	cp 0ffh		;b7dc   ; es 0xFF?
	ret c			;b7de   ; sale de dispara_un_enemigo si es menor
dispara_un_enemigo_4:
	ld a,(08e23h)		;b7df   ; la X del pirata
	srl a		;b7e2   ; entre 8: la X del pirata
	srl a		;b7e4   ; entre 8: la X del pirata
	srl a		;b7e6   ; entre 8: la X del pirata
	cp c			;b7e8   ; la X del pirata, contra C
	ld a,(ix+004h)		;b7e9   ; hacia donde va
	jr nc,dispara_un_enemigo_5		;b7ec   ; no: adelante, a 0xB7F3: las balas de los enemigos
	cp 003h		;b7ee   ; hacia donde va: 3?
	ret nz			;b7f0   ; sale de dispara_un_enemigo si no es igual (hacia donde va)
	jr dispara_un_enemigo_6		;b7f1   ; adelante, a 0xB7F6: las balas de los enemigos
dispara_un_enemigo_5:
	cp 001h		;b7f3   ; hacia donde va: 1?
	ret nz			;b7f5   ; sale de dispara_un_enemigo si no es igual
dispara_un_enemigo_6:
	push bc			;b7f6   ; guarda BC: el bucle lo gasta
	ld hl,08e83h		;b7f7   ; las balas de los enemigos
	ld b,008h		;b7fa   ; 8 vueltas
dispara_un_enemigo_7:
	ld a,(hl)			;b7fc   ; lee las balas de los enemigos
	and a			;b7fd   ; mira si A es cero
	jr z,dispara_un_enemigo_8		;b7fe   ; si: adelante, a 0xB808: que enemigo es, o los pasos de su caida
	ld de,00007h		;b800   ; 7: para sumarlo
	add hl,de			;b803   ; las balas de los enemigos + 7: para sumarlo
	djnz dispara_un_enemigo_7		;b804   ; repite desde 0xB7FC, 8 vueltas
	pop bc			;b806   ; BC otra vez, como en 0xB7F6
	ret			;b807   ; fin de dispara_un_enemigo
dispara_un_enemigo_8:
	ld a,(ix+000h)		;b808   ; que enemigo es, o los pasos de su caida
	cp 001h		;b80b   ; que enemigo es, o los pasos de su caida: 1?
	ld c,002h		;b80d   ; 2, para C en las balas de los enemigos
	jr z,dispara_un_enemigo_9		;b80f   ; si: adelante, a 0xB813: columna del enemigo
	ld c,003h		;b811   ; 3, para C en las balas de los enemigos
dispara_un_enemigo_9:
	ld (hl),c			;b813   ; guarda C en las balas de los enemigos
	inc hl			;b814   ; HL al byte siguiente, para la proxima
	ld a,(ix+001h)		;b815   ; columna del enemigo
	inc a			;b818   ; columna del enemigo + 1
	ld c,(ix+003h)		;b819   ; sus cuartos de casilla y su dibujo
	rlc c		;b81c   ; sus cuartos de casilla y su dibujo: gira a la izquierda
	rla			;b81e   ; columna del enemigo: a la izquierda, con el acarreo
	rlc c		;b81f   ; sus cuartos de casilla y su dibujo: gira a la izquierda
	rla			;b821   ; columna del enemigo: a la izquierda, con el acarreo
	sla a		;b822   ; columna del enemigo: x 2
	ld (hl),a			;b824   ; lo guarda donde apunta HL
	inc hl			;b825   ; HL al byte siguiente, para la proxima
	ld a,(ix+002h)		;b826   ; fila del enemigo
	rlc c		;b829   ; sus cuartos de casilla y su dibujo: gira a la izquierda
	rla			;b82b   ; fila del enemigo: a la izquierda, con el acarreo
	rlc c		;b82c   ; sus cuartos de casilla y su dibujo: gira a la izquierda
	rla			;b82e   ; fila del enemigo: a la izquierda, con el acarreo
	sla a		;b82f   ; fila del enemigo: x 2
	ld (hl),a			;b831   ; lo guarda donde apunta HL
	inc hl			;b832   ; HL al byte siguiente, que es el que toca
	ld (hl),000h		;b833   ; 0, en las balas de los enemigos
	inc hl			;b835   ; HL al byte siguiente, para la proxima
	ld a,(ix+004h)		;b836   ; hacia donde va
	ld c,008h		;b839
	ld b,000h		;b83b
	cp 001h		;b83d   ; hacia donde va: 1?
	jr z,dispara_un_enemigo_10		;b83f   ; si: adelante, a 0xB851: hacia donde va
	ld c,0f8h		;b841
	cp 003h		;b843   ; hacia donde va: 3?
	jr z,dispara_un_enemigo_10		;b845   ; si: adelante, a 0xB851: hacia donde va
	ld c,000h		;b847   ; 0, para C en las balas de los enemigos
	ld b,008h		;b849   ; 8, para B en las balas de los enemigos
	cp 002h		;b84b   ; hacia donde va: 2?
	jr z,dispara_un_enemigo_10		;b84d   ; si: adelante, a 0xB851: hacia donde va
	ld b,0f8h		;b84f   ; 0xF8, para B en las balas de los enemigos
dispara_un_enemigo_10:
	ld (hl),c			;b851   ; guarda C en las balas de los enemigos
	inc hl			;b852   ; HL al byte siguiente, que es el que toca
	ld (hl),b			;b853   ; guarda B en las balas de los enemigos
	inc hl			;b854   ; HL al byte siguiente, que es el que toca
	ld a,(ix+004h)		;b855   ; hacia donde va
	and 003h		;b858   ; hacia donde va: solo los bits de 3
	ld (hl),a			;b85a   ; lo guarda donde apunta HL: hacia donde va
	xor a			;b85b   ; A a cero, para el efecto pedido
	ld (0a43fh),a		;b85c   ; guarda el efecto pedido
	pop bc			;b85f   ; saca BC, que se guardo antes de llegar aqui
	ret			;b860   ; fin de dispara_un_enemigo
borracho:		; Cambia las teclas al azar
	ld a,(08e28h)		;b861   ; lo que le dura la borrachera
	and a			;b864   ; es cero? (lo que le dura la borrachera)
	ret z			;b865   ; sale de borracho si es cero: lo que le dura la borrachera
	ld a,(0b8a8h)		;b866   ; la cuenta de la borrachera
	inc a			;b869   ; la cuenta de la borrachera + 1
	and 003h		;b86a   ; la cuenta de la borrachera: solo los bits de 3
	ld (0b8a8h),a		;b86c   ; guarda la cuenta de la borrachera
	jr nz,borracho_1		;b86f   ; no: adelante, a 0xB878: con la memoria como dado
	ld a,(08e28h)		;b871   ; lo que le dura la borrachera
	dec a			;b874   ; lo que le dura la borrachera - 1
	ld (08e28h),a		;b875   ; guarda lo que le dura la borrachera
borracho_1:
	call numero_al_azar		;b878   ; con la memoria como dado
	bit 0,a		;b87b   ; bit 0 de A?
	ret z			;b87d   ; sale de borracho si es cero: con la memoria como dado
	bit 1,a		;b87e   ; bit 1 de A?
	jr z,borracho_3		;b880   ; no: adelante, a 0xB895: con la memoria como dado
	call numero_al_azar		;b882   ; con la memoria como dado
	res 4,a		;b885   ; quita el bit 4 de A
	or e			;b887
	ld e,a			;b888
	bit 0,e		;b889   ; bit 0 de E?
	jr z,borracho_2		;b88b   ; no: adelante, a 0xB88F
	res 1,e		;b88d   ; quita el bit 1 de E
borracho_2:
	bit 2,e		;b88f   ; bit 2 de E?
	ret z			;b891   ; sale de borracho si es cero
	res 3,e		;b892   ; quita el bit 3 de E
	ret			;b894   ; fin de borracho
borracho_3:
	call numero_al_azar		;b895   ; con la memoria como dado
	res 4,a		;b898   ; quita el bit 4 de A
	or e			;b89a
	ld e,a			;b89b
	bit 1,e		;b89c   ; bit 1 de E?
	jr z,borracho_4		;b89e   ; no: adelante, a 0xB8A2
	res 0,e		;b8a0   ; quita el bit 0 de E
borracho_4:
	bit 3,e		;b8a2   ; bit 3 de E?
	ret z			;b8a4   ; sale de borracho si es cero
	res 2,e		;b8a5   ; quita el bit 2 de E
	ret			;b8a7   ; fin de borracho

; ----------------------------------------------------------------------
; DATOS cuenta_de_la_borrachera: Una de cada cuatro vueltas
;   0xb8a8..0xb8a9  (1 bytes)
DATA_cuenta_de_la_borrachera:
	defb 000h	; b8a8

; ======================================================================
; CODIGO 0xb8a9..0xba7e  (469 bytes)
; ======================================================================


abordaje_sin_fin:		; Repone los doscientos enemigos mientras siga la pasarela
	ld a,(08e57h)		;b8a9   ; si se ha roto la pasarela
	and a			;b8ac   ; es cero? (si se ha roto la pasarela)
	ret nz			;b8ad   ; sale de abordaje_sin_fin si no es cero: si se ha roto la pasarela
	ld a,0c8h		;b8ae   ; 0xC8, para los enemigos que faltan por salir
	ld (08e37h),a		;b8b0   ; guarda los enemigos que faltan por salir
	ret			;b8b3   ; fin de abordaje_sin_fin
pinta_la_antorcha:		; Mientras la lleva
	ld a,(08e58h)		;b8b4   ; la antorcha, 255 en la mano, y luego los pasos del canionazo
	cp 0ffh		;b8b7   ; es 0xFF? (la antorcha)
	ret nz			;b8b9   ; sale de pinta_la_antorcha si no es igual (la antorcha)
	ld bc,(08e23h)		;b8ba   ; la X del pirata
	ld a,(08e20h)		;b8be   ; hacia donde mira el pirata
	and a			;b8c1   ; es cero? (hacia donde mira el pirata)
	jr nz,pinta_la_antorcha_1		;b8c2   ; no: adelante, a 0xB8CD
	ld a,c			;b8c4   ; la X del pirata, byte bajo, a A
	sub 004h		;b8c5   ; la X del pirata, byte bajo - 4
	ld c,a			;b8c7   ; la X del pirata, byte bajo, a C
	ld de,059e0h		;b8c8
	jr pinta_la_antorcha_4		;b8cb   ; adelante, a 0xB8F6
pinta_la_antorcha_1:
	cp 001h		;b8cd   ; 1?
	jr nz,pinta_la_antorcha_2		;b8cf   ; no: adelante, a 0xB8DE
	ld a,b			;b8d1   ; la X del pirata, byte alto, a A
	sub 004h		;b8d2   ; la X del pirata, byte alto - 4
	ld b,a			;b8d4   ; la X del pirata, byte alto, a B
	ld a,c			;b8d5
	add a,004h		;b8d6   ; A + 4
	ld c,a			;b8d8
	ld de,05a20h		;b8d9
	jr pinta_la_antorcha_4		;b8dc   ; adelante, a 0xB8F6
pinta_la_antorcha_2:
	cp 002h		;b8de   ; 2?
	jr nz,pinta_la_antorcha_3		;b8e0   ; no: adelante, a 0xB8EF
	ld a,c			;b8e2   ; la X del pirata, byte bajo, a A
	sub 004h		;b8e3   ; la X del pirata, byte bajo - 4
	ld c,a			;b8e5   ; la X del pirata, byte bajo, a C
	ld a,b			;b8e6
	add a,008h		;b8e7   ; A + 8
	ld b,a			;b8e9
	ld de,05a60h		;b8ea
	jr pinta_la_antorcha_4		;b8ed   ; adelante, a 0xB8F6
pinta_la_antorcha_3:
	ld de,05aa0h		;b8ef
	ld a,b			;b8f2   ; la X del pirata, byte alto, a A
	sub 004h		;b8f3   ; la X del pirata, byte alto - 4
	ld b,a			;b8f5   ; la X del pirata, byte alto, a B
pinta_la_antorcha_4:
	ld hl,00210h		;b8f6
	jp pinta_una_figura		;b8f9   ; con mascara, en cualquier punto
enciende_el_canion:		; Detras del de cubierta, con la antorcha en la mano
	ld a,(08e58h)		;b8fc   ; la antorcha, 255 en la mano, y luego los pasos del canionazo
	cp 0ffh		;b8ff   ; es 0xFF? (la antorcha)
	ret nz			;b901   ; sale de enciende_el_canion si no es igual (la antorcha)
	call casilla_del_pirata		;b902   ; en el plano, par
	ld a,(08e41h)		;b905   ; la zona del barco
	and a			;b908   ; es cero? (la zona del barco)
	ret nz			;b909   ; sale de enciende_el_canion si no es cero: la zona del barco
	ld a,078h		;b90a
	cp l			;b90c
	ret nz			;b90d   ; sale de enciende_el_canion si no es igual
	ld a,012h		;b90e
	cp h			;b910
	ret nz			;b911   ; sale de enciende_el_canion si no es igual
	call lo_que_se_ve		;b912   ; las casillas del plano que caben en la ventana
	ld a,079h		;b915   ; 0x79 menos L
	sub l			;b917   ; 0x79 menos L - L
	ld (08e59h),a		;b918   ; guarda la columna de la bala de canion
	ld a,00ah		;b91b   ; 0x0A menos H
	sub h			;b91d   ; 0x0A menos H - H
	ld (08e5ah),a		;b91e   ; guarda la fila de la bala de canion
	cp 00ah		;b921   ; 0x0A?
	jr c,enciende_el_canion_1		;b923   ; si: adelante, a 0xB934: lo que falta por correr a lo alto
	cp 017h		;b925   ; 0x17?
	jr nc,enciende_el_canion_1		;b927   ; no: adelante, a 0xB934: lo que falta por correr a lo alto
	ld a,00eh		;b929   ; 0x0E, para la antorcha
	ld (08e58h),a		;b92b   ; guarda la antorcha, 255 en la mano, y luego los pasos del canionazo
	ld a,005h		;b92e   ; 5, para el efecto pedido
	ld (0a43fh),a		;b930   ; guarda el efecto pedido
	ret			;b933   ; fin de enciende_el_canion
enciende_el_canion_1:
	ld a,0ffh		;b934   ; 0xFF, para lo que falta por correr a lo alto
	ld (08e2fh),a		;b936   ; guarda lo que falta por correr a lo alto
	ret			;b939   ; fin de enciende_el_canion
vuela_la_bala:		; Catorce pasos; al caer rompe la pasarela y no llegan mas enemigos
	ld a,(08e58h)		;b93a   ; la antorcha, 255 en la mano, y luego los pasos del canionazo
	and a			;b93d   ; es cero? (la antorcha)
	ret z			;b93e   ; sale de vuela_la_bala si es cero: la antorcha
	cp 0ffh		;b93f   ; es 0xFF?
	ret z			;b941   ; sale de vuela_la_bala si es igual
	dec a			;b942
	ld (08e58h),a		;b943   ; guarda la antorcha, 255 en la mano, y luego los pasos del canionazo
	ld e,a			;b946
	ld d,000h		;b947   ; D a cero: solo cuenta E
	ld hl,09210h		;b949   ; que dibujo va en cada uno de los catorce
	add hl,de			;b94c   ; que dibujo va en cada uno de los catorce + DE
	ld a,(hl)			;b94d   ; lee que dibujo va en cada uno de los catorce
	add a,a			;b94e   ; x 4: que dibujo va en cada uno de los catorce
	add a,a			;b94f   ; x 4: que dibujo va en cada uno de los catorce
	ld e,a			;b950   ; que dibujo va en cada uno de + que dibujo va en, a E
	ld hl,0922ch		;b951   ; donde esta cada uno, su ancho y su alto
	add hl,de			;b954   ; donde esta cada uno, su ancho y su alto + DE
	ld e,(hl)			;b955   ; E, byte bajo de donde esta cada uno, su ancho y su alto
	inc hl			;b956   ; HL al byte siguiente de donde esta cada uno, su ancho y su alto
	ld d,(hl)			;b957   ; D, byte alto de donde esta cada uno, su ancho y su alto
	inc hl			;b958   ; HL al byte siguiente de donde esta cada uno, su ancho y su alto
	ld c,(hl)			;b959   ; C, byte bajo de donde esta cada uno, su ancho y su alto
	inc hl			;b95a   ; HL al byte siguiente de donde esta cada uno, su ancho y su alto
	ld b,(hl)			;b95b   ; B, byte alto de donde esta cada uno, su ancho y su alto
	push bc			;b95c   ; guarda BC, que saldra en HL
	ld a,(08e58h)		;b95d   ; la antorcha, 255 en la mano, y luego los pasos del canionazo
	ld c,a			;b960   ; la antorcha, a C
	ld b,000h		;b961   ; B a cero: solo cuenta C
	ld hl,0921eh		;b963   ; lo que sube en cada paso
	add hl,bc			;b966   ; lo que sube en cada paso + BC
	ld b,(hl)			;b967   ; B, de lo que sube en cada paso
	pop hl			;b968   ; HL, con lo que habia en BC
	ld a,(08e5ah)		;b969   ; la fila de la bala de canion
	sub b			;b96c   ; la fila de la bala de canion - lo que sube en cada paso
	ld (08e5ah),a		;b96d   ; guarda la fila de la bala de canion
	cp 017h		;b970   ; la fila de la bala de canion - lo que sube en: 0x17?
	jr nc,vuela_la_bala_1		;b972   ; no: adelante, a 0xB98C: la antorcha
	sla a		;b974   ; la fila de la bala de canion - lo que sube en: x 2
	sla a		;b976   ; la fila de la bala de canion - lo que sube en: x 2
	sla a		;b978   ; la fila de la bala de canion - lo que sube en: x 2
	ld b,a			;b97a   ; la fila de la bala de canion - lo que sube en, a B
	ld a,(08e59h)		;b97b   ; la columna de la bala de canion
	cp 017h		;b97e   ; la columna de la bala de canion: 0x17?
	jr nc,vuela_la_bala_1		;b980   ; no: adelante, a 0xB98C: la antorcha
	sla a		;b982   ; la columna de la bala de canion: x 2
	sla a		;b984   ; la columna de la bala de canion: x 2
	sla a		;b986   ; la columna de la bala de canion: x 2
	ld c,a			;b988   ; la columna de la bala de canion, a C
	call pinta_una_figura		;b989   ; con mascara, en cualquier punto
vuela_la_bala_1:
	ld a,(08e58h)		;b98c   ; la antorcha, 255 en la mano, y luego los pasos del canionazo
	cp 002h		;b98f   ; la antorcha: 2?
	ret nz			;b991   ; sale de vuela_la_bala si no es igual (la antorcha)
	ld a,0ffh		;b992   ; 0xFF, para si se ha roto la pasarela
	ld (08e57h),a		;b994   ; guarda si se ha roto la pasarela
	ld hl,0c1cbh		;b997   ; la loseta de la pasarela en el plano
	ld (hl),035h		;b99a   ; 0x35, en la loseta de la pasarela en el plano
	ld a,006h		;b99c   ; 6, para el efecto pedido
	ld (0a43fh),a		;b99e   ; guarda el efecto pedido
	ret			;b9a1   ; fin de vuela_la_bala
parpadea_la_proteccion:		; En el marcador
	ld a,(08e3ch)		;b9a2   ; lo que dura la proteccion
	and a			;b9a5   ; es cero? (lo que dura la proteccion)
	ret z			;b9a6   ; sale de parpadea_la_proteccion si es cero: lo que dura la proteccion
	dec a			;b9a7
	ld (08e3ch),a		;b9a8   ; guarda lo que dura la proteccion
	jr z,parpadea_la_proteccion_2		;b9ab   ; si: adelante, a 0xB9C0: ocho veces cada byte
	ld de,09b68h		;b9ad   ; los dos con los que parpadea, y el de despues
	bit 0,a		;b9b0   ; bit 0 de A?
	jr z,parpadea_la_proteccion_1		;b9b2   ; no: adelante, a 0xB9B7
	ld de,09b6ch		;b9b4
parpadea_la_proteccion_1:
	ld hl,06ec8h		;b9b7
	ld bc,00202h		;b9ba
	jp rellena_casillas		;b9bd   ; ocho veces cada byte
parpadea_la_proteccion_2:
	ld de,09b70h		;b9c0
	ld hl,06ec8h		;b9c3
	ld bc,00202h		;b9c6
	call rellena_casillas		;b9c9   ; ocho veces cada byte
	jp repon_el_arma		;b9cc   ; si la hay
casilla_del_pirata:		; En el plano, par
	call lo_que_se_ve		;b9cf   ; las casillas del plano que caben en la ventana
	ld a,(08e23h)		;b9d2   ; la X del pirata
	srl a		;b9d5   ; entre 8: la X del pirata
	srl a		;b9d7   ; entre 8: la X del pirata
	srl a		;b9d9   ; entre 8: la X del pirata
	add a,l			;b9db   ; la X del pirata + L
	inc a			;b9dc
	ld l,a			;b9dd
	res 0,l		;b9de   ; quita el bit 0 de L
	ld a,(08e24h)		;b9e0   ; la Y del pirata
	srl a		;b9e3   ; entre 8: la Y del pirata
	srl a		;b9e5   ; entre 8: la Y del pirata
	srl a		;b9e7   ; entre 8: la Y del pirata
	add a,h			;b9e9   ; la Y del pirata + H
	inc a			;b9ea
	ld h,a			;b9eb
	res 0,h		;b9ec   ; quita el bit 0 de H
	ret			;b9ee   ; fin de casilla_del_pirata
saca_el_decimo_cofre:		; Con los nueve abiertos y sin enemigos
	ld a,(08e41h)		;b9ef   ; la zona del barco
	cp 003h		;b9f2   ; la zona del barco: 3?
	ret nz			;b9f4   ; sale de saca_el_decimo_cofre si no es igual (la zona del barco)
	ld a,(08e3dh)		;b9f5   ; los cofres abiertos
	cp 009h		;b9f8   ; los cofres abiertos: 9?
	ret nz			;b9fa   ; sale de saca_el_decimo_cofre si no es igual (los cofres abiertos)
	ld a,(08e37h)		;b9fb   ; los enemigos que faltan por salir
	and a			;b9fe   ; es cero? (los enemigos que faltan por salir)
	ret nz			;b9ff   ; sale de saca_el_decimo_cofre si no es cero: los enemigos que faltan por salir
	ld hl,0900ch		;ba00   ; los enemigos
	ld de,00007h		;ba03   ; 7: para sumarlo
	ld b,009h		;ba06   ; 9 vueltas
saca_el_decimo_cofre_1:
	ld a,(hl)			;ba08   ; lee los enemigos
	and a			;ba09   ; mira si A es cero
	ret nz			;ba0a   ; sale de saca_el_decimo_cofre si no es cero
	add hl,de			;ba0b   ; los enemigos + 7: para sumarlo
	djnz saca_el_decimo_cofre_1		;ba0c   ; repite desde 0xBA08, 9 vueltas
	ld b,001h		;ba0e
	ld hl,091eeh		;ba10
	ex af,af'			;ba13   ; guarda A en el otro juego
	ld bc,0385ch		;ba14
	jp abre_el_cofre		;ba17   ; cambia sus dos losetas y deja lo que habia
pinta_las_balas:		; Dos cifras
	ld hl,08e29h		;ba1a   ; las balas de la pistola
	ld a,030h		;ba1d
	rld		;ba1f
	push af			;ba21   ; guarda A y banderas mientras llama a pinta_una_letra
	push hl			;ba22   ; guarda HL mientras llama a pinta_una_letra
	ex af,af'			;ba23   ; guarda A en el otro juego
	ld a,081h		;ba24
	ex af,af'			;ba26   ; recupera el A guardado: ocho lineas y su color
	ld hl,056c0h		;ba27
	call pinta_una_letra		;ba2a   ; ocho lineas y su color
	pop hl			;ba2d   ; HL otra vez, como en 0xBA22
	pop af			;ba2e   ; A y banderas otra vez, como en 0xBA21
	rld		;ba2f
	push af			;ba31   ; guarda A y banderas mientras llama a pinta_una_letra
	push hl			;ba32   ; guarda HL mientras llama a pinta_una_letra
	ld hl,05700h		;ba33
	call pinta_una_letra		;ba36   ; ocho lineas y su color
	pop hl			;ba39   ; HL otra vez, como en 0xBA32
	pop af			;ba3a   ; A y banderas otra vez, como en 0xBA31
	rld		;ba3b
	ret			;ba3d   ; fin de pinta_las_balas
sin_municion:		; Si faltan cofres por abrir, se acabo
	ld a,(08e3eh)		;ba3e   ; las pistolas cogidas
	cp 00eh		;ba41   ; las pistolas cogidas: 0x0E?
	ret nz			;ba43   ; sale de sin_municion si no es igual (las pistolas cogidas)
	ld a,(08e3dh)		;ba44   ; los cofres abiertos
	cp 009h		;ba47   ; los cofres abiertos: 9?
	ret z			;ba49   ; sale de sin_municion si es igual (los cofres abiertos)
	ld hl,04000h		;ba4a
	ld de,003e8h		;ba4d
	ld bc,01800h		;ba50   ; 6144 bytes
	ldir		;ba53   ; copia BC bytes de HL a DE
	call borra_la_pantalla		;ba55   ; los colores a negro
	ld de,0a2fah		;ba58
	ld hl,04800h		;ba5b
	call escribe		;ba5e   ; un texto
	ld de,0a358h		;ba61
	ld hl,05238h		;ba64
	call escribe		;ba67   ; un texto
	call espera_que_suelten		;ba6a   ; hasta que no haya ninguna
	call espera_una_tecla		;ba6d   ; hasta que haya alguna
	ld hl,003e8h		;ba70
	ld de,04000h		;ba73
	ld bc,01800h		;ba76   ; 6144 bytes
	ldir		;ba79   ; copia BC bytes de HL a DE
	jp partida_nueva		;ba7b   ; menu, y todo a su sitio

; ----------------------------------------------------------------------
; DATOS banderas: Una por cada numero de calaveras
;   0xba7e..0xbc7e  (512 bytes)
DATA_banderas:
	defb 0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; ba7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0cfh,003h,000h,000h	; ba8e  ................
	defb 000h,000h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh,03fh,03fh,01fh,088h,0d0h,0ech,0eeh,0e0h	; ba9e  ........??......
	defb 0f1h,0f8h,0fdh,0eah,0c8h,08ch,01fh,03fh,03fh,03fh,0ffh,0ffh,0ffh,0ffh,03fh,007h	; baae  .......???....?.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0f8h,011h,00bh,06fh,0efh,00fh	; babe  ...?.........o..
	defb 01fh,03fh,07fh,0afh,027h,063h,0f0h,0f8h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h	; bace  .?..'c..........
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,07fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh	; bade  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,000h,000h	; baee  ................
	defb 0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0fch,0ffh,0ffh,0ffh,0ffh,0ffh	; bafe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,003h,000h,000h	; bb0e  ................
	defb 000h,000h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh,03fh,03fh,01fh,088h,0d0h,0ech,0eeh,0e0h	; bb1e  ........??......
	defb 0f1h,0f8h,0fdh,0fah,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,007h	; bb2e  ..............?.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,00fh,06fh,0efh,00fh	; bb3e  ...?.........o..
	defb 01fh,03fh,07fh,0afh,027h,063h,0f0h,0f8h,0f9h,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h	; bb4e  .?..'c..........
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb5e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,000h,000h	; bb6e  ................
	defb 0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb7e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,003h,000h,000h	; bb8e  ................
	defb 000h,000h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f8h,0f0h,0ech,0eeh,0e0h	; bb9e  ................
	defb 0f1h,0f8h,0fdh,0fah,0f8h,0fch,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,007h	; bbae  ..............?.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,01fh,00fh,06fh,0efh,00fh	; bbbe  ...?.........o..
	defb 01fh,03fh,07fh,0bfh,03fh,07fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h	; bbce  .?..?...........
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbde  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,000h,000h	; bbee  ................
	defb 0fch,0feh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbfe  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cfh,003h,000h,000h	; bc0e  ................
	defb 000h,000h,0c0h,0f8h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc1e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,03fh,007h	; bc2e  ..............?.
	defb 000h,000h,000h,03fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc3e  ...?............
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0e0h	; bc4e  ................
	defb 000h,000h,01fh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc5e  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0fch,0e0h,000h,000h	; bc6e  ................

; ----------------------------------------------------------------------
; DATOS botella: La del marcador
;   0xbc7e..0xbc8e  (16 bytes)
DATA_botella:
	defb 000h,03ch,034h,018h,018h,034h,07ah,07ah,03ah,05ah,05ah,05ah,03ah,07ah,07eh,000h	; bc7e  .<4..4zz:ZZZ:z~.

; ----------------------------------------------------------------------
; DATOS bala_de_canion: Siete dibujos: crece, cae y revienta
;   0xbc8e..0xbeae  (544 bytes)
DATA_bala_de_canion:
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0fch,07fh,000h,000h	; bc8e  ................
	defb 0fbh,0bfh,003h,080h,0f4h,0dfh,004h,0c0h,0edh,0efh,00dh,0e0h,0efh,0efh,00fh,0e0h	; bc9e  ................
	defb 0efh,0efh,00fh,0e0h,0f7h,0dfh,007h,0c0h,0fbh,0bfh,003h,080h,0fch,07fh,000h,000h	; bcae  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; bcbe  ................
	defb 0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0f8h,03fh,000h,000h,0f7h,0dfh,007h,0c0h	; bcce  .........?......
	defb 0ech,0efh,00ch,0e0h,0d9h,0f7h,019h,0f0h,0dbh,0f7h,01bh,0f0h,0dfh,0f7h,01fh,0f0h	; bcde  ................
	defb 0dfh,0f7h,01fh,0f0h,0dfh,0f7h,01fh,0f0h,0efh,0efh,00fh,0e0h,0f7h,0dfh,007h,0c0h	; bcee  ................
	defb 0f8h,03fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; bcfe  .?..............
	defb 0ffh,0ffh,000h,000h,0fch,07fh,000h,000h,0f3h,09fh,003h,080h,0efh,0efh,00fh,0e0h	; bd0e  ................
	defb 0d9h,0f7h,019h,0f0h,0d3h,0f7h,013h,0f0h,0b3h,0fbh,033h,0f8h,0bfh,0fbh,03fh,0f8h	; bd1e  ..........3...?.
	defb 0bfh,0fbh,03fh,0f8h,0dfh,0f7h,01fh,0f0h,0dfh,0f7h,01fh,0f0h,0efh,0efh,00fh,0e0h	; bd2e  ..?.............
	defb 0f3h,09fh,003h,080h,0fch,07fh,000h,000h,0ffh,0ffh,000h,000h,0ffh,0ffh,000h,000h	; bd3e  ................
	defb 0efh,0ffh,0e7h,000h,000h,000h,0d7h,0ffh,0dbh,010h,000h,018h,0bbh,0ffh,0b5h,038h	; bd4e  ...............8
	defb 000h,034h,06bh,0ffh,0beh,068h,000h,03eh,07dh,0ffh,0ddh,07ch,000h,01ch,0bdh,0ffh	; bd5e  .4k..h.>}..|....
	defb 013h,03ch,000h,010h,0ddh,0feh,0cfh,01ch,000h,0c0h,0e5h,0d2h,0bfh,004h,000h,080h	; bd6e  .<..............
	defb 0fbh,0adh,07fh,000h,02ch,000h,0ffh,07ch,0ffh,000h,07ch,000h,0deh,0ffh,07fh,000h	; bd7e  ....,..|..|.....
	defb 0ffh,000h,0aeh,0ffh,06fh,020h,0ffh,000h,0ddh,0ffh,097h,001h,0ffh,090h,0fdh,0ffh	; bd8e  ....o ..........
	defb 0afh,001h,0ffh,080h,0feh,0ffh,03fh,000h,0ffh,000h,0ffh,07fh,03fh,000h,07fh,000h	; bd9e  ......?.....?...
	defb 0ffh,09eh,0bfh,000h,01eh,000h,0fdh,0e9h,05fh,000h,008h,040h,0cah,0f7h,067h,002h	; bdae  ........_..@..g.
	defb 000h,060h,0b6h,0ffh,09bh,036h,000h,018h,0bdh,0ffh,0bdh,03ch,000h,03ch,05dh,0ffh	; bdbe  .`...6.....<.<].
	defb 0bdh,05ch,000h,03ch,0b3h,0ffh,0dbh,030h,000h,018h,0cfh,0ffh,0e7h,000h,000h,000h	; bdce  .\.<...0........
	defb 0cfh,0ffh,0f8h,000h,000h,000h,0b7h,0ffh,0f6h,030h,000h,006h,057h,0ffh,0eah,050h	; bdde  .........0..W..P
	defb 000h,00ah,097h,003h,0f5h,010h,000h,004h,0ech,0fch,07bh,000h,0fch,000h,0fbh,0ffh	; bdee  ..........{.....
	defb 0bfh,003h,0ffh,080h,0f7h,0ffh,0bfh,007h,0ffh,080h,0f7h,0ffh,0dfh,007h,0ffh,0c0h	; bdfe  ................
	defb 0f7h,0ffh,0efh,007h,0ffh,0e0h,0f7h,0ffh,0dfh,007h,0ffh,0c0h,0f7h,0d7h,0efh,007h	; be0e  ................
	defb 0d7h,0e0h,0f7h,0efh,0dfh,007h,0efh,0c0h,0ebh,0f7h,0efh,00bh,0f7h,0e0h,0efh,0ffh	; be1e  ................
	defb 0f7h,00fh,0ffh,0f0h,0efh,0ffh,0f7h,00fh,0ffh,0f0h,0efh,0ffh,0efh,00fh,0ffh,0e0h	; be2e  ................
	defb 0f7h,0ffh,0efh,007h,0ffh,0e0h,0fbh,0ffh,0dfh,003h,0ffh,0c0h,0fbh,0fdh,0bfh,003h	; be3e  ................
	defb 0fdh,080h,0cdh,0fah,063h,001h,0fah,000h,0b6h,005h,0edh,030h,000h,00ch,097h,0ffh	; be4e  ....c......0....
	defb 0ebh,010h,000h,008h,06fh,0ffh,0f5h,060h,000h,004h,09fh,0ffh,0fbh,000h,000h,000h	; be5e  ....o..`........
	defb 0dfh,0ffh,0fch,000h,000h,000h,0afh,0ffh,0fah,020h,000h,002h,0d8h,03fh,0f5h,000h	; be6e  ......... ...?..
	defb 000h,004h,0b7h,0c4h,01bh,027h,0c0h,000h,0eeh,0fbh,0efh,00eh,0fbh,0e0h,0edh,077h	; be7e  .....'.........w
	defb 057h,00dh,077h,050h,0dah,0aah,0bbh,01ah,0aah,0b8h,0d5h,055h,05bh,015h,055h,058h	; be8e  W.wP.......U[.UX
	defb 0dah,0bah,0abh,01ah,0aah,0a8h,0b5h,07fh,055h,035h,045h,054h,0aah,0bfh,0adh,02ah	; be9e  ........U5ET...*

; ----------------------------------------------------------------------
; DATOS letras: Ocho bytes cada una, desde la 0
;   0xbeae..0xc008  (346 bytes)
DATA_letras:
	defb 0a0h,0ach,0b5h,07fh,0d5h,035h,040h,054h,0bah,0ffh,0adh,03ah,080h,0ach,0d5h,07fh	; beae  .....5@T...:....
	defb 05bh,015h,051h,058h,0dah,0aeh,0bbh,01ah,0aah,0b8h,0ddh,055h,057h,01dh,055h,050h	; bebe  [.QX.......UW.UP
	defb 0eah,0aah,0b7h,00ah,0aah,0b0h,0edh,055h,06fh,00dh,055h,060h,0f6h,0aah,0afh,006h	; bece  .......Uo.U`....
	defb 0aah,0a0h,0f5h,05dh,05fh,005h,05dh,040h,0d6h,0bfh,0bbh,006h,0bfh,080h,0a9h,0e0h	; bede  ...]_.]@........
	defb 075h,021h,0e0h,004h,05eh,01fh,0eah,040h,000h,00ah,03fh,0ffh,0f5h,000h,000h,000h	; beee  u!..^..@..?.....
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0f8h,0f0h,0ffh,000h,000h,000h,0e5h,04fh,07fh,005h	; befe  .............O..
	defb 00fh,000h,0deh,0aah,0bfh,01eh,02ah,080h,0d5h,055h,06fh,015h,015h,000h,0eah,0eah	; bf0e  ......*..Uo.....
	defb 0d7h,00ah,002h,010h,0d5h,0fdh,0abh,014h,000h,028h,0ebh,0ffh,0d7h,028h,000h,014h	; bf1e  .........(...(..
	defb 0d7h,0ffh,0ebh,010h,000h,008h,0efh,0ffh,0dfh,000h,000h,01ch,0ffh,0ffh,0abh,000h	; bf2e  ................
	defb 000h,028h,0dfh,0ffh,0d7h,000h,000h,014h,0afh,0ffh,0efh,020h,000h,00ch,0dfh,0ffh	; bf3e  .(......... ....
	defb 0d7h,000h,000h,014h,0afh,0ffh,0efh,020h,000h,028h,05fh,0ffh,0dfh,050h,000h,010h	; bf4e  ....... .(_..P..
	defb 0afh,0ffh,0efh,020h,000h,000h,057h,0ffh,0ffh,050h,000h,000h,0abh,0ffh,0bfh,02ah	; bf5e  ... ..W..P.....*
	defb 000h,010h,0b5h,0fdh,05fh,034h,000h,050h,0bah,0fah,0bfh,03ah,002h,0a0h,0d5h,0f5h	; bf6e  ...._4.P...:....
	defb 05fh,014h,005h,040h,0eah,0fah,0bfh,002h,08ah,0a0h,0fdh,07fh,0ffh,000h,000h,000h	; bf7e  _..@............
	defb 0e3h,000h,0ddh,01ch,0beh,03eh,07fh,07fh,094h,014h,0aah,02ah,077h,077h,075h,075h	; bf8e  .....>.....*wwuu
	defb 0bdh,0bdh,0a6h,0a6h,0bch,0bch,05dh,01ch,0d5h,014h,0d5h,014h,0d5h,014h,0b6h,036h	; bf9e  ......]........6
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,03eh,03eh,02eh,0dfh,0aeh,09ch,084h	; bfae  .........>>.....
	defb 000h,000h,000h,000h,058h,0bdh,05ah,03eh,000h,000h,000h,000h,0b1h,07ah,0b5h,01ch	; bfbe  ....X.Z>.....z..
	defb 000h,004h,000h,004h,064h,0f5h,07eh,03fh,000h,000h,000h,040h,000h,000h,000h,0eeh	; bfce  ....d.~?...@....
	defb 0ffh,03ch,03eh,02fh,017h,012h,00dh,002h,0ffh,0fah,07ah,055h,082h,0fah,05bh,032h	; bfde  .<>/......zU..[2
	defb 0ffh,0f5h,07ah,051h,080h,000h,000h,000h,0feh,0f5h,0d4h,024h,004h,000h,004h,004h	; bfee  ..zQ.......$....
	defb 000h,000h,080h,000h,000h,000h,000h,000h,000h,018h	; bffe  ..........

; ----------------------------------------------------------------------
; DATOS letras_y_dibujos: Las demas letras y piezas del marcador
;   0xc008..0xc18e  (390 bytes)
DATA_letras_y_dibujos:
	defb 018h,07eh,07eh,018h,018h,000h,000h,000h,000h,000h,018h,018h,018h,030h,000h,000h	; c008  .~~..........0..
	defb 000h,03eh,03eh,000h,000h,000h,000h,000h,000h,000h,000h,018h,018h,000h,01ch,022h	; c018  .>>............"
	defb 059h,051h,059h,022h,01ch,000h,03ch,07eh,066h,066h,066h,07eh,03ch,000h,018h,038h	; c028  YQY"..<~fff~<..8
	defb 038h,018h,018h,018h,03ch,000h,03ch,07eh,046h,00ch,030h,07eh,07eh,000h,03ch,07eh	; c038  8...<.<~F.0~~.<~
	defb 062h,00ch,062h,07eh,03ch,000h,00ch,01ch,02ch,04ch,07eh,07eh,018h,000h,07eh,07eh	; c048  b.b~<...,L~~..~~
	defb 040h,07ch,002h,042h,07ch,000h,03ch,07ch,040h,07ch,062h,062h,03ch,000h,07eh,07eh	; c058  @|.B|.<|@|bb<.~~
	defb 006h,00ch,018h,010h,010h,000h,03ch,066h,066h,03ch,066h,066h,03ch,000h,03ch,066h	; c068  ......<ff<ff<.<f
	defb 066h,03eh,006h,066h,03ch,000h,000h,000h,018h,018h,000h,018h,018h,000h,000h,000h	; c078  f>.f<...........
	defb 030h,030h,000h,030h,030h,060h,000h,004h,00ch,018h,030h,018h,00ch,000h,000h,000h	; c088  00.00`....0.....
	defb 03eh,03eh,000h,03eh,03eh,000h,000h,010h,018h,00ch,006h,00ch,018h,000h,018h,018h	; c098  >>.>>...........
	defb 000h,018h,018h,018h,018h,018h,018h,018h,018h,018h,018h,000h,018h,018h,010h,010h	; c0a8  ................
	defb 010h,044h,044h,0d6h,0c6h,000h,054h,0c6h,0c2h,0d4h,0c2h,0c6h,0d4h,000h,054h,0c6h	; c0b8  .DD...T.......T.
	defb 0c2h,0c0h,0c2h,0c6h,054h,000h,050h,0c4h,0c2h,0c2h,0c2h,0c4h,0d0h,000h,056h,0c2h	; c0c8  ....T.P.......V.
	defb 0c0h,0d0h,0c0h,0c2h,056h,000h,054h,0c2h,0c0h,0c0h,0d0h,0c0h,0c0h,000h,054h,0c6h	; c0d8  ....V.T.......T.
	defb 0c2h,0c0h,0c6h,0c6h,054h,000h,0c2h,0c2h,0c2h,0d6h,0c2h,0c2h,0c2h,000h,0deh,018h	; c0e8  ....T...........
	defb 018h,018h,018h,018h,0deh,000h,016h,006h,002h,002h,0c2h,0c6h,054h,000h,0c4h,0c4h	; c0f8  ............T...
	defb 0d0h,0d0h,0c0h,0c4h,0c4h,000h,060h,060h,060h,060h,060h,062h,06ah,000h,082h,0c6h	; c108  ......`````bj...
	defb 0c6h,0d6h,0d6h,0c6h,0c6h,000h,086h,0c6h,0c6h,0d6h,0deh,0ceh,0c6h,000h,054h,0c6h	; c118  ..............T.
	defb 0c2h,0c2h,0c2h,0c6h,054h,000h,0d4h,0c6h,0c2h,0c6h,0d4h,0c0h,0c0h,000h,054h,0c6h	; c128  ....T.........T.
	defb 0c2h,0c2h,0d2h,0ceh,054h,000h,0d4h,0c6h,0c2h,0c2h,0d4h,0c4h,0c2h,000h,06ch,0ech	; c138  ....T.........l.
	defb 0c0h,06ch,082h,0eeh,06ch,000h,05ah,05ah,05ah,018h,018h,018h,03ch,000h,044h,0c6h	; c148  .l..l.ZZZ...<.D.
	defb 0c6h,0c6h,0c6h,0c6h,06ch,000h,082h,0c2h,0c6h,0c6h,0c6h,06ch,028h,000h,082h,0c6h	; c158  ....l......l(...
	defb 0c6h,0d6h,0d6h,0d6h,044h,000h,082h,0c6h,06ch,028h,028h,06ch,0c6h,000h,082h,0c6h	; c168  ....D...l((l....
	defb 054h,010h,010h,010h,038h,000h,0f6h,076h,004h,008h,010h,076h,0f6h,000h,09ah,0c6h	; c178  T...8..v...v....
	defb 0c6h,0d6h,0deh,0ceh,0c6h,000h	; c188

; ----------------------------------------------------------------------
; DATOS plano_de_la_cubierta: 36 por 18 losetas: colores y loseta
;   0xc18e..0xc69e  (1296 bytes)
DATA_plano_de_la_cubierta:
	defb 000h,03dh,000h,093h,066h,014h,000h,093h,000h,093h,000h,093h,000h,093h,000h,093h	; c18e  .=..f...........
	defb 000h,093h,066h,014h,000h,093h,000h,093h,000h,093h,000h,093h,000h,093h,066h,014h	; c19e  ..f...........f.
	defb 000h,093h,000h,093h,000h,093h,000h,093h,000h,093h,066h,014h,000h,093h,000h,093h	; c1ae  ..........f.....
	defb 000h,093h,000h,093h,000h,093h,000h,093h,000h,093h,000h,093h,066h,02fh,000h,093h	; c1be  ............f/..
	defb 000h,093h,000h,093h,000h,093h,000h,093h,066h,006h,066h,007h,066h,009h,066h,007h	; c1ce  ........f.f.f.f.
	defb 066h,007h,066h,007h,066h,007h,066h,007h,066h,007h,066h,009h,066h,007h,066h,007h	; c1de  f.f.f.f.f.f.f.f.
	defb 066h,007h,066h,007h,066h,007h,066h,009h,066h,007h,066h,007h,066h,007h,066h,007h	; c1ee  f.f.f.f.f.f.f.f.
	defb 066h,007h,066h,009h,066h,007h,066h,007h,066h,007h,066h,007h,066h,007h,066h,007h	; c1fe  f.f.f.f.f.f.f.f.
	defb 066h,007h,066h,007h,066h,000h,066h,007h,066h,007h,000h,031h,000h,032h,000h,033h	; c20e  f.f.f.f.f..1.2.3
	defb 066h,00ch,066h,000h,066h,00ah,066h,020h,066h,000h,066h,000h,066h,000h,066h,000h	; c21e  f.f.f.f f.f.f.f.
	defb 066h,000h,066h,00ah,064h,039h,064h,039h,066h,000h,066h,000h,066h,000h,066h,00ah	; c22e  f.f.d9d9f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,00ah,066h,020h,066h,020h	; c23e  f.f.f.f.f.f.f f 
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,036h,066h,000h	; c24e  f.f.f.f.f.f.f6f.
	defb 066h,000h,066h,000h,066h,000h,000h,034h,067h,016h,067h,02eh,066h,000h,066h,020h	; c25e  f.f.f..4g.g.f.f 
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,033h,038h	; c26e  f.f.f.f.f.f.f.38
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,001h	; c27e  f.f.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,020h,066h,020h,066h,000h,066h,000h,066h,000h,066h,001h	; c28e  f.f.f f f.f.f.f.
	defb 066h,001h,066h,000h,066h,037h,066h,001h,066h,000h,066h,000h,066h,000h,055h,038h	; c29e  f.f.f7f.f.f.f.U8
	defb 067h,016h,066h,02eh,066h,000h,066h,000h,067h,02eh,066h,000h,066h,000h,066h,000h	; c2ae  g.f.f.f.g.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,001h,067h,038h,066h,000h,066h,000h,066h,000h	; c2be  f.f.f.f.g8f.f.f.
	defb 066h,000h,066h,001h,067h,02eh,066h,001h,066h,000h,066h,000h,066h,020h,066h,020h	; c2ce  f.f.g.f.f.f.f f 
	defb 027h,0a7h,027h,0a8h,027h,0a8h,027h,0a9h,066h,001h,066h,000h,066h,00ah,066h,020h	; c2de  '.'.'.'.f.f.f.f 
	defb 066h,001h,066h,001h,066h,000h,055h,038h,067h,016h,066h,000h,066h,000h,067h,02eh	; c2ee  f.f.f.U8g.f.f.g.
	defb 066h,000h,066h,000h,066h,000h,066h,002h,066h,003h,044h,038h,065h,02eh,065h,02eh	; c2fe  f.f.f.f.f.D8e.e.
	defb 033h,038h,066h,000h,066h,000h,066h,000h,066h,000h,067h,02eh,067h,02eh,067h,02eh	; c30e  38f.f.f.f.g.g.g.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,027h,022h,027h,023h,027h,023h,027h,024h	; c31e  f.f.f.f.'"'#'#'$
	defb 066h,000h,066h,000h,066h,000h,066h,020h,066h,000h,066h,000h,066h,000h,064h,001h	; c32e  f.f.f.f f.f.f.d.
	defb 066h,00ch,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,020h	; c33e  f.f.f.f.f.f.f.f 
	defb 066h,000h,066h,001h,066h,000h,044h,038h,066h,000h,066h,000h,066h,000h,066h,000h	; c34e  f.f.f.D8f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c35e  f.f.f.f.f.f.f.f.
	defb 027h,022h,027h,023h,027h,023h,027h,024h,066h,000h,066h,000h,066h,000h,066h,000h	; c36e  '"'#'#'$f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,065h,001h,066h,000h,066h,002h,066h,003h,066h,000h	; c37e  f.f.f.e.f.f.f.f.
	defb 065h,02eh,066h,000h,027h,0a7h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a9h	; c38e  e.f.'.'.'.'.'.'.
	defb 066h,000h,066h,000h,066h,000h,011h,02ah,011h,02bh,011h,02bh,011h,02bh,011h,02bh	; c39e  f.f.f..*.+.+.+.+
	defb 011h,02ch,011h,02dh,066h,000h,066h,000h,027h,027h,027h,028h,027h,028h,027h,029h	; c3ae  .,.-f.f.'''('(')
	defb 066h,000h,066h,000h,066h,000h,007h,038h,066h,038h,066h,038h,064h,000h,064h,001h	; c3be  f.f.f..8f8f8d.d.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,027h,022h,027h,023h	; c3ce  f.f.f.f.f.f.'"'#
	defb 027h,023h,027h,023h,027h,023h,027h,024h,066h,000h,066h,000h,066h,000h,011h,0aah	; c3de  '#'#'#'$f.f.f...
	defb 011h,0abh,011h,0abh,011h,0abh,011h,0abh,011h,0ach,011h,0adh,064h,02eh,066h,001h	; c3ee  ............d.f.
	defb 067h,02eh,066h,001h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,038h	; c3fe  g.f.f.f.f.f.f.f8
	defb 066h,000h,066h,000h,066h,000h,064h,001h,066h,000h,066h,000h,066h,001h,066h,001h	; c40e  f.f.f.d.f.f.f.f.
	defb 066h,000h,066h,000h,027h,022h,027h,023h,027h,023h,027h,023h,027h,023h,027h,024h	; c41e  f.f.'"'#'#'#'#'$
	defb 066h,000h,067h,004h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c42e  f.g.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,001h,066h,000h,066h,004h,066h,000h,066h,000h,066h,000h	; c43e  f.f.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,038h,077h,038h,066h,038h,077h,038h,066h,000h	; c44e  f.f.f.f8w8f8w8f.
	defb 066h,00ch,066h,000h,066h,001h,066h,002h,066h,003h,066h,000h,027h,027h,027h,028h	; c45e  f.f.f.f.f.f.'''(
	defb 027h,028h,027h,028h,027h,028h,027h,029h,066h,000h,066h,000h,066h,000h,011h,02ah	; c46e  '('('(')f.f.f..*
	defb 011h,02bh,011h,02bh,011h,02bh,011h,02bh,011h,02ch,011h,02dh,066h,000h,066h,000h	; c47e  .+.+.+.+.,.-f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c48e  f.f.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,067h,001h,066h,00ch,066h,000h,066h,000h,066h,000h	; c49e  f.f.f.g.f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,065h,02eh,064h,02eh,066h,000h	; c4ae  f.f.f.f.f.e.d.f.
	defb 066h,000h,066h,000h,066h,000h,011h,0aah,011h,0abh,011h,0abh,011h,0abh,011h,0abh	; c4be  f.f.f...........
	defb 011h,0ach,011h,0adh,066h,000h,066h,000h,066h,000h,027h,0a7h,027h,0a8h,027h,0a8h	; c4ce  ....f.f.f.'.'.'.
	defb 027h,0a8h,027h,0a8h,027h,0a9h,066h,000h,064h,039h,067h,02eh,066h,000h,067h,001h	; c4de  '.'.'.f.d9g.f.g.
	defb 067h,016h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,001h	; c4ee  g.f.f.f.f.f.f.f.
	defb 066h,020h,066h,001h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c4fe  f f.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c50e  f.f.f.f.f.f.f.f.
	defb 066h,000h,027h,022h,027h,023h,027h,023h,027h,023h,027h,023h,027h,024h,066h,000h	; c51e  f.'"'#'#'#'#'$f.
	defb 066h,000h,067h,02eh,066h,000h,065h,001h,067h,016h,066h,000h,066h,020h,066h,000h	; c52e  f.g.f.e.g.f.f f.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,001h,066h,000h	; c53e  f.f.f.f.f.f.f.f.
	defb 007h,038h,066h,000h,066h,000h,065h,02eh,065h,02eh,065h,02eh,065h,02eh,065h,02eh	; c54e  .8f.f.e.e.e.e.e.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,027h,022h,027h,023h,027h,023h	; c55e  f.f.f.f.f.'"'#'#
	defb 027h,023h,027h,023h,027h,024h,066h,000h,067h,02eh,067h,02eh,066h,000h,064h,039h	; c56e  '#'#'$f.g.g.f.d9
	defb 067h,016h,066h,020h,066h,000h,066h,000h,066h,001h,066h,000h,066h,000h,065h,02eh	; c57e  g.f f.f.f.f.f.e.
	defb 066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c58e  f.f.f.f.f.f.f.f.
	defb 066h,000h,065h,02eh,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c59e  f.e.f.f.f.f.f.f.
	defb 066h,000h,027h,027h,027h,028h,027h,028h,027h,028h,027h,028h,027h,029h,066h,000h	; c5ae  f.'''('('('(')f.
	defb 067h,02eh,067h,02eh,066h,000h,064h,039h,066h,00ch,066h,000h,066h,08ah,066h,000h	; c5be  g.g.f.d9f.f.f.f.
	defb 066h,020h,066h,000h,066h,000h,066h,020h,066h,020h,066h,08ah,066h,000h,066h,000h	; c5ce  f f.f.f f f.f.f.
	defb 066h,000h,066h,000h,066h,000h,066h,08ah,066h,000h,066h,000h,066h,000h,066h,000h	; c5de  f.f.f.f.f.f.f.f.
	defb 067h,02eh,066h,08ah,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h,066h,000h	; c5ee  g.f.f.f.f.f.f.f.
	defb 066h,000h,066h,000h,066h,08ah,066h,000h,066h,000h,066h,000h,066h,000h,000h,0b4h	; c5fe  f.f.f.f.f.f.f...
	defb 006h,086h,066h,087h,066h,089h,066h,087h,066h,087h,066h,087h,066h,087h,066h,087h	; c60e  ..f.f.f.f.f.f.f.
	defb 066h,087h,066h,089h,066h,087h,066h,087h,066h,087h,066h,087h,066h,087h,066h,089h	; c61e  f.f.f.f.f.f.f.f.
	defb 066h,087h,066h,087h,066h,087h,066h,087h,066h,087h,066h,089h,066h,087h,066h,087h	; c62e  f.f.f.f.f.f.f.f.
	defb 066h,087h,066h,087h,066h,087h,066h,087h,066h,087h,066h,087h,066h,089h,066h,087h	; c63e  f.f.f.f.f.f.f.f.
	defb 066h,087h,000h,0b1h,000h,0b2h,000h,0b3h,000h,0bdh,066h,013h,066h,094h,066h,013h	; c64e  f.........f.f.f.
	defb 066h,013h,066h,013h,066h,013h,066h,013h,066h,013h,066h,094h,066h,013h,066h,013h	; c65e  f.f.f.f.f.f.f.f.
	defb 066h,013h,066h,013h,066h,013h,066h,094h,066h,013h,066h,013h,066h,013h,066h,013h	; c66e  f.f.f.f.f.f.f.f.
	defb 066h,013h,066h,094h,066h,013h,066h,013h,066h,013h,066h,013h,066h,013h,066h,013h	; c67e  f.f.f.f.f.f.f.f.
	defb 066h,013h,066h,013h,066h,094h,066h,013h,066h,013h,066h,013h,066h,013h,066h,013h	; c68e  f.f.f.f.f.f.f.f.

; ----------------------------------------------------------------------
; DATOS plano_del_camarote: 18 por 18 losetas
;   0xc69e..0xc926  (648 bytes)
DATA_plano_del_camarote:
	defb 076h,08fh,076h,08bh,076h,08bh,076h,099h,076h,099h,076h,012h,076h,08bh,076h,08bh	; c69e  v.v.v.v.v.v.v.v.
	defb 076h,099h,076h,08bh,076h,099h,076h,08bh,076h,099h,076h,08bh,076h,099h,076h,08bh	; c6ae  v.v.v.v.v.v.v.v.
	defb 076h,08bh,076h,090h,076h,00ch,075h,005h,077h,000h,077h,000h,076h,000h,076h,012h	; c6be  v.v.v.u.w.w.v.v.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h	; c6ce  w.w.w.w.w.w.w.w.
	defb 077h,000h,077h,000h,076h,000h,076h,00dh,076h,016h,077h,000h,077h,000h,077h,000h	; c6de  w.w.v.v.v.w.w.w.
	defb 076h,01ah,076h,012h,077h,000h,077h,000h,077h,000h,075h,005h,077h,000h,077h,000h	; c6ee  v.v.w.w.w.u.w.w.
	defb 077h,000h,077h,000h,036h,038h,077h,000h,076h,01ah,076h,00dh,076h,00ch,077h,000h	; c6fe  w.w.68w.v.v.v.w.
	defb 077h,000h,077h,000h,077h,000h,076h,012h,077h,000h,074h,02eh,077h,000h,077h,000h	; c70e  w.w.w.v.w.t.w.w.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,076h,00dh	; c71e  w.w.w.w.w.w.w.v.
	defb 076h,016h,077h,000h,076h,005h,077h,000h,075h,001h,076h,012h,077h,000h,074h,02eh	; c72e  v.w.v.w.u.v.w.t.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,075h,005h	; c73e  w.w.w.w.w.w.w.u.
	defb 077h,000h,076h,00dh,076h,00ch,077h,000h,077h,000h,077h,000h,075h,001h,076h,012h	; c74e  w.v.v.w.w.w.u.v.
	defb 077h,000h,074h,02eh,077h,000h,077h,000h,076h,081h,075h,001h,075h,001h,077h,000h	; c75e  w.t.w.w.v.u.u.w.
	defb 077h,000h,077h,000h,077h,000h,076h,00dh,076h,016h,074h,02eh,077h,000h,074h,02eh	; c76e  w.w.w.v.v.t.w.t.
	defb 075h,001h,076h,012h,076h,011h,076h,01fh,077h,000h,076h,012h,076h,011h,076h,098h	; c77e  u.v.v.v.w.v.v.v.
	defb 076h,011h,076h,011h,076h,011h,076h,011h,076h,011h,076h,011h,076h,016h,077h,000h	; c78e  v.v.v.v.v.v.v.w.
	defb 077h,000h,077h,000h,075h,001h,076h,012h,077h,000h,077h,000h,077h,000h,076h,012h	; c79e  w.w.u.v.w.w.w.v.
	defb 075h,02eh,077h,000h,077h,000h,075h,039h,075h,039h,077h,000h,077h,000h,077h,000h	; c7ae  u.w.w.u9u9w.w.w.
	defb 076h,00ch,027h,0a7h,027h,0a9h,077h,000h,074h,030h,076h,012h,077h,000h,075h,002h	; c7be  v.'.'.w.t0v.w.u.
	defb 075h,003h,076h,012h,075h,02eh,077h,000h,077h,000h,077h,000h,077h,000h,077h,000h	; c7ce  u.v.u.w.w.w.w.w.
	defb 077h,017h,077h,000h,076h,016h,027h,027h,027h,029h,077h,000h,075h,001h,076h,012h	; c7de  w.w.v.''')w.u.v.
	defb 075h,002h,075h,003h,077h,000h,076h,012h,075h,02eh,077h,000h,077h,000h,077h,000h	; c7ee  u.u.w.v.u.w.w.w.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,076h,00ch,077h,000h,077h,000h,077h,000h	; c7fe  w.w.w.w.v.w.w.w.
	defb 075h,001h,076h,012h,077h,000h,077h,000h,077h,000h,076h,012h,076h,011h,076h,011h	; c80e  u.v.w.w.w.v.v.v.
	defb 076h,012h,076h,011h,076h,01fh,076h,000h,076h,01eh,076h,090h,076h,016h,077h,000h	; c81e  v.v.v.v.v.v.v.w.
	defb 077h,000h,077h,000h,075h,001h,076h,012h,076h,01fh,077h,000h,076h,01eh,076h,03bh	; c82e  w.w.u.v.v.w.v.v;
	defb 077h,000h,076h,000h,076h,012h,077h,000h,077h,000h,077h,000h,077h,000h,076h,00dh	; c83e  w.v.v.w.w.w.w.v.
	defb 076h,00ch,077h,000h,077h,000h,077h,000h,075h,001h,076h,012h,075h,030h,077h,000h	; c84e  v.w.w.w.u.v.u0w.
	defb 077h,000h,075h,001h,077h,000h,076h,01ah,076h,012h,077h,000h,077h,000h,075h,005h	; c85e  w.u.w.v.v.w.w.u.
	defb 077h,000h,076h,00dh,076h,016h,077h,000h,074h,02eh,077h,000h,077h,000h,076h,012h	; c86e  w.v.v.w.t.w.w.v.
	defb 077h,000h,077h,000h,077h,000h,075h,001h,077h,000h,077h,000h,076h,012h,077h,000h	; c87e  w.w.w.u.w.w.v.w.
	defb 077h,000h,077h,000h,077h,000h,076h,00dh,076h,00ch,076h,000h,077h,000h,077h,000h	; c88e  w.w.w.v.v.v.w.w.
	defb 077h,000h,076h,03bh,077h,000h,077h,000h,077h,000h,075h,001h,075h,001h,077h,000h	; c89e  w.v;w.w.w.u.u.w.
	defb 076h,03bh,075h,001h,077h,000h,077h,000h,077h,000h,076h,00dh,076h,016h,076h,01ah	; c8ae  v;u.w.w.w.v.v.v.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,077h,000h,075h,005h,077h,000h,077h,000h	; c8be  w.w.w.w.w.u.w.w.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,075h,001h,077h,000h,076h,000h,076h,00dh	; c8ce  w.w.w.w.u.w.v.v.
	defb 076h,00ch,077h,000h,077h,000h,075h,005h,077h,000h,076h,0bbh,077h,000h,077h,000h	; c8de  v.w.w.u.w.v.w.w.
	defb 077h,000h,077h,000h,077h,000h,077h,000h,076h,0bbh,077h,000h,077h,000h,077h,000h	; c8ee  w.w.w.w.v.w.w.w.
	defb 076h,01ah,076h,00dh,076h,00fh,076h,00bh,076h,019h,076h,019h,076h,019h,076h,012h	; c8fe  v.v.v.v.v.v.v.v.
	defb 076h,00bh,076h,00bh,076h,019h,076h,019h,076h,019h,076h,00bh,076h,012h,076h,00bh	; c90e  v.v.v.v.v.v.v.v.
	defb 076h,019h,076h,019h,076h,019h,076h,010h	; c91e  v.v.v.v.

; ----------------------------------------------------------------------
; DATOS plano_de_la_bodega: 36 por 18 losetas
;   0xc926..0xce36  (1296 bytes)
DATA_plano_de_la_bodega:
	defb 032h,08fh,032h,099h,032h,08bh,032h,08bh,032h,099h,032h,08bh,032h,099h,022h,012h	; c926  2.2.2.2.2.2.2.".
	defb 032h,08bh,032h,08bh,032h,00eh,032h,08bh,032h,08bh,032h,00eh,032h,08bh,032h,08bh	; c936  2.2.2.2.2.2.2.2.
	defb 032h,00eh,032h,08bh,032h,08bh,032h,00eh,032h,08bh,032h,08bh,032h,00eh,032h,08bh	; c946  2.2.2.2.2.2.2.2.
	defb 032h,08bh,032h,00eh,032h,08bh,032h,08bh,032h,08bh,032h,08bh,032h,08bh,032h,08bh	; c956  2.2.2.2.2.2.2.2.
	defb 032h,08bh,032h,08bh,032h,08bh,032h,090h,032h,00ch,033h,000h,033h,000h,033h,000h	; c966  2.2.2.2.2.3.3.3.
	defb 036h,005h,033h,000h,033h,000h,022h,012h,033h,000h,033h,000h,033h,00ah,033h,000h	; c976  6.3.3.".3.3.3.3.
	defb 033h,020h,033h,00ah,033h,020h,033h,000h,033h,00ah,033h,000h,033h,000h,033h,00ah	; c986  3 3.3 3.3.3.3.3.
	defb 033h,000h,033h,020h,033h,00ah,033h,000h,033h,000h,033h,00ah,033h,000h,033h,000h	; c996  3.3 3.3.3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,036h,000h,033h,039h,032h,00dh	; c9a6  3.3.3.3.3.6.392.
	defb 032h,016h,033h,000h,022h,004h,033h,000h,033h,000h,033h,000h,033h,000h,022h,012h	; c9b6  2.3.".3.3.3.3.".
	defb 033h,020h,033h,000h,033h,000h,033h,020h,033h,000h,033h,000h,033h,000h,033h,000h	; c9c6  3 3.3.3 3.3.3.3.
	defb 033h,000h,033h,020h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,020h	; c9d6  3.3 3.3.3.3.3.3 
	defb 033h,000h,033h,000h,033h,020h,033h,020h,033h,000h,033h,000h,033h,000h,033h,000h	; c9e6  3.3.3 3 3.3.3.3.
	defb 033h,000h,036h,000h,033h,000h,032h,00dh,032h,00ch,033h,000h,033h,000h,032h,000h	; c9f6  3.6.3.2.2.3.3.2.
	defb 033h,000h,032h,02eh,033h,000h,022h,012h,033h,000h,033h,000h,033h,000h,033h,001h	; ca06  3.2.3.".3.3.3.3.
	defb 033h,001h,033h,000h,033h,001h,033h,000h,033h,000h,033h,020h,033h,000h,033h,000h	; ca16  3.3.3.3.3.3 3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,020h,033h,000h,033h,000h,033h,000h,033h,000h	; ca26  3.3.3.3 3.3.3.3.
	defb 033h,000h,033h,000h,004h,038h,033h,000h,033h,000h,033h,000h,033h,000h,032h,00dh	; ca36  3.3..83.3.3.3.2.
	defb 032h,016h,033h,000h,033h,000h,032h,000h,033h,000h,033h,000h,033h,000h,022h,012h	; ca46  2.3.3.2.3.3.3.".
	defb 033h,000h,033h,000h,033h,000h,033h,001h,036h,000h,033h,000h,033h,001h,033h,000h	; ca56  3.3.3.3.6.3.3.3.
	defb 027h,0a7h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a9h	; ca66  '.'.'.'.'.'.'.'.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,004h,038h,033h,000h,033h,000h	; ca76  3.3.3.3.3..83.3.
	defb 033h,000h,033h,000h,033h,000h,032h,08dh,032h,00ch,032h,02eh,037h,02eh,036h,02eh	; ca86  3.3.3.2.2.2.7.6.
	defb 035h,02eh,033h,000h,033h,000h,022h,012h,033h,000h,033h,000h,033h,000h,033h,001h	; ca96  5.3.3.".3.3.3.3.
	defb 036h,01ah,036h,000h,033h,001h,033h,000h,027h,022h,027h,023h,027h,023h,027h,023h	; caa6  6.6.3.3.'"'#'#'#
	defb 027h,023h,027h,023h,027h,023h,027h,024h,033h,000h,033h,039h,033h,000h,033h,000h	; cab6  '#'#'#'$3.393.3.
	defb 004h,038h,035h,038h,033h,000h,033h,000h,004h,038h,033h,000h,033h,000h,032h,00dh	; cac6  .8583.3..83.3.2.
	defb 032h,00ch,033h,000h,033h,000h,037h,000h,032h,000h,033h,000h,037h,030h,022h,012h	; cad6  2.3.3.7.2.3.70".
	defb 033h,000h,033h,000h,033h,000h,033h,001h,033h,001h,033h,001h,033h,001h,033h,000h	; cae6  3.3.3.3.3.3.3.3.
	defb 027h,022h,027h,023h,027h,023h,027h,023h,027h,023h,027h,023h,027h,023h,027h,024h	; caf6  '"'#'#'#'#'#'#'$
	defb 033h,000h,033h,039h,033h,000h,027h,0a7h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a9h	; cb06  3.393.'.'.'.'.'.
	defb 033h,000h,033h,000h,033h,000h,032h,00dh,032h,03ah,032h,011h,032h,01fh,032h,000h	; cb16  3.3.3.2.2:2.2.2.
	defb 032h,01eh,032h,011h,032h,011h,032h,03bh,033h,000h,033h,000h,033h,000h,033h,000h	; cb26  2.2.2.2;3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,027h,027h,027h,028h,027h,028h,027h,028h	; cb36  3.3.3.3.'''('('(
	defb 027h,028h,027h,028h,027h,028h,027h,029h,033h,000h,033h,000h,033h,000h,027h,022h	; cb46  '('('(')3.3.3.'"
	defb 027h,023h,027h,023h,027h,023h,027h,024h,033h,000h,033h,000h,033h,000h,032h,00dh	; cb56  '#'#'#'$3.3.3.2.
	defb 032h,00ch,032h,000h,032h,000h,033h,000h,032h,000h,033h,000h,033h,000h,033h,000h	; cb66  2.2.2.3.2.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cb76  3.3.3.3.3.3.3.3.
	defb 033h,000h,033h,080h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cb86  3.3.3.3.3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,027h,022h,027h,023h,027h,023h,027h,023h,027h,024h	; cb96  3.3.3.'"'#'#'#'$
	defb 033h,080h,033h,000h,033h,001h,032h,00dh,032h,03ah,032h,01fh,032h,000h,032h,01eh	; cba6  3.3.3.2.2:2.2.2.
	defb 032h,011h,032h,011h,032h,011h,032h,0bbh,033h,000h,033h,000h,033h,000h,033h,000h	; cbb6  2.2.2.2.3.3.3.3.
	defb 033h,000h,035h,008h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cbc6  3.5.3.3.3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,008h,033h,000h,027h,022h	; cbd6  3.3.3.3.3.3.3.'"
	defb 027h,023h,027h,023h,027h,023h,027h,024h,033h,000h,035h,02eh,033h,000h,032h,00dh	; cbe6  '#'#'#'$3.5.3.2.
	defb 032h,00ch,033h,000h,032h,000h,033h,000h,032h,000h,032h,005h,033h,000h,032h,012h	; cbf6  2.3.2.3.2.2.3.2.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cc06  3.3.3.3.3.3.3.3.
	defb 027h,0a7h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a8h,027h,0a9h	; cc16  '.'.'.'.'.'.'.'.
	defb 033h,000h,033h,000h,033h,000h,027h,022h,027h,023h,027h,023h,027h,023h,027h,024h	; cc26  3.3.3.'"'#'#'#'$
	defb 033h,001h,033h,000h,033h,000h,032h,00dh,032h,00ch,037h,000h,032h,000h,033h,000h	; cc36  3.3.3.2.2.7.2.3.
	defb 032h,000h,033h,000h,033h,000h,022h,012h,037h,02eh,037h,02eh,033h,000h,033h,000h	; cc46  2.3.3.".7.7.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,000h,027h,022h,027h,023h,027h,023h,027h,023h	; cc56  3.3.3.3.'"'#'#'#
	defb 027h,023h,027h,023h,027h,023h,027h,024h,033h,000h,033h,000h,033h,000h,027h,027h	; cc66  '#'#'#'$3.3.3.''
	defb 027h,028h,027h,028h,027h,028h,027h,029h,033h,001h,033h,000h,033h,000h,032h,00dh	; cc76  '('('(')3.3.3.2.
	defb 032h,00ch,033h,000h,032h,000h,033h,000h,032h,000h,037h,02eh,037h,02eh,022h,012h	; cc86  2.3.2.3.2.7.7.".
	defb 033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cc96  3.3.3.3.3.3.3.3.
	defb 027h,022h,027h,0a3h,027h,023h,027h,023h,027h,023h,027h,023h,027h,023h,027h,024h	; cca6  '"'.'#'#'#'#'#'$
	defb 033h,000h,033h,039h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,001h	; ccb6  3.393.3.3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,032h,00dh,032h,016h,033h,000h,032h,000h,033h,000h	; ccc6  3.3.3.2.2.3.2.3.
	defb 033h,000h,033h,000h,033h,000h,022h,012h,033h,000h,033h,000h,033h,000h,033h,000h	; ccd6  3.3.3.".3.3.3.3.
	defb 037h,030h,033h,000h,033h,000h,033h,000h,027h,027h,027h,028h,027h,028h,027h,028h	; cce6  703.3.3.'''('('(
	defb 027h,028h,027h,028h,027h,028h,027h,029h,033h,039h,033h,039h,033h,000h,033h,000h	; ccf6  '('('(')39393.3.
	defb 033h,001h,033h,000h,032h,01eh,032h,011h,032h,011h,032h,011h,032h,011h,032h,03ch	; cd06  3.3.2.2.2.2.2.2<
	defb 032h,00ch,032h,000h,032h,001h,033h,000h,032h,000h,032h,000h,037h,02eh,022h,012h	; cd16  2.2.2.3.2.2.7.".
	defb 037h,02eh,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,020h,033h,000h	; cd26  7.3.3.3.3.3.3 3.
	defb 033h,000h,033h,020h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h,033h,000h	; cd36  3.3 3.3.3.3.3.3.
	defb 033h,000h,033h,000h,033h,000h,033h,039h,033h,000h,033h,000h,033h,000h,033h,000h	; cd46  3.3.3.393.3.3.3.
	defb 033h,000h,033h,000h,037h,030h,032h,00dh,032h,016h,036h,000h,032h,001h,033h,000h	; cd56  3.3.702.2.6.2.3.
	defb 032h,001h,032h,000h,033h,000h,022h,012h,033h,020h,033h,000h,033h,000h,033h,000h	; cd66  2.2.3.".3 3.3.3.
	defb 033h,020h,033h,000h,033h,020h,033h,000h,033h,000h,033h,020h,033h,000h,033h,020h	; cd76  3 3.3 3.3.3 3.3 
	defb 033h,000h,033h,020h,033h,000h,033h,000h,033h,020h,033h,000h,033h,000h,033h,039h	; cd86  3.3 3.3.3 3.3.39
	defb 033h,000h,033h,000h,032h,0bbh,036h,000h,033h,000h,033h,000h,033h,000h,032h,00dh	; cd96  3.3.2.6.3.3.3.2.
	defb 032h,00ch,036h,01ah,032h,001h,033h,000h,032h,000h,032h,000h,037h,030h,022h,012h	; cda6  2.6.2.3.2.2.70".
	defb 033h,000h,033h,000h,033h,08ah,033h,000h,033h,000h,033h,08ah,033h,000h,033h,000h	; cdb6  3.3.3.3.3.3.3.3.
	defb 033h,08ah,033h,000h,033h,000h,033h,08ah,033h,000h,033h,000h,033h,08ah,033h,000h	; cdc6  3.3.3.3.3.3.3.3.
	defb 033h,020h,033h,08ah,033h,000h,033h,000h,033h,000h,033h,000h,022h,012h,036h,000h	; cdd6  3 3.3.3.3.3.".6.
	defb 033h,000h,033h,000h,033h,000h,032h,00dh,032h,00fh,032h,00bh,032h,019h,032h,00bh	; cde6  3.3.3.2.2.2.2.2.
	defb 032h,019h,032h,00bh,032h,019h,022h,012h,032h,00bh,032h,00bh,032h,08eh,032h,00bh	; cdf6  2.2.2.".2.2.2.2.
	defb 032h,00bh,032h,08eh,032h,00bh,032h,00bh,032h,08eh,032h,00bh,032h,00bh,032h,08eh	; ce06  2.2.2.2.2.2.2.2.
	defb 032h,00bh,032h,00bh,032h,08eh,032h,00bh,032h,00bh,032h,08eh,032h,00bh,032h,00bh	; ce16  2.2.2.2.2.2.2.2.
	defb 032h,00bh,032h,00bh,022h,012h,032h,00bh,032h,00bh,032h,00bh,032h,00bh,032h,010h	; ce26  2.2.".2.2.2.2.2.

; ----------------------------------------------------------------------
; DATOS plano_de_abajo: 30 por 18 losetas
;   0xce36..0xd26e  (1080 bytes)
DATA_plano_de_abajo:
	defb 022h,08fh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh	; ce36  ".".".".".".".".
	defb 022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh	; ce46  ".".".".".".".".
	defb 022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,012h,022h,08bh,022h,08bh	; ce56  ".".".".".".".".
	defb 022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,08bh,022h,090h,022h,00ch,022h,000h	; ce66  ".".".".".".".".
	defb 022h,000h,022h,001h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; ce76  ".".".".".".".".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; ce86  ".".".".".".".".
	defb 022h,001h,022h,000h,022h,000h,022h,012h,025h,030h,020h,000h,025h,030h,020h,000h	; ce96  ".".".".%0 .%0 .
	defb 025h,030h,020h,000h,025h,030h,022h,00dh,022h,00ch,022h,000h,022h,008h,022h,002h	; cea6  %0 .%0".".".".".
	defb 022h,003h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,023h,02eh	; ceb6  ".".".".".".".#.
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,023h,02eh,022h,000h	; cec6  ".".".".".".#.".
	defb 022h,000h,022h,012h,025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,020h,080h	; ced6  ".".%0 .%0 .%0 .
	defb 025h,030h,022h,00dh,022h,00ch,022h,000h,022h,000h,022h,001h,022h,000h,022h,000h	; cee6  %0".".".".".".".
	defb 022h,000h,022h,039h,022h,000h,025h,02eh,022h,000h,027h,030h,023h,02eh,022h,000h	; cef6  "."9".%.".'0#.".
	defb 022h,000h,022h,000h,022h,000h,026h,000h,022h,02eh,022h,000h,022h,000h,022h,012h	; cf06  ".".".&.".".".".
	defb 025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,022h,00dh	; cf16  %0 .%0 .%0 .%0".
	defb 022h,00ch,022h,000h,022h,000h,023h,02eh,022h,000h,022h,000h,022h,000h,022h,039h	; cf26  ".".".#."."."."9
	defb 022h,039h,022h,000h,022h,000h,023h,02eh,026h,02eh,023h,02eh,023h,02eh,026h,02eh	; cf36  "9".".#.&.#.#.&.
	defb 022h,000h,026h,01ah,022h,02eh,022h,000h,022h,000h,022h,012h,025h,030h,020h,000h	; cf46  ".&.".".".".%0 .
	defb 025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,022h,00dh,022h,00ch,022h,000h	; cf56  %0 .%0 .%0".".".
	defb 022h,000h,022h,001h,022h,000h,022h,000h,022h,000h,022h,000h,022h,039h,022h,000h	; cf66  "."."."."."."9".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,023h,02eh,027h,030h,022h,02eh,023h,02eh	; cf76  ".".".".#.'0".#.
	defb 022h,000h,022h,000h,022h,000h,022h,012h,020h,000h,020h,000h,020h,000h,020h,000h	; cf86  ".".".". . . . .
	defb 020h,000h,020h,000h,020h,000h,022h,00dh,022h,00ch,022h,000h,022h,000h,022h,001h	; cf96   . . .".".".".".
	defb 022h,000h,022h,038h,022h,000h,022h,000h,022h,039h,022h,000h,022h,000h,022h,000h	; cfa6  "."8"."."9".".".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; cfb6  ".".".".".".".".
	defb 022h,000h,022h,012h,025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,020h,000h	; cfc6  ".".%0 .%0 .%0 .
	defb 025h,030h,022h,00dh,022h,00ch,022h,000h,022h,000h,022h,000h,022h,002h,022h,003h	; cfd6  %0".".".".".".".
	defb 022h,000h,022h,000h,022h,039h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; cfe6  "."."9".".".".".
	defb 022h,000h,022h,039h,022h,039h,022h,000h,022h,039h,022h,039h,022h,000h,022h,012h	; cff6  "."9"9"."9"9".".
	defb 025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,020h,080h,025h,030h,022h,00dh	; d006  %0 .%0 .%0 .%0".
	defb 022h,00ch,022h,000h,022h,000h,022h,000h,022h,000h,022h,001h,022h,000h,022h,000h	; d016  ".".".".".".".".
	defb 022h,038h,022h,000h,022h,000h,022h,000h,026h,005h,022h,000h,022h,000h,022h,000h	; d026  "8".".".&.".".".
	defb 022h,039h,022h,000h,022h,039h,022h,039h,022h,000h,022h,012h,025h,030h,020h,000h	; d036  "9"."9"9".".%0 .
	defb 025h,030h,020h,000h,025h,030h,020h,000h,025h,030h,022h,00dh,022h,00ch,022h,000h	; d046  %0 .%0 .%0".".".
	defb 022h,000h,022h,000h,022h,000h,022h,02eh,022h,000h,022h,000h,022h,039h,022h,000h	; d056  "."."."."."."9".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; d066  ".".".".".".".".
	defb 022h,039h,022h,000h,022h,000h,022h,03bh,022h,011h,022h,011h,022h,01fh,020h,000h	; d076  "9".".";".".". .
	defb 022h,01eh,022h,011h,022h,011h,022h,03ch,022h,00ch,022h,000h,022h,000h,022h,000h	; d086  "."."."<".".".".
	defb 022h,000h,022h,001h,022h,000h,022h,000h,022h,000h,022h,039h,022h,000h,022h,000h	; d096  "."."."."."9".".
	defb 022h,000h,022h,000h,022h,000h,026h,038h,022h,000h,022h,000h,022h,000h,022h,000h	; d0a6  ".".".&8".".".".
	defb 022h,000h,022h,000h,020h,000h,020h,080h,020h,000h,022h,000h,022h,000h,020h,000h	; d0b6  ".". . . .".". .
	defb 022h,000h,022h,00dh,022h,03ah,022h,011h,022h,098h,022h,011h,022h,098h,022h,011h	; d0c6  ".".":".".".".".
	defb 022h,01fh,022h,000h,022h,01eh,022h,011h,022h,012h,022h,000h,022h,000h,022h,000h	; d0d6  ".".".".".".".".
	defb 023h,02eh,026h,038h,022h,000h,023h,02eh,022h,000h,022h,000h,022h,000h,044h,038h	; d0e6  #.&8".#.".".".D8
	defb 044h,038h,004h,038h,044h,038h,022h,000h,022h,000h,022h,000h,022h,000h,022h,00dh	; d0f6  D8.8D8".".".".".
	defb 022h,00ch,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; d106  ".".".".".".".".
	defb 022h,000h,022h,000h,022h,012h,022h,000h,022h,000h,007h,038h,022h,000h,022h,001h	; d116  "."."."."..8".".
	defb 022h,000h,026h,038h,022h,001h,022h,001h,022h,001h,044h,038h,022h,000h,025h,000h	; d126  ".&8".".".D8".%.
	defb 044h,038h,022h,000h,022h,000h,022h,000h,022h,000h,022h,00dh,022h,00ch,022h,036h	; d136  D8"."."."."."."6
	defb 022h,000h,022h,036h,022h,000h,022h,036h,022h,000h,022h,036h,022h,000h,022h,020h	; d146  "."6"."6"."6"." 
	defb 022h,012h,022h,000h,022h,000h,022h,000h,022h,000h,026h,038h,022h,000h,022h,000h	; d156  ".".".".".&8".".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,025h,01ah,044h,038h,022h,000h	; d166  ".".".".".%.D8".
	defb 022h,000h,022h,000h,022h,000h,022h,00dh,022h,00ch,022h,037h,022h,000h,022h,037h	; d176  "."."."."."7"."7
	defb 022h,000h,022h,037h,022h,000h,022h,037h,022h,000h,022h,020h,022h,012h,022h,039h	; d186  "."7"."7"." "."9
	defb 022h,000h,022h,000h,022h,000h,023h,02eh,026h,038h,023h,02eh,022h,001h,022h,038h	; d196  ".".".#.&8#."."8
	defb 022h,0b8h,022h,000h,022h,000h,022h,000h,044h,038h,022h,000h,022h,001h,022h,001h	; d1a6  ".".".".D8".".".
	defb 022h,001h,022h,00dh,022h,00ch,022h,00ah,022h,000h,022h,00ah,022h,000h,022h,00ah	; d1b6  ".".".".".".".".
	defb 022h,000h,022h,00ah,022h,000h,022h,000h,022h,092h,022h,039h,022h,000h,022h,000h	; d1c6  "."."."."."9".".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h	; d1d6  ".".".".".".".".
	defb 020h,000h,022h,000h,044h,038h,022h,001h,022h,001h,022h,000h,022h,000h,022h,00dh	; d1e6   .".D8".".".".".
	defb 022h,00ch,022h,000h,022h,020h,022h,000h,022h,020h,022h,000h,022h,020h,022h,000h	; d1f6  "."." "." "." ".
	defb 022h,020h,025h,02eh,022h,012h,022h,000h,022h,000h,004h,038h,004h,038h,022h,000h	; d206  " %."."."..8.8".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,020h,000h,022h,000h	; d216  ".".".".".". .".
	defb 022h,000h,022h,000h,022h,000h,022h,000h,022h,000h,022h,00dh,022h,00fh,022h,00bh	; d226  ".".".".".".".".
	defb 022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh	; d236  ".".".".".".".".
	defb 022h,012h,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh	; d246  ".".".".".".".".
	defb 022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh,022h,00bh	; d256  ".".".".".".".".
	defb 022h,00bh,022h,00bh,022h,00bh,022h,010h	; d266  ".".".".

; ----------------------------------------------------------------------
; DATOS colores_del_marcador_y_dibujos: Los del marcador, y dos figuras mas
;   0xd26e..0xd3ff  (401 bytes)
DATA_colores_del_marcador_y_dibujos:
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; d26e  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01eh,01eh,017h,01fh,01fh,07fh,01ah	; d27e  ................
	defb 01ah,01ah,01ah,01ah,01ah,0f1h,0e1h,0d1h,091h,01ah,0f1h,0f1h,0e1h,0f1h,0f1h,01bh	; d28e  ................
	defb 01bh,0e7h,017h,01fh,01fh,01fh,07fh,01ah,019h,019h,019h,019h,01ah,0f1h,0e1h,0d1h	; d29e  ................
	defb 091h,01ah,0f1h,0f1h,0f1h,0f1h,0f1h,01bh,01bh,0f7h,017h,01fh,01fh,01fh,07fh,01ah	; d2ae  ................
	defb 019h,019h,019h,019h,01ah,0f1h,0e1h,0d1h,091h,01ah,0e1h,0e1h,0e1h,0e1h,0e1h,01bh	; d2be  ................
	defb 01bh,0f7h,017h,01fh,01fh,01eh,07fh,01ah,019h,019h,019h,019h,01ah,0f1h,0e1h,0d1h	; d2ce  ................
	defb 091h,01ah,0e1h,0e1h,0e1h,0e1h,0e1h,01bh,01bh,0f7h,017h,01fh,01fh,017h,07eh,01ah	; d2de  ..............~.
	defb 019h,019h,019h,019h,01ah,0f1h,0e1h,0d1h,091h,01ah,0e1h,0e1h,0e1h,0e1h,0e1h,01bh	; d2ee  ................
	defb 01bh,017h,01eh,01eh,01eh,01eh,01eh,01ah,01ah,01ah,01ah,01ah,01ah,0f1h,0e1h,0d1h	; d2fe  ................
	defb 091h,01ah,0f1h,0e1h,0e1h,0e1h,0e1h,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; d30e  ................
	defb 01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; d31e  ................
	defb 0ffh,0ffh,000h,000h,0fch,03fh,000h,000h,0fbh,0dfh,003h,0c0h,0f4h,02fh,004h,020h	; d32e  .....?......./. 
	defb 0fbh,0dfh,003h,0c0h,0fbh,05fh,003h,040h,0fah,05fh,002h,040h,0fbh,05fh,003h,040h	; d33e  ....._.@._.@._.@
	defb 0f6h,02fh,006h,020h,0ech,0d7h,00ch,0d0h,0eeh,057h,00eh,050h,0ech,017h,00ch,010h	; d34e  ./. .....W.P....
	defb 0eeh,017h,00eh,010h,0f7h,0afh,007h,0a0h,0fbh,0dfh,003h,0c0h,0fch,03fh,000h,000h	; d35e  .............?..
	defb 0ffh,0ffh,0ffh,000h,000h,000h,0ffh,0feh,003h,000h,000h,000h,0f8h,079h,0fdh,000h	; d36e  .............y..
	defb 001h,0fch,0f7h,086h,005h,007h,086h,004h,0eah,0fah,04dh,00ah,0fah,04ch,0ech,000h	; d37e  ..........M..L..
	defb 00bh,00ch,000h,008h,0d8h,006h,017h,018h,006h,010h,0d4h,0f0h,08bh,014h,0f0h,088h	; d38e  ................
	defb 0d9h,09eh,04bh,019h,09eh,048h,0d1h,003h,05bh,011h,003h,058h,0d9h,015h,017h,019h	; d39e  ..K..H..[..X....
	defb 015h,010h,0d0h,089h,097h,010h,089h,090h,0ech,094h,097h,00ch,094h,090h,0e8h,0c1h	; d3ae  ................
	defb 0afh,008h,0c1h,0a0h,0ech,061h,097h,00ch,061h,090h,0e8h,03ch,0d3h,008h,03ch,0d0h	; d3be  .....a..a..<..<.
	defb 0ech,007h,05dh,00ch,007h,05ch,0e9h,081h,08ah,009h,081h,08ah,0d4h,010h,01ah,014h	; d3ce  ..]..\..........
	defb 010h,01ah,0d9h,024h,00eh,019h,024h,00eh,0d0h,061h,016h,010h,061h,016h,0dbh,0deh	; d3de  ...$..$..a..a...
	defb 0edh,01bh,0deh,0ech,0eeh,021h,01bh,00eh,000h,018h,0f1h,0ffh,0e7h,000h,000h,000h	; d3ee  .....!..........
	defb 000h	; d3fe
