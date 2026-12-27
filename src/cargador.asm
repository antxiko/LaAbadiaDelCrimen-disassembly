; ==========================================================================
; LA ABADIA DEL CRIMEN - MSX (Opera Soft) - el cargador
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa079  (121 bytes)
; ======================================================================


arranca:		; Lo que ejecuta BLOAD: pone el interprete en su sitio y salta
	ld a,002h		;a000   ; SCREEN 2
	call 0005fh		;a002   ; BIOS CHGMOD - Switches to given screen mode | cambia de pantalla
	ld a,08bh		;a005   ; la ranura 3-2, por si no se busca
	ld (0f37fh),a		;a007   ; el interprete, dentro de este mismo BIN
	di			;a00a   ; sin interrupciones mientras: el interprete, que se copia
	ld hl,0a088h		;a00b   ; el interprete, que se copia a 0xF180
	ld de,0f180h		;a00e   ; a la zona alta
	ld bc,001feh		;a011   ; 510 bytes
	ldir		;a014   ; copia el interprete, que se copia en: a la zona alta
	ld a,0c9h		;a016   ; un ret
	ld (0fd9fh),a		;a018   ; el gancho de la interrupcion, apagado
	call prepara_ranuras		;a01b   ; busca RAM para las paginas 1 y 0
	ld sp,0f17eh		;a01e   ; la pila debajo del interprete
	ld hl,00000h		;a021   ; si algo vuelve, reinicia el ordenador
	push hl			;a024   ; guarda HL: se saca mas adelante, en otra parte
	ld hl,0f1a3h		;a025   ; la lista de la carga
	ld (0f1e1h),hl		;a028   ; por donde empieza
	jp 0f180h		;a02b   ; y al interprete
prepara_ranuras:		; Busca RAM para las paginas 1 y 0
	ld h,040h		;a02e   ; la pagina 1
	call busca_ram		;a030   ; busca una ranura con RAM en la pagina de H
	jp c,00000h		;a033   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | no hay: reinicia el ordenador
	ld h,040h		;a036   ; la pagina 1
	call 0f301h		;a038   ; la pone, con la rutina del interprete
	ld h,000h		;a03b   ; la pagina 0
	call busca_ram		;a03d   ; busca una ranura con RAM en la pagina de H
	jp c,00000h		;a040   ; BIOS CHKRAM - Tests RAM and sets RAM slot for the system  [alias: STARTUP, RESET, BOOT] | no hay: reinicia el ordenador
	ld (0f37fh),a		;a043   ; lo apunta
	call 0f2f0h		;a046   ; la pone
	ld a,0c3h		;a049   ; la instruccion jp
	ld hl,0a07ah		;a04b   ; resto
	ld (0001ch),a		;a04e   ; en 0x001C
	ld (0001dh),hl		;a051   ; con su direccion
	ret			;a054   ; fin de prepara_ranuras
busca_ram:		; Busca una ranura con RAM en la pagina de H; acarreo si no hay
	ld b,010h		;a055   ; 16 vueltas
prueba_ranura:		; Prueba una ranura, de la ultima a la primera
	push bc			;a057   ; guarda BC mientras llama a la BIOS
	ld a,b			;a058   ; la ranura
	dec a			;a059   ; desde cero
	cp 004h		;a05a   ; las cuatro primeras son sin ampliar
	jr c,escribe_y_lee		;a05c   ; si: escribe 0xAA y mira si se queda
	set 7,a		;a05e   ; el bit 7: ampliada
escribe_y_lee:		; Escribe 0xAA y mira si se queda
	ld (0a079h),a		;a060   ; la ranura que se prueba
	ld e,0aah		;a063   ; lo que escribe
	call 00014h		;a065   ; BIOS WRSLT - Writes a value to an address in another slot | escribe un byte en otra ranura
	ld a,(0a079h)		;a068   ; la ranura que se prueba
	call 0000ch		;a06b   ; BIOS RDSLT - Reads the value of an address in another slot | lee un byte de otra ranura
	cp 0aah		;a06e   ; se ha quedado?
	pop bc			;a070   ; BC otra vez: la ranura que se prueba
	ld a,(0a079h)		;a071   ; la ranura que se prueba
	ret z			;a074   ; se ha quedado escrito: ahi hay RAM
	djnz prueba_ranura		;a075   ; repite desde 0xA057, 16 vueltas: la ranura
	scf			;a077   ; acarreo: escribe_y_lee dice que no
	ret			;a078   ; sale con acarreo de escribe_y_lee

; ----------------------------------------------------------------------
; DATOS ranura_probada: La ranura que se prueba
;   0xa079..0xa07a  (1 bytes)
DATA_ranura_probada:
	defb 000h	; a079

; ----------------------------------------------------------------------
; DATOS salto_a_ranura: Resto: el salto que se deja en 0x001C
;   0xa07a..0xa088  (14 bytes)
DATA_salto_a_ranura:
	defb 0cdh,002h,000h,0cdh,085h,0a0h,0cdh,001h,000h,0fbh,0c9h,0ddh,0e9h,000h	; a07a  ..............
