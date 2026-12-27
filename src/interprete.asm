; ==========================================================================
; LA ABADIA DEL CRIMEN - MSX (Opera Soft) - el interprete de la carga
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0f180


; ======================================================================
; CODIGO 0xf180..0xf1a3  (35 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; =====  El interprete de la carga. Los nombres screen, subrut, ldiram, ldivr, cicatr, nobr, ayde, tabsal, keix y nobrit son los del fuente original  =====
; ----------------------------------------------------------------------
orden:		; Lee la orden que toca de la lista y salta a su rutina
	di			;f180   ; sin interrupciones
	ld a,0c9h		;f181   ; un ret
	ld (0fd9fh),a		;f183   ; el gancho de la interrupcion, apagado
	ld de,(0f1e1h)		;f186   ; por donde va la lista, y dos bytes
	ld a,(de)			;f18a   ; lo lee de DE
	inc de			;f18b   ; avanza el destino
	ld (0f1e1h),de		;f18c   ; por donde va la lista, y dos bytes
	ld hl,orden		;f190   ; la rutina: lee la orden que toca de la lista y salta a su rutina
	push hl			;f193   ; lo aparta
	ld hl,0f1d1h		;f194   ; las ocho rutinas
	add a,a			;f197   ; x 2
	add a,l			;f198   ; HL + A
	ld l,a			;f199   ; HL + A
	adc a,h			;f19a   ; HL + A
	sub l			;f19b   ; HL + A
	ld h,a			;f19c   ; HL + A
	ld c,(hl)			;f19d   ; de la tabla, byte bajo
	inc hl			;f19e   ; avanza en la tabla
	ld b,(hl)			;f19f   ; de la tabla, byte alto
	ex de,hl			;f1a0   ; cambia DE por HL
	push bc			;f1a1   ; lo aparta
	ret			;f1a2   ; vuelve

; ----------------------------------------------------------------------
; DATOS lista_de_la_carga: La lista de ordenes de la carga
;   0xf1a3..0xf1d1  (46 bytes)
DATA_lista_de_la_carga:
	defb 002h,003h,000h,080h,000h,020h,000h,005h,000h,080h,002h,003h,000h,080h,000h,040h	; f1a3  ..... .........@
	defb 001h,006h,000h,0a2h,002h,003h,000h,040h,000h,080h,002h,001h,004h,000h,041h,000h	; f1b3  .......@......A.
	defb 001h,000h,07fh,002h,003h,000h,080h,000h,071h,003h,001h,006h,000h,001h	; f1c3  ........q.....

; ----------------------------------------------------------------------
; DATOS tabsal: Las ocho rutinas
;   0xf1d1..0xf1e1  (16 bytes)
DATA_tabsal:
	defb 02eh,0a0h,0f0h,0f2h,0fah,0f2h,094h,0f2h,0f6h,0f1h,01ah,0f2h,0edh,0f1h,0e5h,0f1h	; f1d1  ................

; ----------------------------------------------------------------------
; DATOS keix: Por donde va la lista, y dos bytes
;   0xf1e1..0xf1e5  (4 bytes)
DATA_keix:
	defb 000h,000h,000h,000h	; f1e1

; ======================================================================
; CODIGO 0xf1e5..0xf20a  (37 bytes)
; ======================================================================


screen:		; Orden 7: cambia de pantalla
	ld a,(hl)			;f1e5   ; lo lee de HL
	inc hl			;f1e6   ; avanza en la tabla
	ld (0f1e1h),hl		;f1e7   ; por donde va la lista, y dos bytes
	jp 0005fh		;f1ea   ; BIOS CHGMOD - Switches to given screen mode | cambia de pantalla
subrut:		; Orden 6: salta a lo que se ha cargado
	ld e,(hl)			;f1ed   ; de la tabla, byte bajo
	inc hl			;f1ee   ; avanza en la tabla
	ld d,(hl)			;f1ef   ; de la tabla, byte alto
	inc hl			;f1f0   ; avanza en la tabla
	ld (0f1e1h),hl		;f1f1   ; por donde va la lista, y dos bytes
	ex de,hl			;f1f4   ; cambia DE por HL
	jp (hl)			;f1f5   ; salta a lo cargado
ldiram:		; Orden 4: copia un trozo de memoria
	ld e,(hl)			;f1f6   ; de la tabla, byte bajo
	inc hl			;f1f7   ; avanza en la tabla
	ld d,(hl)			;f1f8   ; de la tabla, byte alto
	inc hl			;f1f9   ; avanza en la tabla
	push de			;f1fa   ; lo aparta
	ld e,(hl)			;f1fb   ; de la tabla, byte bajo
	inc hl			;f1fc   ; avanza en la tabla
	ld d,(hl)			;f1fd   ; de la tabla, byte alto
	inc hl			;f1fe   ; avanza en la tabla
	ld c,(hl)			;f1ff   ; de la tabla, byte bajo
	inc hl			;f200   ; avanza en la tabla
	ld b,(hl)			;f201   ; de la tabla, byte alto
	inc hl			;f202   ; avanza en la tabla
	ld (0f1e1h),hl		;f203   ; por donde va la lista, y dos bytes
	pop hl			;f206   ; lo recupera
	ldir		;f207   ; lo copia
	ret			;f209   ; vuelve

; ----------------------------------------------------------------------
; DATOS nobrit: Los ocho colores del Spectrum en el MSX, normales y brillantes
;   0xf20a..0xf21a  (16 bytes)
DATA_nobrit:
	defb 001h,004h,006h,00dh,00ch,007h,00bh,00eh,001h,004h,009h,008h,002h,005h,00ah,00fh	; f20a  ................

; ======================================================================
; CODIGO 0xf21a..0xf37a  (352 bytes)
; ======================================================================


ldivr:		; Orden 5: pinta la pantalla de carga
	ld e,(hl)			;f21a   ; de la tabla, byte bajo
	inc hl			;f21b   ; avanza en la tabla
	ld d,(hl)			;f21c   ; de la tabla, byte alto
	inc hl			;f21d   ; avanza en la tabla
	ld (0f1e1h),hl		;f21e   ; por donde va la lista, y dos bytes
	ex de,hl			;f221   ; cambia DE por HL
	push hl			;f222   ; lo aparta
	ld de,01800h		;f223   ; 6144 bytes: detras van los colores
	add hl,de			;f226   ; estan ahi
	xor a			;f227   ; cero
	out (099h),a		;f228   ; al VDP
	ld a,060h		;f22a   ; 0x2000, para escribir
	out (099h),a		;f22c   ; al VDP
	ld de,00300h		;f22e   ; 768 letras
cicatr:		; El color de una letra
	ld a,(hl)			;f231   ; lo lee de HL
	push de			;f232   ; lo aparta
	ld de,0f20ah		;f233   ; los ocho colores del Spectrum en el MSX, normales y brillantes
	bit 7,a		;f236   ; el bit 7: brillante?
	jr z,nobr		;f238   ; si: pasa los colores del Spectrum a los del MSX
	ld de,0f212h		;f23a   ; los brillantes
nobr:		; Pasa los colores del Spectrum a los del MSX
	ld c,a			;f23d   ; en C
	and 007h		;f23e   ; la tinta
	push de			;f240   ; lo aparta
	call ayde		;f241   ; DE + A
	ld a,(de)			;f244   ; lo lee de DE
	add a,a			;f245   ; x 16
	add a,a			;f246   ; x 16
	add a,a			;f247   ; x 16
	add a,a			;f248   ; x 16
	ld b,a			;f249   ; en B
	pop de			;f24a   ; lo recupera
	ld a,c			;f24b   ; otra vez
	rrca			;f24c   ; entre 8
	rrca			;f24d   ; entre 8
	rrca			;f24e   ; entre 8
	and 007h		;f24f   ; el papel
	call ayde		;f251   ; DE + A
	ld a,(de)			;f254   ; lo lee de DE
	or b			;f255   ; los dos juntos
	ld b,008h		;f256   ; 8 vueltas
ocho_lineas:		; El mismo color en las ocho lineas
	out (098h),a		;f258   ; a la VRAM
	djnz ocho_lineas		;f25a   ; y asi hasta acabar
	inc hl			;f25c   ; avanza en la tabla
	pop de			;f25d   ; lo recupera
	dec de			;f25e   ; uno menos
	ld a,d			;f25f   ; a cero?
	or e			;f260   ; a cero?
	jr nz,cicatr		;f261   ; no: el color de una letra
	pop hl			;f263   ; lo recupera
	ld a,000h		;f264   ; 0x0000, para escribir
	out (099h),a		;f266   ; al VDP
	ld a,040h		;f268   ; la parte alta
	out (099h),a		;f26a   ; al VDP
	ld c,003h		;f26c   ; tres tercios
un_tercio:		; Un tercio de la pantalla
	ld b,008h		;f26e   ; 8 vueltas
	push hl			;f270   ; lo aparta
una_fila:		; Una fila de letras
	push bc			;f271   ; lo aparta
	ld c,020h		;f272   ; 32 letras
una_letra:		; Una letra: ocho lineas, de 256 en 256 bytes
	ld b,008h		;f274   ; 8 vueltas
	push hl			;f276   ; lo aparta
una_linea:		; Una linea de la letra
	ld a,(hl)			;f277   ; lo lee de HL
	out (098h),a		;f278   ; a la VRAM
	inc h			;f27a   ; la linea siguiente, como en el Spectrum
	djnz una_linea		;f27b   ; y asi hasta acabar
	pop hl			;f27d   ; lo recupera
	inc hl			;f27e   ; avanza en la tabla
	dec c			;f27f   ; una letra menos
	jr nz,una_letra		;f280   ; no: una letra
	pop bc			;f282   ; lo recupera
	djnz una_fila		;f283   ; y asi hasta acabar
	pop hl			;f285   ; lo recupera
	ld de,00800h		;f286   ; 2048 bytes mas
	add hl,de			;f289   ; el tercio siguiente
	dec c			;f28a   ; uno menos
	jr nz,un_tercio		;f28b   ; no: un tercio de la pantalla
	ret			;f28d   ; vuelve
ayde:		; DE + A
	add a,e			;f28e   ; DE + A
	ld e,a			;f28f   ; DE + A
	adc a,d			;f290   ; DE + A
	sub e			;f291   ; DE + A
	ld d,a			;f292   ; DE + A
	ret			;f293   ; vuelve
cargar:		; Orden 3: lee de la cinta un bloque: direccion, largo y numero
	ld a,001h		;f294   ; motor en marcha
	call 000f3h		;f296   ; BIOS STMOTR - Sets the cassette motor action | enciende o apaga el motor de la cinta
	ld hl,(0f1e1h)		;f299   ; por donde va la lista, y dos bytes
	ld e,(hl)			;f29c   ; de la tabla, byte bajo
	inc hl			;f29d   ; avanza en la tabla
	ld d,(hl)			;f29e   ; de la tabla, byte alto
	inc hl			;f29f   ; avanza en la tabla
	ld c,(hl)			;f2a0   ; de la tabla, byte bajo
	inc hl			;f2a1   ; avanza en la tabla
	ld b,(hl)			;f2a2   ; de la tabla, byte alto
	inc hl			;f2a3   ; avanza en la tabla
	ld a,(hl)			;f2a4   ; lo lee de HL
	inc hl			;f2a5   ; avanza en la tabla
	ld (0f1e1h),hl		;f2a6   ; por donde va la lista, y dos bytes
	ex de,hl			;f2a9   ; cambia DE por HL
	call lee_bloque		;f2aa   ; busca el bloque con ese numero y lo lee
	xor a			;f2ad   ; cero
	jp 000f3h		;f2ae   ; BIOS STMOTR - Sets the cassette motor action | enciende o apaga el motor de la cinta
lee_bloque:		; Busca el bloque con ese numero y lo lee
	push hl			;f2b1   ; lo aparta
	push bc			;f2b2   ; lo aparta
borde_del_numero:		; El borde, del color del numero que se busca
	push af			;f2b3   ; lo aparta
	and 007h		;f2b4   ; siete colores
	call color_borde		;f2b6   ; el color del borde
	call ponrom		;f2b9   ; orden 2
busca_cabecera:		; Espera a la cabecera y mira el numero
	call 000e1h		;f2bc   ; BIOS TAPION - Reads the header block after turning the cassette motor on | arranca la cinta y busca la cabecera
	jr c,busca_cabecera		;f2bf   ; si: espera a la cabecera y mira el numero
	call 000e4h		;f2c1   ; BIOS TAPIN - Reads data from the tape | lee un byte de la cinta
	pop bc			;f2c4   ; lo recupera
	cp b			;f2c5   ; es el que se busca?
	ld a,b			;f2c6   ; el que se busca
	jr nz,borde_del_numero		;f2c7   ; no: el borde, del color del numero que se busca
	ld a,00fh		;f2c9   ; borde blanco
	call color_borde		;f2cb   ; el color del borde
	call ponrom		;f2ce   ; orden 2
	call 000e1h		;f2d1   ; BIOS TAPION - Reads the header block after turning the cassette motor on | arranca la cinta y busca la cabecera
	pop bc			;f2d4   ; lo recupera
	pop hl			;f2d5   ; lo recupera
	ret c			;f2d6   ; si no llega, vuelve
lee_bytes:		; Lee los bytes del bloque
	push bc			;f2d7   ; lo aparta
	push hl			;f2d8   ; lo aparta
	call 000e4h		;f2d9   ; BIOS TAPIN - Reads data from the tape | lee un byte de la cinta
	pop hl			;f2dc   ; lo recupera
	ld (hl),a			;f2dd   ; lo escribe en HL
	inc hl			;f2de   ; avanza en la tabla
	pop bc			;f2df   ; lo recupera
	dec bc			;f2e0   ; uno menos
	ld a,b			;f2e1   ; a cero?
	or c			;f2e2   ; a cero?
	jr nz,lee_bytes		;f2e3   ; no: lee los bytes del bloque
	call 000e7h		;f2e5   ; BIOS TAPIOF - Stops reading from the tape | para la cinta
	ld a,001h		;f2e8   ; borde negro
color_borde:		; El color del borde
	ld (0f3ebh),a		;f2ea   ; BIOS: el color del borde
	jp 00062h		;f2ed   ; BIOS CHGCLR - Changes the screen colors | cambia los colores
ponram:		; Orden 1: la RAM en la pagina 0
	di			;f2f0   ; sin interrupciones
	ld hl,00000h		;f2f1   ; la pagina 0
	ld a,(0f37fh)		;f2f4   ; la ranura de la RAM
	jp pon_ranura		;f2f7   ; pone la ranura A en la pagina de H
ponrom:		; Orden 2: la BIOS en la pagina 0
	di			;f2fa   ; sin interrupciones
	ld hl,00000h		;f2fb   ; la pagina 0
	ld a,(0fcc1h)		;f2fe   ; BIOS: la ranura de la ROM
pon_ranura:		; Pone la ranura A en la pagina de H
	call mascaras_de_ranura		;f301   ; prepara las mascaras de la ranura
	jp m,con_subranura		;f304   ; salta: la ranura es ampliada
	in a,(0a8h)		;f307   ; las ranuras de las cuatro paginas
	and c			;f309   ; quita la que habia
	or b			;f30a   ; y pone esta
	out (0a8h),a		;f30b   ; las ranuras de las cuatro paginas
	ret			;f30d   ; vuelve
con_subranura:		; La ranura es ampliada
	push hl			;f30e   ; lo aparta
	call pon_subranura		;f30f   ; pone la subranura
	ld c,a			;f312   ; la ranura
	ld b,000h		;f313   ; 0 vueltas
	ld a,l			;f315   ; lo que habia
	and h			;f316   ; sin esta pagina
	or d			;f317   ; con la nueva
	ld hl,0fcc5h		;f318   ; BIOS: lo que hay en cada subranura
	add hl,bc			;f31b   ; la de esta
	ld (hl),a			;f31c   ; lo escribe en HL
	pop hl			;f31d   ; lo recupera
	ld a,c			;f31e   ; la ranura
	jr pon_ranura		;f31f   ; pone la ranura A en la pagina de H
mascaras_de_ranura:		; Prepara las mascaras de la ranura
	di			;f321   ; sin interrupciones
	push af			;f322   ; lo aparta
	ld a,h			;f323   ; la direccion
	rlca			;f324   ; los bits altos, abajo
	rlca			;f325   ; los bits altos, abajo
	and 003h		;f326   ; la pagina
	ld e,a			;f328   ; en E
	ld a,0c0h		;f329   ; la mascara de la pagina
mascaras_de_ranura_1:
	rlca			;f32b   ; los bits altos, abajo
	rlca			;f32c   ; los bits altos, abajo
	dec e			;f32d   ; una pagina menos
	jp p,mascaras_de_ranura_1		;f32e   ; salta: sigue en mascaras_de_ranura
	ld e,a			;f331   ; la mascara
	cpl			;f332   ; lo contrario
	ld c,a			;f333   ; en C
	pop af			;f334   ; lo recupera
	push af			;f335   ; lo aparta
	and 003h		;f336   ; la ranura
	inc a			;f338   ; una mas
	ld b,a			;f339   ; en B
	ld a,0abh		;f33a   ; para sumar de 0x55 en 0x55
mascaras_de_ranura_2:
	add a,055h		;f33c   ; la ranura, repetida en las cuatro paginas
	djnz mascaras_de_ranura_2		;f33e   ; y asi hasta acabar
	ld d,a			;f340   ; se guarda
	and e			;f341   ; solo en la suya
	ld b,a			;f342   ; en B
	pop af			;f343   ; lo recupera
	and a			;f344   ; es cero?
	ret			;f345   ; vuelve
pon_subranura:		; Pone la subranura
	push af			;f346   ; lo aparta
	ld a,d			;f347   ; la ranura
	and 0c0h		;f348   ; solo la de la pagina 3
	ld c,a			;f34a   ; en C
	pop af			;f34b   ; lo recupera
	push af			;f34c   ; lo aparta
	ld d,a			;f34d   ; la ranura entera
	in a,(0a8h)		;f34e   ; las ranuras de las cuatro paginas
	ld b,a			;f350   ; en B
	and 03fh		;f351   ; sin la pagina 3
	or c			;f353   ; con esta
	out (0a8h),a		;f354   ; las ranuras de las cuatro paginas
	ld a,d			;f356   ; la ranura entera
	rrca			;f357   ; los bits bajos, arriba
	rrca			;f358   ; los bits bajos, arriba
	and 003h		;f359   ; la subranura
	ld d,a			;f35b   ; en D
	ld a,0abh		;f35c   ; para sumar de 0x55 en 0x55
pon_subranura_1:
	add a,055h		;f35e   ; repetida en las cuatro paginas
	dec d			;f360   ; una menos
	jp p,pon_subranura_1		;f361   ; salta: sigue en pon_subranura
	and e			;f364   ; solo en la suya
	ld d,a			;f365   ; en D
	ld a,e			;f366   ; la mascara
	cpl			;f367   ; al reves
	ld h,a			;f368   ; en H
	ld a,(0ffffh)		;f369   ; las subranuras que hay
	cpl			;f36c   ; se leen del reves
	ld l,a			;f36d   ; en L
	and h			;f36e   ; sin esta pagina
	or d			;f36f   ; con la nueva
	ld (0ffffh),a		;f370   ; puesta
	ld a,b			;f373   ; las ranuras de antes
	out (0a8h),a		;f374   ; las ranuras de las cuatro paginas
	pop af			;f376   ; lo recupera
	and 003h		;f377   ; la ranura
	ret			;f379   ; vuelve

; ----------------------------------------------------------------------
; DATOS relleno: Restos
;   0xf37a..0xf37e  (4 bytes)
DATA_relleno:
	defb 000h,021h,000h,000h	; f37a
