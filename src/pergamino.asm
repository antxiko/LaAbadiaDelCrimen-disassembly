; ==========================================================================
; LA ABADIA DEL CRIMEN - MSX (Opera Soft) - el pergamino del principio
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS musica_1: La musica: es la que suena; en el final se le pone encima la
;   otra
;   0x8000..0x8320  (800 bytes)
DATA_musica_1:
	defb 0f9h,046h,080h,001h,001h,004h,002h,0ffh,004h,001h,001h,004h,080h,001h,000h,001h	; 8000  .F..............
	defb 07fh,001h,00fh,001h,001h,000h,028h,00ah,0ffh,014h,07fh,001h,00fh,001h,002h,000h	; 8010  ......(.........
	defb 028h,00ah,0ffh,01eh,07fh,001h,00fh,001h,001h,000h,01eh,00ah,0ffh,00fh,07fh,005h	; 8020  (...............
	defb 001h,002h,005h,002h,001h,005h,0ffh,00fh,001h,000h,03ch,00ah,0ffh,014h,07fh,001h	; 8030  ..........<.....
	defb 00ch,014h,002h,0ffh,014h,07fh,0fah,011h,080h,0fbh,00dh,080h,0feh,0d8h,081h,05ah	; 8040  ...............Z
	defb 010h,059h,010h,057h,010h,059h,010h,052h,010h,052h,010h,057h,010h,0fah,025h,080h	; 8050  .Y.W.Y.R.R.W..%.
	defb 047h,008h,049h,008h,04ah,008h,050h,008h,0fah,01bh,080h,052h,030h,0fah,011h,080h	; 8060  G.I.J.P....R0...
	defb 053h,010h,0fah,025h,080h,055h,008h,053h,008h,052h,008h,050h,008h,0fah,011h,080h	; 8070  S..%.U.S.R.P....
	defb 052h,010h,0fah,025h,080h,053h,008h,052h,008h,050h,008h,04bh,008h,0fah,011h,080h	; 8080  R..%.S.R.P.K....
	defb 050h,010h,0fah,025h,080h,052h,008h,050h,008h,04ah,008h,050h,008h,049h,008h,04ah	; 8090  P..%.R.P.J.P.I.J
	defb 008h,0fah,01bh,080h,049h,020h,0fah,011h,080h,05ah,010h,0fah,025h,080h,059h,004h	; 80a0  ....I ...Z..%.Y.
	defb 05ah,004h,059h,008h,0fah,011h,080h,057h,010h,059h,010h,052h,010h,052h,010h,057h	; 80b0  Z.Y....W.Y.R.R.W
	defb 010h,0fah,025h,080h,047h,008h,049h,008h,04ah,008h,050h,008h,0fah,01bh,080h,052h	; 80c0  ..%.G.I.J.P....R
	defb 030h,0fah,025h,080h,055h,004h,053h,004h,055h,008h,057h,008h,055h,008h,053h,008h	; 80d0  0.%.U.S.U.W.U.S.
	defb 052h,008h,0fah,011h,080h,053h,010h,0fah,025h,080h,055h,008h,053h,008h,052h,008h	; 80e0  R....S..%.U.S.R.
	defb 050h,008h,0fah,011h,080h,052h,010h,057h,010h,0fah,025h,080h,050h,004h,052h,004h	; 80f0  P....R.W..%.P.R.
	defb 050h,008h,0fah,01bh,080h,0fdh,0f4h,082h,042h,030h,0fah,011h,080h,052h,010h,0fah	; 8100  P.......B0...R..
	defb 025h,080h,04ah,008h,050h,008h,052h,008h,054h,008h,0fah,011h,080h,055h,010h,057h	; 8110  %.J.P.R.T....U.W
	defb 010h,059h,010h,05ah,010h,0fah,025h,080h,057h,008h,059h,008h,05ah,008h,057h,008h	; 8120  .Y.Z..%.W.Y.Z.W.
	defb 0fah,011h,080h,059h,010h,0fah,025h,080h,057h,008h,059h,008h,0fah,011h,080h,055h	; 8130  ...Y..%.W.Y....U
	defb 010h,0fah,025h,080h,045h,008h,047h,008h,049h,008h,04ah,008h,050h,008h,052h,008h	; 8140  ..%.E.G.I.J.P.R.
	defb 0fah,011h,080h,053h,010h,0fah,025h,080h,052h,004h,053h,004h,052h,008h,0fah,011h	; 8150  ...S..%.R.S.R...
	defb 080h,050h,010h,055h,010h,04ah,010h,049h,010h,0fah,01bh,080h,04ah,030h,0fah,011h	; 8160  .P.U.J.I....J0..
	defb 080h,047h,010h,0fah,025h,080h,052h,008h,050h,008h,0fah,011h,080h,052h,010h,047h	; 8170  .G..%.R.P....R.G
	defb 010h,0fah,025h,080h,053h,008h,052h,008h,0fah,011h,080h,053h,010h,0fah,025h,080h	; 8180  ..%.S.R....S..%.
	defb 047h,008h,052h,008h,046h,008h,050h,008h,047h,008h,04ah,008h,0fah,01bh,080h,049h	; 8190  G.R.F.P.G.J....I
	defb 030h,0fah,025h,080h,042h,008h,044h,008h,046h,008h,047h,008h,049h,008h,04ah,008h	; 81a0  0.%.B.D.F.G.I.J.
	defb 0fah,011h,080h,050h,010h,04ah,010h,049h,010h,0fah,025h,080h,04ah,002h,049h,002h	; 81b0  ...P.J.I..%.J.I.
	defb 04ah,004h,050h,004h,052h,004h,0fah,011h,080h,047h,010h,046h,010h,0fah,01bh,080h	; 81c0  J.P.R....G.F....
	defb 0fdh,0ebh,082h,04ah,030h,0f9h,046h,080h,0fah,01bh,080h,0fbh,00dh,080h,037h,030h	; 81d0  ...J0.F.......70
	defb 035h,030h,036h,030h,0fah,011h,080h,032h,010h,0fah,025h,080h,042h,008h,040h,008h	; 81e0  5060...2..%.B.@.
	defb 03ah,008h,039h,008h,0fah,01bh,080h,0fdh,0d9h,082h,037h,020h,039h,010h,03ah,020h	; 81f0  :.9.......7 9.: 
	defb 0fah,011h,080h,037h,010h,039h,010h,036h,010h,037h,010h,032h,010h,0fah,025h,080h	; 8200  ...7.9.6.7.2..%.
	defb 042h,008h,040h,008h,03ah,008h,039h,008h,0fah,01bh,080h,037h,030h,035h,030h,033h	; 8210  B.@.:.9....70503
	defb 030h,0fah,011h,080h,032h,010h,0fah,025h,080h,042h,008h,040h,008h,03bh,008h,039h	; 8220  0...2..%.B.@.;.9
	defb 008h,0fah,01bh,080h,0feh,0d0h,082h,03bh,020h,0fah,011h,080h,037h,010h,040h,010h	; 8230  .......; ...7.@.
	defb 039h,010h,035h,010h,03ah,010h,034h,010h,0feh,0e2h,082h,035h,010h,03ah,010h,0fah	; 8240  9.5.:.4....5.:..
	defb 01bh,080h,02ah,020h,04ah,030h,0fah,011h,080h,049h,010h,047h,010h,045h,010h,047h	; 8250  ..* J0...I.G.E.G
	defb 010h,044h,010h,040h,010h,0fah,01bh,080h,045h,030h,0fah,011h,080h,049h,010h,047h	; 8260  .D.@....E0...I.G
	defb 010h,045h,010h,0fah,01bh,080h,047h,020h,0fah,011h,080h,045h,010h,043h,010h,042h	; 8270  .E....G ...E.C.B
	defb 010h,043h,010h,045h,010h,03ah,010h,042h,010h,040h,010h,0fdh,0c7h,082h,0fah,01bh	; 8280  .C.E.:.B.@......
	defb 080h,03bh,030h,040h,030h,0fah,011h,080h,03ah,010h,039h,010h,037h,010h,042h,010h	; 8290  .;0@0...:.9.7.B.
	defb 0fah,025h,080h,039h,008h,037h,008h,036h,008h,034h,008h,0fah,01bh,080h,032h,030h	; 82a0  .%.9.7.6.4....20
	defb 0fah,011h,080h,033h,010h,032h,010h,030h,010h,02ah,010h,030h,010h,032h,010h,037h	; 82b0  ...3.2.0.*.0.2.7
	defb 010h,0fah,01bh,080h,027h,020h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,032h,030h,0ffh	; 82c0  ....' .......20.
	defb 0fah,01bh,080h,0fbh,00dh,080h,042h,020h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,03ah	; 82d0  ......B .......:
	defb 020h,0ffh,0fah,011h,080h,0fbh,00dh,080h,039h,010h,0ffh,0fah,01bh,080h,0fbh,00dh	; 82e0   .......9.......
	defb 080h,047h,030h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,04ah,030h,0ffh,000h,000h,000h	; 82f0  .G0.......J0....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8300  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8310  ................

; ----------------------------------------------------------------------
; DATOS resto_partitura_1: Resto: el final de una partitura escrita en texto:
;   tono puro, octava 4, la^ 48, fin
;   0x8320..0x8400  (224 bytes)
DATA_resto_partitura_1:
	defb 01ah,020h,020h,020h,020h,074h,06fh,06eh,06fh,020h,070h,075h,072h,06fh,00dh,020h	; 8320  .    tono puro. 
	defb 020h,020h,020h,020h,020h,020h,020h,06fh,063h,074h,061h,076h,061h,020h,034h,00dh	; 8330         octava 4.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,06ch,061h,05eh,020h,034h,038h,00dh,020h	; 8340          la^ 48. 
	defb 020h,020h,020h,020h,020h,020h,020h,066h,069h,06eh,00dh,00dh,01ah,000h,000h,000h	; 8350         fin......
	defb 000h,000h,000h,000h,000h,000h,01ah,066h,069h,06eh,00dh,01ah,01ah,01ah,01ah,01ah	; 8360  .......fin......
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,053h,049h,032h,041h,049h	; 8370  ...........SI2AI
	defb 0c3h,015h,000h,07ah,0e6h,038h,00fh,00fh,00fh,0c9h,0cdh,003h,003h,087h,04fh,021h	; 8380  ...z.8........O!
	defb 042h,006h,009h,04eh,0cdh,015h,000h,023h,04eh,0cdh,015h,000h,00eh,020h,0cdh,015h	; 8390  B..N...#N.... ..
	defb 000h,0c3h,015h,000h,0cdh,003h,003h,0e6h,006h,0feh,006h,0c2h,0beh,002h,00eh,053h	; 83a0  ...............S
	defb 0cdh,015h,000h,00eh,050h,0c3h,015h,000h,0cdh,02eh,000h,02ah,00ch,000h,07ch,0cdh	; 83b0  ....P......*..|.
	defb 0d5h,002h,07dh,0cdh,0d5h,002h,00eh,020h,0cdh,015h,000h,0cdh,015h,000h,0c9h,021h	; 83c0  ..}.... .......!
	defb 000h,000h,039h,022h,013h,000h,03ah,010h,000h,0b7h,0cah,071h,003h,021h,0ffh,0ffh	; 83d0  ..9"..:....q.!..
	defb 022h,00eh,000h,03ch,0c2h,071h,003h,03ch,032h,010h,000h,02ah,00ch,000h,0c3h,097h	; 83e0  "..<.q.<2..*....
	defb 003h,0cdh,09eh,006h,0c2h,040h,005h,021h,010h,000h,07eh,0b7h,0cah,083h,003h,035h	; 83f0  .....@.!..~....5

; ----------------------------------------------------------------------
; DATOS musica_2: La musica del final
;   0x8400..0x8720  (800 bytes)
DATA_musica_2:
	defb 0f9h,046h,080h,001h,001h,004h,002h,0ffh,004h,001h,001h,004h,080h,001h,000h,001h	; 8400  .F..............
	defb 07fh,001h,00fh,001h,001h,000h,028h,00ah,0ffh,014h,07fh,001h,00fh,001h,002h,000h	; 8410  ......(.........
	defb 028h,00ah,0ffh,01eh,07fh,001h,00fh,001h,001h,000h,01eh,00ah,0ffh,00fh,07fh,005h	; 8420  (...............
	defb 001h,002h,005h,002h,001h,005h,0ffh,00fh,001h,000h,03ch,00ah,0ffh,014h,07fh,001h	; 8430  ..........<.....
	defb 00ch,014h,002h,0ffh,014h,07fh,0fah,011h,080h,0fbh,00dh,080h,0feh,0d8h,081h,05ah	; 8440  ...............Z
	defb 010h,059h,010h,057h,010h,059h,010h,052h,010h,052h,010h,057h,010h,0fah,025h,080h	; 8450  .Y.W.Y.R.R.W..%.
	defb 047h,008h,049h,008h,04ah,008h,050h,008h,0fah,01bh,080h,052h,030h,0fah,011h,080h	; 8460  G.I.J.P....R0...
	defb 053h,010h,0fah,025h,080h,055h,008h,053h,008h,052h,008h,050h,008h,0fah,011h,080h	; 8470  S..%.U.S.R.P....
	defb 052h,010h,0fah,025h,080h,053h,008h,052h,008h,050h,008h,04bh,008h,0fah,011h,080h	; 8480  R..%.S.R.P.K....
	defb 050h,010h,0fah,025h,080h,052h,008h,050h,008h,04ah,008h,050h,008h,049h,008h,04ah	; 8490  P..%.R.P.J.P.I.J
	defb 008h,0fah,01bh,080h,049h,020h,0fah,011h,080h,05ah,010h,0fah,025h,080h,059h,004h	; 84a0  ....I ...Z..%.Y.
	defb 05ah,004h,059h,008h,0fah,011h,080h,057h,010h,059h,010h,052h,010h,052h,010h,057h	; 84b0  Z.Y....W.Y.R.R.W
	defb 010h,0fah,025h,080h,047h,008h,049h,008h,04ah,008h,050h,008h,0fah,01bh,080h,052h	; 84c0  ..%.G.I.J.P....R
	defb 030h,0fah,025h,080h,055h,004h,053h,004h,055h,008h,057h,008h,055h,008h,053h,008h	; 84d0  0.%.U.S.U.W.U.S.
	defb 052h,008h,0fah,011h,080h,053h,010h,0fah,025h,080h,055h,008h,053h,008h,052h,008h	; 84e0  R....S..%.U.S.R.
	defb 050h,008h,0fah,011h,080h,052h,010h,057h,010h,0fah,025h,080h,050h,004h,052h,004h	; 84f0  P....R.W..%.P.R.
	defb 050h,008h,0fah,01bh,080h,0fdh,0f4h,082h,042h,030h,0fah,011h,080h,052h,010h,0fah	; 8500  P.......B0...R..
	defb 025h,080h,04ah,008h,050h,008h,052h,008h,054h,008h,0fah,011h,080h,055h,010h,057h	; 8510  %.J.P.R.T....U.W
	defb 010h,059h,010h,05ah,010h,0fah,025h,080h,057h,008h,059h,008h,05ah,008h,057h,008h	; 8520  .Y.Z..%.W.Y.Z.W.
	defb 0fah,011h,080h,059h,010h,0fah,025h,080h,057h,008h,059h,008h,0fah,011h,080h,055h	; 8530  ...Y..%.W.Y....U
	defb 010h,0fah,025h,080h,045h,008h,047h,008h,049h,008h,04ah,008h,050h,008h,052h,008h	; 8540  ..%.E.G.I.J.P.R.
	defb 0fah,011h,080h,053h,010h,0fah,025h,080h,052h,004h,053h,004h,052h,008h,0fah,011h	; 8550  ...S..%.R.S.R...
	defb 080h,050h,010h,055h,010h,04ah,010h,049h,010h,0fah,01bh,080h,04ah,030h,0fah,011h	; 8560  .P.U.J.I....J0..
	defb 080h,047h,010h,0fah,025h,080h,052h,008h,050h,008h,0fah,011h,080h,052h,010h,047h	; 8570  .G..%.R.P....R.G
	defb 010h,0fah,025h,080h,053h,008h,052h,008h,0fah,011h,080h,053h,010h,0fah,025h,080h	; 8580  ..%.S.R....S..%.
	defb 047h,008h,052h,008h,046h,008h,050h,008h,047h,008h,04ah,008h,0fah,01bh,080h,049h	; 8590  G.R.F.P.G.J....I
	defb 030h,0fah,025h,080h,042h,008h,044h,008h,046h,008h,047h,008h,049h,008h,04ah,008h	; 85a0  0.%.B.D.F.G.I.J.
	defb 0fah,011h,080h,050h,010h,04ah,010h,049h,010h,0fah,025h,080h,04ah,002h,049h,002h	; 85b0  ...P.J.I..%.J.I.
	defb 04ah,004h,050h,004h,052h,004h,0fah,011h,080h,047h,010h,046h,010h,0fah,01bh,080h	; 85c0  J.P.R....G.F....
	defb 0fdh,0ebh,082h,04ah,030h,0f9h,046h,080h,0fah,01bh,080h,0fbh,00dh,080h,037h,030h	; 85d0  ...J0.F.......70
	defb 035h,030h,036h,030h,0fah,011h,080h,032h,010h,0fah,025h,080h,042h,008h,040h,008h	; 85e0  5060...2..%.B.@.
	defb 03ah,008h,039h,008h,0fah,01bh,080h,0fdh,0d9h,082h,037h,020h,039h,010h,03ah,020h	; 85f0  :.9.......7 9.: 
	defb 0fah,011h,080h,037h,010h,039h,010h,036h,010h,037h,010h,032h,010h,0fah,025h,080h	; 8600  ...7.9.6.7.2..%.
	defb 042h,008h,040h,008h,03ah,008h,039h,008h,0fah,01bh,080h,037h,030h,035h,030h,033h	; 8610  B.@.:.9....70503
	defb 030h,0fah,011h,080h,032h,010h,0fah,025h,080h,042h,008h,040h,008h,03bh,008h,039h	; 8620  0...2..%.B.@.;.9
	defb 008h,0fah,01bh,080h,0feh,0d0h,082h,03bh,020h,0fah,011h,080h,037h,010h,040h,010h	; 8630  .......; ...7.@.
	defb 039h,010h,035h,010h,03ah,010h,034h,010h,0feh,0e2h,082h,035h,010h,03ah,010h,0fah	; 8640  9.5.:.4....5.:..
	defb 01bh,080h,02ah,020h,04ah,030h,0fah,011h,080h,049h,010h,047h,010h,045h,010h,047h	; 8650  ..* J0...I.G.E.G
	defb 010h,044h,010h,040h,010h,0fah,01bh,080h,045h,030h,0fah,011h,080h,049h,010h,047h	; 8660  .D.@....E0...I.G
	defb 010h,045h,010h,0fah,01bh,080h,047h,020h,0fah,011h,080h,045h,010h,043h,010h,042h	; 8670  .E....G ...E.C.B
	defb 010h,043h,010h,045h,010h,03ah,010h,042h,010h,040h,010h,0fdh,0c7h,082h,0fah,01bh	; 8680  .C.E.:.B.@......
	defb 080h,03bh,030h,040h,030h,0fah,011h,080h,03ah,010h,039h,010h,037h,010h,042h,010h	; 8690  .;0@0...:.9.7.B.
	defb 0fah,025h,080h,039h,008h,037h,008h,036h,008h,034h,008h,0fah,01bh,080h,032h,030h	; 86a0  .%.9.7.6.4....20
	defb 0fah,011h,080h,033h,010h,032h,010h,030h,010h,02ah,010h,030h,010h,032h,010h,037h	; 86b0  ...3.2.0.*.0.2.7
	defb 010h,0fah,01bh,080h,027h,020h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,032h,030h,0ffh	; 86c0  ....' .......20.
	defb 0fah,01bh,080h,0fbh,00dh,080h,042h,020h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,03ah	; 86d0  ......B .......:
	defb 020h,0ffh,0fah,011h,080h,0fbh,00dh,080h,039h,010h,0ffh,0fah,01bh,080h,0fbh,00dh	; 86e0   .......9.......
	defb 080h,047h,030h,0ffh,0fah,01bh,080h,0fbh,00dh,080h,04ah,030h,0ffh,000h,000h,000h	; 86f0  .G0.......J0....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8700  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8710  ................

; ----------------------------------------------------------------------
; DATOS resto_partitura_2: Resto: lo mismo otra vez
;   0x8720..0x8800  (224 bytes)
DATA_resto_partitura_2:
	defb 01ah,020h,020h,020h,020h,074h,06fh,06eh,06fh,020h,070h,075h,072h,06fh,00dh,020h	; 8720  .    tono puro. 
	defb 020h,020h,020h,020h,020h,020h,020h,06fh,063h,074h,061h,076h,061h,020h,034h,00dh	; 8730         octava 4.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,06ch,061h,05eh,020h,034h,038h,00dh,020h	; 8740          la^ 48. 
	defb 020h,020h,020h,020h,020h,020h,020h,066h,069h,06eh,00dh,00dh,01ah,000h,000h,000h	; 8750         fin......
	defb 000h,000h,000h,000h,000h,000h,01ah,066h,069h,06eh,00dh,01ah,01ah,01ah,01ah,01ah	; 8760  .......fin......
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,053h,049h,032h,041h,049h	; 8770  ...........SI2AI
	defb 0c3h,015h,000h,07ah,0e6h,038h,00fh,00fh,00fh,0c9h,0cdh,003h,003h,087h,04fh,021h	; 8780  ...z.8........O!
	defb 042h,006h,009h,04eh,0cdh,015h,000h,023h,04eh,0cdh,015h,000h,00eh,020h,0cdh,015h	; 8790  B..N...#N.... ..
	defb 000h,0c3h,015h,000h,0cdh,003h,003h,0e6h,006h,0feh,006h,0c2h,0beh,002h,00eh,053h	; 87a0  ...............S
	defb 0cdh,015h,000h,00eh,050h,0c3h,015h,000h,0cdh,02eh,000h,02ah,00ch,000h,07ch,0cdh	; 87b0  ....P......*..|.
	defb 0d5h,002h,07dh,0cdh,0d5h,002h,00eh,020h,0cdh,015h,000h,0cdh,015h,000h,0c9h,021h	; 87c0  ..}.... .......!
	defb 000h,000h,039h,022h,013h,000h,03ah,010h,000h,0b7h,0cah,071h,003h,021h,0ffh,0ffh	; 87d0  ..9"..:....q.!..
	defb 022h,00eh,000h,03ch,0c2h,071h,003h,03ch,032h,010h,000h,02ah,00ch,000h,0c3h,097h	; 87e0  "..<.q.<2..*....
	defb 003h,0cdh,09eh,006h,0c2h,040h,005h,021h,010h,000h,07eh,0b7h,0cah,083h,003h,035h	; 87f0  .....@.!..~....5

; ----------------------------------------------------------------------
; DATOS texto_1: El texto: 0x0D, linea; 0x1A, fin. La W es la enie
;   0x8800..0x9000  (2048 bytes)
DATA_texto_1:
	defb 020h,059h,061h,020h,061h,06ch,020h,066h,069h,06eh,061h,06ch,020h,064h,065h,020h	; 8800   Ya al final de 
	defb 06dh,069h,00dh,076h,069h,064h,061h,020h,064h,065h,020h,070h,065h,063h,061h,064h	; 8810  mi.vida de pecad
	defb 06fh,072h,02ch,020h,06dh,069h,065h,06eh,02dh,00dh,074h,072h,061h,073h,020h,065h	; 8820  or, mien-.tras e
	defb 073h,070h,065h,072h,06fh,020h,065h,06ch,020h,06dh,06fh,02dh,00dh,06dh,065h,06eh	; 8830  spero el mo-.men
	defb 074h,06fh,020h,064h,065h,020h,070h,065h,072h,064h,065h,072h,06dh,065h,020h,065h	; 8840  to de perderme e
	defb 06eh,00dh,065h,06ch,020h,061h,062h,069h,073h,06dh,06fh,020h,073h,069h,06eh,020h	; 8850  n.el abismo sin 
	defb 066h,06fh,06eh,064h,06fh,020h,064h,065h,00dh,06ch,061h,020h,064h,069h,076h,069h	; 8860  fondo de.la divi
	defb 06eh,069h,064h,061h,064h,020h,064h,065h,073h,069h,065h,072h,074h,061h,020h,079h	; 8870  nidad desierta y
	defb 00dh,073h,069h,06ch,065h,06eh,063h,069h,06fh,073h,061h,03bh,020h,065h,06eh,020h	; 8880  .silenciosa; en 
	defb 065h,073h,074h,061h,00dh,063h,065h,06ch,064h,061h,020h,064h,065h,020h,06dh,069h	; 8890  esta.celda de mi
	defb 020h,071h,075h,065h,072h,069h,064h,06fh,00dh,06dh,06fh,06eh,061h,073h,074h,065h	; 88a0   querido.monaste
	defb 072h,069h,06fh,020h,064h,065h,020h,04dh,065h,06ch,06bh,02ch,00dh,064h,06fh,06eh	; 88b0  rio de Melk,.don
	defb 064h,065h,020h,061h,075h,06eh,020h,06dh,065h,020h,072h,065h,074h,069h,065h,06eh	; 88c0  de aun me retien
	defb 065h,00dh,06dh,069h,020h,063h,075h,065h,072h,070h,06fh,020h,070h,065h,073h,061h	; 88d0  e.mi cuerpo pesa
	defb 064h,06fh,020h,079h,00dh,065h,06eh,066h,065h,072h,06dh,06fh,02ch,020h,06dh,065h	; 88e0  do y.enfermo, me
	defb 020h,064h,069h,073h,070h,06fh,06eh,067h,06fh,00dh,061h,020h,064h,065h,06ah,061h	; 88f0   dispongo.a deja
	defb 072h,020h,063h,06fh,06eh,073h,074h,061h,06eh,063h,069h,061h,020h,065h,06eh,00dh	; 8900  r constancia en.
	defb 065h,073h,074h,065h,020h,070h,065h,072h,067h,061h,06dh,069h,06eh,06fh,020h,064h	; 8910  este pergamino d
	defb 065h,020h,06ch,06fh,073h,00dh,068h,065h,063h,068h,06fh,073h,020h,061h,073h,06fh	; 8920  e los.hechos aso
	defb 06dh,062h,072h,06fh,073h,06fh,073h,020h,079h,00dh,074h,065h,072h,072h,069h,062h	; 8930  mbrosos y.terrib
	defb 06ch,065h,073h,020h,071h,075h,065h,020h,06dh,065h,020h,066h,075h,065h,00dh,064h	; 8940  les que me fue.d
	defb 061h,064h,06fh,020h,070h,072h,065h,073h,065h,06eh,063h,069h,061h,072h,020h,065h	; 8950  ado presenciar e
	defb 06eh,020h,06dh,069h,00dh,06ah,075h,076h,065h,06eh,074h,075h,064h,02eh,00dh,00dh	; 8960  n mi.juventud...
	defb 020h,045h,06ch,020h,053h,065h,077h,06fh,072h,020h,06dh,065h,020h,063h,06fh,06eh	; 8970   El Sewor me con
	defb 063h,065h,02dh,00dh,064h,065h,020h,06ch,061h,020h,067h,072h,061h,063h,069h,061h	; 8980  ce-.de la gracia
	defb 020h,064h,065h,020h,064h,061h,072h,00dh,066h,069h,065h,06ch,020h,074h,065h,073h	; 8990   de dar.fiel tes
	defb 074h,069h,06dh,06fh,06eh,069h,06fh,020h,064h,065h,020h,06ch,06fh,073h,00dh,061h	; 89a0  timonio de los.a
	defb 063h,06fh,06eh,074h,065h,063h,069h,06dh,069h,065h,06eh,074h,06fh,073h,020h,071h	; 89b0  contecimientos q
	defb 075h,065h,020h,073h,065h,00dh,070h,072h,06fh,064h,075h,06ah,065h,072h,06fh,06eh	; 89c0  ue se.produjeron
	defb 020h,065h,06eh,020h,06ch,061h,020h,061h,062h,061h,02dh,00dh,064h,069h,061h,020h	; 89d0   en la aba-.dia 
	defb 063h,075h,079h,06fh,020h,06eh,06fh,06dh,062h,072h,065h,020h,069h,06eh,02dh,00dh	; 89e0  cuyo nombre in-.
	defb 063h,06ch,075h,073h,06fh,020h,063h,06fh,06eh,076h,069h,065h,06eh,065h,020h,061h	; 89f0  cluso conviene a
	defb 068h,06fh,072h,061h,00dh,063h,075h,062h,072h,069h,072h,020h,063h,06fh,06eh,020h	; 8a00  hora.cubrir con 
	defb 075h,06eh,020h,070h,069h,061h,064h,06fh,073h,06fh,00dh,06dh,061h,06eh,074h,06fh	; 8a10  un piadoso.manto
	defb 020h,064h,065h,020h,073h,069h,06ch,065h,06eh,063h,069h,06fh,03bh,020h,068h,061h	; 8a20   de silencio; ha
	defb 02dh,00dh,063h,069h,061h,020h,066h,069h,06eh,061h,06ch,065h,073h,020h,064h,065h	; 8a30  -.cia finales de
	defb 020h,031h,033h,032h,037h,02ch,00dh,063h,075h,061h,06eh,064h,06fh,020h,06dh,069h	; 8a40   1327,.cuando mi
	defb 020h,070h,061h,064h,072h,065h,020h,064h,065h,063h,069h,02dh,00dh,064h,069h,06fh	; 8a50   padre deci-.dio
	defb 020h,071h,075h,065h,020h,061h,063h,06fh,06dh,070h,061h,077h,061h,072h,061h,020h	; 8a60   que acompawara 
	defb 061h,00dh,066h,072h,061h,079h,020h,047h,075h,069h,06ch,06ch,065h,072h,06dh,06fh	; 8a70  a.fray Guillermo
	defb 020h,064h,065h,020h,00dh,04fh,063h,063h,061h,06dh,02ch,020h,073h,061h,062h,069h	; 8a80   de .Occam, sabi
	defb 06fh,020h,066h,072h,061h,06eh,063h,069h,073h,02dh,00dh,063h,061h,06eh,06fh,020h	; 8a90  o francis-.cano 
	defb 071h,075h,065h,020h,065h,073h,074h,061h,062h,061h,020h,061h,00dh,070h,075h,06eh	; 8aa0  que estaba a.pun
	defb 074h,06fh,020h,064h,065h,020h,069h,06eh,069h,063h,069h,061h,072h,020h,075h,06eh	; 8ab0  to de iniciar un
	defb 061h,00dh,06dh,069h,073h,069h,06fh,06eh,020h,065h,06eh,020h,065h,06ch,020h,064h	; 8ac0  a.mision en el d
	defb 065h,073h,065h,06dh,02dh,00dh,070h,065h,077h,06fh,020h,064h,065h,020h,06ch,061h	; 8ad0  esem-.pewo de la
	defb 020h,063h,075h,061h,06ch,020h,074h,06fh,02dh,00dh,063h,061h,072h,069h,061h,020h	; 8ae0   cual to-.caria 
	defb 06dh,075h,063h,068h,061h,073h,020h,063h,069h,075h,064h,061h,02dh,00dh,064h,065h	; 8af0  muchas ciuda-.de
	defb 073h,020h,066h,061h,06dh,06fh,073h,061h,073h,020h,079h,020h,061h,062h,061h,02dh	; 8b00  s famosas y aba-
	defb 00dh,064h,069h,061h,073h,020h,061h,06eh,074h,069h,071h,075h,069h,073h,069h,06dh	; 8b10  .dias antiquisim
	defb 061h,073h,02eh,020h,041h,073h,069h,00dh,066h,075h,065h,020h,063h,06fh,06dh,06fh	; 8b20  as. Asi.fue como
	defb 020h,06dh,065h,020h,063h,06fh,06eh,076h,065h,072h,02dh,00dh,074h,069h,020h,061h	; 8b30   me conver-.ti a
	defb 06ch,020h,06dh,069h,073h,06dh,06fh,020h,074h,069h,065h,06dh,070h,06fh,020h,065h	; 8b40  l mismo tiempo e
	defb 06eh,00dh,073h,075h,020h,061h,06dh,061h,06eh,075h,065h,06eh,073h,065h,020h,079h	; 8b50  n.su amanuense y
	defb 020h,064h,069h,073h,02dh,00dh,063h,069h,070h,075h,06ch,06fh,03bh,020h,079h,020h	; 8b60   dis-.cipulo; y 
	defb 06eh,06fh,020h,074h,075h,076h,065h,020h,071h,075h,065h,00dh,061h,072h,072h,065h	; 8b70  no tuve que.arre
	defb 070h,065h,06eh,074h,069h,072h,06dh,065h,02ch,020h,070h,06fh,072h,071h,075h,065h	; 8b80  pentirme, porque
	defb 00dh,063h,06fh,06eh,020h,065h,06ch,020h,066h,075h,069h,020h,074h,065h,073h,074h	; 8b90  .con el fui test
	defb 069h,067h,06fh,020h,064h,065h,00dh,061h,063h,06fh,06eh,074h,065h,063h,069h,06dh	; 8ba0  igo de.acontecim
	defb 069h,065h,06eh,074h,06fh,073h,020h,064h,069h,067h,06eh,06fh,073h,00dh,064h,065h	; 8bb0  ientos dignos.de
	defb 020h,073h,065h,072h,020h,072h,065h,067h,069h,073h,074h,072h,061h,064h,06fh,073h	; 8bc0   ser registrados
	defb 02ch,00dh,070h,061h,072h,061h,020h,06dh,065h,06dh,06fh,072h,069h,061h,020h,064h	; 8bd0  ,.para memoria d
	defb 065h,020h,06ch,06fh,073h,00dh,071h,075h,065h,020h,076h,065h,06eh,067h,061h,06eh	; 8be0  e los.que vengan
	defb 020h,064h,065h,073h,070h,075h,065h,073h,02eh,00dh,00dh,020h,041h,073h,069h,02ch	; 8bf0   despues... Asi,
	defb 020h,06dh,069h,065h,06eh,074h,072h,061h,073h,020h,063h,06fh,06eh,00dh,06ch,06fh	; 8c00   mientras con.lo
	defb 073h,020h,064h,069h,061h,073h,020h,069h,062h,061h,020h,063h,06fh,06eh,06fh,063h	; 8c10  s dias iba conoc
	defb 069h,065h,06eh,02dh,00dh,064h,06fh,020h,06dh,065h,06ah,06fh,072h,020h,061h,020h	; 8c20  ien-.do mejor a 
	defb 06dh,069h,020h,06dh,061h,065h,073h,02dh,00dh,074h,072h,06fh,02ch,020h,06ch,06ch	; 8c30  mi maes-.tro, ll
	defb 065h,067h,061h,06dh,06fh,073h,020h,061h,020h,06ch,061h,073h,00dh,066h,061h,06ch	; 8c40  egamos a las.fal
	defb 064h,061h,073h,020h,064h,065h,06ch,020h,06dh,06fh,06eh,074h,065h,020h,064h,06fh	; 8c50  das del monte do
	defb 06eh,02dh,00dh,064h,065h,020h,073h,065h,020h,06ch,065h,076h,061h,06eh,074h,061h	; 8c60  n-.de se levanta
	defb 062h,061h,020h,06ch,061h,00dh,061h,062h,061h,064h,069h,061h,02eh,020h,059h,020h	; 8c70  ba la.abadia. Y 
	defb 079h,061h,020h,065h,073h,020h,068h,06fh,072h,061h,00dh,064h,065h,020h,071h,075h	; 8c80  ya es hora.de qu
	defb 065h,02ch,020h,063h,06fh,06dh,06fh,020h,06eh,06fh,073h,06fh,074h,072h,06fh,073h	; 8c90  e, como nosotros
	defb 00dh,065h,06eh,074h,06fh,06eh,063h,065h,073h,02ch,020h,061h,020h,065h,06ch,06ch	; 8ca0  .entonces, a ell
	defb 061h,020h,073h,065h,00dh,061h,063h,065h,072h,071h,075h,065h,020h,06dh,069h,020h	; 8cb0  a se.acerque mi 
	defb 072h,065h,06ch,061h,074h,06fh,02ch,020h,079h,00dh,06fh,06ah,061h,06ch,061h,020h	; 8cc0  relato, y.ojala 
	defb 06dh,069h,020h,06dh,061h,06eh,06fh,020h,06eh,06fh,00dh,074h,069h,065h,06dh,062h	; 8cd0  mi mano no.tiemb
	defb 06ch,065h,020h,063h,075h,061h,06eh,064h,06fh,020h,06dh,065h,00dh,064h,069h,073h	; 8ce0  le cuando me.dis
	defb 070h,06fh,06eh,067h,06fh,020h,061h,020h,06eh,061h,072h,072h,061h,072h,020h,06ch	; 8cf0  pongo a narrar l
	defb 06fh,00dh,071h,075h,065h,020h,073h,075h,063h,065h,064h,069h,06fh,020h,064h,065h	; 8d00  o.que sucedio de
	defb 073h,070h,075h,065h,073h,02eh,02eh,02eh,00dh,00dh,00dh,00dh,00dh,00dh,061h,075h	; 8d10  spues.........au
	defb 074h,06fh,072h,03ah,020h,00dh,020h,020h,020h,020h,050h,061h,063h,06fh,020h,04dh	; 8d20  tor: .    Paco M
	defb 065h,06eh,065h,06eh,064h,065h,07ah,00dh,00dh,067h,072h,061h,066h,069h,063h,06fh	; 8d30  enendez..grafico
	defb 073h,020h,079h,020h,063h,061h,072h,061h,074h,075h,06ch,061h,03ah,020h,00dh,020h	; 8d40  s y caratula: . 
	defb 020h,020h,020h,04ah,075h,061h,06eh,020h,044h,065h,06ch,063h,061h,06eh,00dh,00dh	; 8d50     Juan Delcan..
	defb 063h,06fh,070h,079h,072h,069h,067h,068h,074h,03ah,00dh,020h,020h,020h,020h,04fh	; 8d60  copyright:.    O
	defb 070h,065h,072h,061h,020h,053h,06fh,066h,074h,00dh,01ah,000h,000h,01ah,01ah,01ah	; 8d70  pera Soft.......
	defb 01ah,01ah,01ah,000h,01ah,054h,04fh,031h,020h,020h,024h,024h,024h,0ffh,000h,0ffh	; 8d80  .....TO1  $$$...
	defb 020h,020h,04ah,075h,061h,06eh,020h,044h,065h,06ch,063h,061h,06eh,00dh,00dh,063h	; 8d90    Juan Delcan..c
	defb 06fh,070h,079h,072h,069h,067h,068h,074h,03ah,00dh,020h,020h,020h,020h,04fh,070h	; 8da0  opyright:.    Op
	defb 065h,072h,061h,020h,053h,06fh,066h,074h,00dh,01ah,000h,000h,000h,000h,000h,000h	; 8db0  era Soft........
	defb 000h,000h,000h,01ah,020h,06ch,06fh,00dh,071h,075h,065h,020h,073h,075h,063h,065h	; 8dc0  .... lo.que suce
	defb 064h,069h,06fh,020h,064h,065h,073h,070h,075h,065h,073h,02eh,02eh,02eh,00dh,01ah	; 8dd0  dio despues.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,000h,000h,000h,000h,000h,000h	; 8de0  ................
	defb 000h,000h,000h,01ah,000h,000h,000h,000h,01ah,052h,045h,054h,009h,05ah,00dh,062h	; 8df0  .........RET.Z.b
	defb 054h,020h,048h,04ch,054h,020h,043h,04dh,043h,020h,053h,054h,043h,020h,043h,04dh	; 8e00  T HLT CMC STC CM
	defb 041h,020h,044h,041h,041h,020h,052h,041h,052h,020h,052h,041h,04ch,020h,052h,052h	; 8e10  A DAA RAR RAL RR
	defb 043h,020h,052h,04ch,043h,020h,04eh,04fh,050h,020h,043h,050h,049h,020h,04fh,052h	; 8e20  C RLC NOP CPI OR
	defb 049h,020h,058h,052h,049h,020h,041h,04eh,049h,020h,053h,042h,049h,020h,049h,04eh	; 8e30  I XRI ANI SBI IN
	defb 020h,020h,053h,055h,049h,020h,04fh,055h,054h,020h,041h,043h,049h,020h,041h,044h	; 8e40    SUI OUT ACI AD
	defb 049h,020h,043h,041h,04ch,04ch,04ah,04dh,050h,020h,04ch,044h,041h,020h,053h,054h	; 8e50  I CALLJMP LDA ST
	defb 041h,020h,04ch,048h,04ch,044h,053h,048h,04ch,044h,04dh,04fh,056h,020h,041h,044h	; 8e60  A LHLDSHLDMOV AD
	defb 044h,020h,041h,044h,043h,020h,053h,055h,042h,020h,053h,042h,042h,020h,041h,04eh	; 8e70  D ADC SUB SBB AN
	defb 072h,061h,07ah,06fh,073h,02ch,020h,063h,06fh,06eh,020h,06ch,061h,020h,074h,065h	; 8e80  razos, con la te
	defb 072h,02dh,00dh,06eh,075h,072h,061h,020h,064h,065h,020h,075h,06eh,020h,070h,061h	; 8e90  r-.nura de un pa
	defb 064h,072h,065h,02ch,020h,079h,00dh,06dh,065h,020h,064h,069h,06ah,06fh,020h,061h	; 8ea0  dre, y.me dijo a
	defb 064h,069h,06fh,000h,02eh,020h,04ah,061h,06dh,061h,073h,00dh,076h,06fh,06ch,076h	; 8eb0  dio.. Jamas.volv
	defb 069h,020h,061h,020h,076h,065h,072h,06ch,06fh,02eh,00dh,020h,041h,068h,06fh,072h	; 8ec0  i a verlo.. Ahor
	defb 061h,02ch,020h,079h,061h,020h,065h,06eh,020h,065h,06ch,020h,075h,06dh,02dh,00dh	; 8ed0  a, ya en el um-.
	defb 062h,072h,061h,06ch,020h,064h,065h,020h,06ch,061h,020h,06dh,075h,065h,072h,074h	; 8ee0  bral de la muert
	defb 065h,02ch,00dh,063h,075h,061h,06eh,074h,06fh,020h,06dh,061h,073h,020h,072h,065h	; 8ef0  e,.cuanto mas re
	defb 06ch,065h,06fh,020h,06ch,061h,00dh,068h,069h,073h,074h,06fh,072h,069h,061h,020h	; 8f00  leo la.historia 
	defb 071h,075h,065h,020h,064h,065h,020h,065h,06ch,06ch,06fh,020h,068h,061h,00dh,072h	; 8f10  que de ello ha.r
	defb 065h,073h,075h,06ch,074h,061h,064h,06fh,02ch,020h,06dh,065h,06eh,06fh,073h,020h	; 8f20  esultado, menos 
	defb 073h,065h,00dh,073h,069h,020h,065h,073h,074h,061h,020h,063h,06fh,06eh,074h,069h	; 8f30  se.si esta conti
	defb 065h,06eh,065h,020h,06fh,020h,06eh,06fh,00dh,075h,06eh,061h,020h,074h,072h,061h	; 8f40  ene o no.una tra
	defb 06dh,061h,020h,064h,069h,073h,074h,069h,06eh,067h,075h,069h,062h,06ch,065h,00dh	; 8f50  ma distinguible.
	defb 064h,065h,020h,06ch,061h,020h,06dh,065h,072h,061h,020h,073h,075h,063h,065h,073h	; 8f60  de la mera suces
	defb 069h,06fh,06eh,00dh,06eh,061h,074h,075h,072h,061h,06ch,020h,064h,065h,020h,06ch	; 8f70  ion.natural de l
	defb 06fh,073h,020h,061h,063h,06fh,06eh,074h,065h,02dh,00dh,063h,069h,06dh,069h,065h	; 8f80  os aconte-.cimie
	defb 06eh,074h,06fh,073h,020h,079h,020h,064h,065h,020h,06ch,06fh,073h,00dh,06dh,06fh	; 8f90  ntos y de los.mo
	defb 06dh,065h,06eh,074h,06fh,073h,020h,071h,075h,065h,020h,06ch,0eah,05fh,0eah,05fh	; 8fa0  mentos que l._._
	defb 0b6h,05fh,02bh,060h,09ch,09fh,092h,0f3h,014h,0fch,014h,003h,0c8h,0fch,0c0h,0fch	; 8fb0  ._+`............
	defb 01ah,012h,0aeh,00ch,0e8h,00ch,0a2h,000h,000h,000h,0ach,0fch,0fch,000h,003h,000h	; 8fc0  ................
	defb 0a2h,000h,000h,040h,069h,009h,074h,009h,003h,001h,0c1h,00ah,068h,009h,088h,009h	; 8fd0  ...@i.t.....h...
	defb 030h,009h,03bh,00ah,080h,009h,00ah,002h,009h,0ddh,092h,0f3h,0a2h,000h,0a2h,000h	; 8fe0  0.;.............
	defb 044h,000h,0f4h,000h,08ch,0dbh,08ch,009h,0abh,0c0h,097h,0f1h,07ch,002h,000h,0d5h	; 8ff0  D...........|...

; ----------------------------------------------------------------------
; DATOS texto_2: El texto del final; en el fichero del principio es una copia
;   del primero
;   0x9000..0x9c00  (3072 bytes)
DATA_texto_2:
	defb 020h,059h,061h,020h,061h,06ch,020h,066h,069h,06eh,061h,06ch,020h,064h,065h,020h	; 9000   Ya al final de 
	defb 06dh,069h,00dh,076h,069h,064h,061h,020h,064h,065h,020h,070h,065h,063h,061h,064h	; 9010  mi.vida de pecad
	defb 06fh,072h,02ch,020h,06dh,069h,065h,06eh,02dh,00dh,074h,072h,061h,073h,020h,065h	; 9020  or, mien-.tras e
	defb 073h,070h,065h,072h,06fh,020h,065h,06ch,020h,06dh,06fh,02dh,00dh,06dh,065h,06eh	; 9030  spero el mo-.men
	defb 074h,06fh,020h,064h,065h,020h,070h,065h,072h,064h,065h,072h,06dh,065h,020h,065h	; 9040  to de perderme e
	defb 06eh,00dh,065h,06ch,020h,061h,062h,069h,073h,06dh,06fh,020h,073h,069h,06eh,020h	; 9050  n.el abismo sin 
	defb 066h,06fh,06eh,064h,06fh,020h,064h,065h,00dh,06ch,061h,020h,064h,069h,076h,069h	; 9060  fondo de.la divi
	defb 06eh,069h,064h,061h,064h,020h,064h,065h,073h,069h,065h,072h,074h,061h,020h,079h	; 9070  nidad desierta y
	defb 00dh,073h,069h,06ch,065h,06eh,063h,069h,06fh,073h,061h,03bh,020h,065h,06eh,020h	; 9080  .silenciosa; en 
	defb 065h,073h,074h,061h,00dh,063h,065h,06ch,064h,061h,020h,064h,065h,020h,06dh,069h	; 9090  esta.celda de mi
	defb 020h,071h,075h,065h,072h,069h,064h,06fh,00dh,06dh,06fh,06eh,061h,073h,074h,065h	; 90a0   querido.monaste
	defb 072h,069h,06fh,020h,064h,065h,020h,04dh,065h,06ch,06bh,02ch,00dh,064h,06fh,06eh	; 90b0  rio de Melk,.don
	defb 064h,065h,020h,061h,075h,06eh,020h,06dh,065h,020h,072h,065h,074h,069h,065h,06eh	; 90c0  de aun me retien
	defb 065h,00dh,06dh,069h,020h,063h,075h,065h,072h,070h,06fh,020h,070h,065h,073h,061h	; 90d0  e.mi cuerpo pesa
	defb 064h,06fh,020h,079h,00dh,065h,06eh,066h,065h,072h,06dh,06fh,02ch,020h,06dh,065h	; 90e0  do y.enfermo, me
	defb 020h,064h,069h,073h,070h,06fh,06eh,067h,06fh,00dh,061h,020h,064h,065h,06ah,061h	; 90f0   dispongo.a deja
	defb 072h,020h,063h,06fh,06eh,073h,074h,061h,06eh,063h,069h,061h,020h,065h,06eh,00dh	; 9100  r constancia en.
	defb 065h,073h,074h,065h,020h,070h,065h,072h,067h,061h,06dh,069h,06eh,06fh,020h,064h	; 9110  este pergamino d
	defb 065h,020h,06ch,06fh,073h,00dh,068h,065h,063h,068h,06fh,073h,020h,061h,073h,06fh	; 9120  e los.hechos aso
	defb 06dh,062h,072h,06fh,073h,06fh,073h,020h,079h,00dh,074h,065h,072h,072h,069h,062h	; 9130  mbrosos y.terrib
	defb 06ch,065h,073h,020h,071h,075h,065h,020h,06dh,065h,020h,066h,075h,065h,00dh,064h	; 9140  les que me fue.d
	defb 061h,064h,06fh,020h,070h,072h,065h,073h,065h,06eh,063h,069h,061h,072h,020h,065h	; 9150  ado presenciar e
	defb 06eh,020h,06dh,069h,00dh,06ah,075h,076h,065h,06eh,074h,075h,064h,02eh,00dh,00dh	; 9160  n mi.juventud...
	defb 020h,045h,06ch,020h,053h,065h,077h,06fh,072h,020h,06dh,065h,020h,063h,06fh,06eh	; 9170   El Sewor me con
	defb 063h,065h,02dh,00dh,064h,065h,020h,06ch,061h,020h,067h,072h,061h,063h,069h,061h	; 9180  ce-.de la gracia
	defb 020h,064h,065h,020h,064h,061h,072h,00dh,066h,069h,065h,06ch,020h,074h,065h,073h	; 9190   de dar.fiel tes
	defb 074h,069h,06dh,06fh,06eh,069h,06fh,020h,064h,065h,020h,06ch,06fh,073h,00dh,061h	; 91a0  timonio de los.a
	defb 063h,06fh,06eh,074h,065h,063h,069h,06dh,069h,065h,06eh,074h,06fh,073h,020h,071h	; 91b0  contecimientos q
	defb 075h,065h,020h,073h,065h,00dh,070h,072h,06fh,064h,075h,06ah,065h,072h,06fh,06eh	; 91c0  ue se.produjeron
	defb 020h,065h,06eh,020h,06ch,061h,020h,061h,062h,061h,02dh,00dh,064h,069h,061h,020h	; 91d0   en la aba-.dia 
	defb 063h,075h,079h,06fh,020h,06eh,06fh,06dh,062h,072h,065h,020h,069h,06eh,02dh,00dh	; 91e0  cuyo nombre in-.
	defb 063h,06ch,075h,073h,06fh,020h,063h,06fh,06eh,076h,069h,065h,06eh,065h,020h,061h	; 91f0  cluso conviene a
	defb 068h,06fh,072h,061h,00dh,063h,075h,062h,072h,069h,072h,020h,063h,06fh,06eh,020h	; 9200  hora.cubrir con 
	defb 075h,06eh,020h,070h,069h,061h,064h,06fh,073h,06fh,00dh,06dh,061h,06eh,074h,06fh	; 9210  un piadoso.manto
	defb 020h,064h,065h,020h,073h,069h,06ch,065h,06eh,063h,069h,06fh,03bh,020h,068h,061h	; 9220   de silencio; ha
	defb 02dh,00dh,063h,069h,061h,020h,066h,069h,06eh,061h,06ch,065h,073h,020h,064h,065h	; 9230  -.cia finales de
	defb 020h,031h,033h,032h,037h,02ch,00dh,063h,075h,061h,06eh,064h,06fh,020h,06dh,069h	; 9240   1327,.cuando mi
	defb 020h,070h,061h,064h,072h,065h,020h,064h,065h,063h,069h,02dh,00dh,064h,069h,06fh	; 9250   padre deci-.dio
	defb 020h,071h,075h,065h,020h,061h,063h,06fh,06dh,070h,061h,077h,061h,072h,061h,020h	; 9260   que acompawara 
	defb 061h,00dh,066h,072h,061h,079h,020h,047h,075h,069h,06ch,06ch,065h,072h,06dh,06fh	; 9270  a.fray Guillermo
	defb 020h,064h,065h,020h,00dh,04fh,063h,063h,061h,06dh,02ch,020h,073h,061h,062h,069h	; 9280   de .Occam, sabi
	defb 06fh,020h,066h,072h,061h,06eh,063h,069h,073h,02dh,00dh,063h,061h,06eh,06fh,020h	; 9290  o francis-.cano 
	defb 071h,075h,065h,020h,065h,073h,074h,061h,062h,061h,020h,061h,00dh,070h,075h,06eh	; 92a0  que estaba a.pun
	defb 074h,06fh,020h,064h,065h,020h,069h,06eh,069h,063h,069h,061h,072h,020h,075h,06eh	; 92b0  to de iniciar un
	defb 061h,00dh,06dh,069h,073h,069h,06fh,06eh,020h,065h,06eh,020h,065h,06ch,020h,064h	; 92c0  a.mision en el d
	defb 065h,073h,065h,06dh,02dh,00dh,070h,065h,077h,06fh,020h,064h,065h,020h,06ch,061h	; 92d0  esem-.pewo de la
	defb 020h,063h,075h,061h,06ch,020h,074h,06fh,02dh,00dh,063h,061h,072h,069h,061h,020h	; 92e0   cual to-.caria 
	defb 06dh,075h,063h,068h,061h,073h,020h,063h,069h,075h,064h,061h,02dh,00dh,064h,065h	; 92f0  muchas ciuda-.de
	defb 073h,020h,066h,061h,06dh,06fh,073h,061h,073h,020h,079h,020h,061h,062h,061h,02dh	; 9300  s famosas y aba-
	defb 00dh,064h,069h,061h,073h,020h,061h,06eh,074h,069h,071h,075h,069h,073h,069h,06dh	; 9310  .dias antiquisim
	defb 061h,073h,02eh,020h,041h,073h,069h,00dh,066h,075h,065h,020h,063h,06fh,06dh,06fh	; 9320  as. Asi.fue como
	defb 020h,06dh,065h,020h,063h,06fh,06eh,076h,065h,072h,02dh,00dh,074h,069h,020h,061h	; 9330   me conver-.ti a
	defb 06ch,020h,06dh,069h,073h,06dh,06fh,020h,074h,069h,065h,06dh,070h,06fh,020h,065h	; 9340  l mismo tiempo e
	defb 06eh,00dh,073h,075h,020h,061h,06dh,061h,06eh,075h,065h,06eh,073h,065h,020h,079h	; 9350  n.su amanuense y
	defb 020h,064h,069h,073h,02dh,00dh,063h,069h,070h,075h,06ch,06fh,03bh,020h,079h,020h	; 9360   dis-.cipulo; y 
	defb 06eh,06fh,020h,074h,075h,076h,065h,020h,071h,075h,065h,00dh,061h,072h,072h,065h	; 9370  no tuve que.arre
	defb 070h,065h,06eh,074h,069h,072h,06dh,065h,02ch,020h,070h,06fh,072h,071h,075h,065h	; 9380  pentirme, porque
	defb 00dh,063h,06fh,06eh,020h,065h,06ch,020h,066h,075h,069h,020h,074h,065h,073h,074h	; 9390  .con el fui test
	defb 069h,067h,06fh,020h,064h,065h,00dh,061h,063h,06fh,06eh,074h,065h,063h,069h,06dh	; 93a0  igo de.acontecim
	defb 069h,065h,06eh,074h,06fh,073h,020h,064h,069h,067h,06eh,06fh,073h,00dh,064h,065h	; 93b0  ientos dignos.de
	defb 020h,073h,065h,072h,020h,072h,065h,067h,069h,073h,074h,072h,061h,064h,06fh,073h	; 93c0   ser registrados
	defb 02ch,00dh,070h,061h,072h,061h,020h,06dh,065h,06dh,06fh,072h,069h,061h,020h,064h	; 93d0  ,.para memoria d
	defb 065h,020h,06ch,06fh,073h,00dh,071h,075h,065h,020h,076h,065h,06eh,067h,061h,06eh	; 93e0  e los.que vengan
	defb 020h,064h,065h,073h,070h,075h,065h,073h,02eh,00dh,00dh,020h,041h,073h,069h,02ch	; 93f0   despues... Asi,
	defb 020h,06dh,069h,065h,06eh,074h,072h,061h,073h,020h,063h,06fh,06eh,00dh,06ch,06fh	; 9400   mientras con.lo
	defb 073h,020h,064h,069h,061h,073h,020h,069h,062h,061h,020h,063h,06fh,06eh,06fh,063h	; 9410  s dias iba conoc
	defb 069h,065h,06eh,02dh,00dh,064h,06fh,020h,06dh,065h,06ah,06fh,072h,020h,061h,020h	; 9420  ien-.do mejor a 
	defb 06dh,069h,020h,06dh,061h,065h,073h,02dh,00dh,074h,072h,06fh,02ch,020h,06ch,06ch	; 9430  mi maes-.tro, ll
	defb 065h,067h,061h,06dh,06fh,073h,020h,061h,020h,06ch,061h,073h,00dh,066h,061h,06ch	; 9440  egamos a las.fal
	defb 064h,061h,073h,020h,064h,065h,06ch,020h,06dh,06fh,06eh,074h,065h,020h,064h,06fh	; 9450  das del monte do
	defb 06eh,02dh,00dh,064h,065h,020h,073h,065h,020h,06ch,065h,076h,061h,06eh,074h,061h	; 9460  n-.de se levanta
	defb 062h,061h,020h,06ch,061h,00dh,061h,062h,061h,064h,069h,061h,02eh,020h,059h,020h	; 9470  ba la.abadia. Y 
	defb 079h,061h,020h,065h,073h,020h,068h,06fh,072h,061h,00dh,064h,065h,020h,071h,075h	; 9480  ya es hora.de qu
	defb 065h,02ch,020h,063h,06fh,06dh,06fh,020h,06eh,06fh,073h,06fh,074h,072h,06fh,073h	; 9490  e, como nosotros
	defb 00dh,065h,06eh,074h,06fh,06eh,063h,065h,073h,02ch,020h,061h,020h,065h,06ch,06ch	; 94a0  .entonces, a ell
	defb 061h,020h,073h,065h,00dh,061h,063h,065h,072h,071h,075h,065h,020h,06dh,069h,020h	; 94b0  a se.acerque mi 
	defb 072h,065h,06ch,061h,074h,06fh,02ch,020h,079h,00dh,06fh,06ah,061h,06ch,061h,020h	; 94c0  relato, y.ojala 
	defb 06dh,069h,020h,06dh,061h,06eh,06fh,020h,06eh,06fh,00dh,074h,069h,065h,06dh,062h	; 94d0  mi mano no.tiemb
	defb 06ch,065h,020h,063h,075h,061h,06eh,064h,06fh,020h,06dh,065h,00dh,064h,069h,073h	; 94e0  le cuando me.dis
	defb 070h,06fh,06eh,067h,06fh,020h,061h,020h,06eh,061h,072h,072h,061h,072h,020h,06ch	; 94f0  pongo a narrar l
	defb 06fh,00dh,071h,075h,065h,020h,073h,075h,063h,065h,064h,069h,06fh,020h,064h,065h	; 9500  o.que sucedio de
	defb 073h,070h,075h,065h,073h,02eh,02eh,02eh,00dh,00dh,00dh,00dh,00dh,00dh,061h,075h	; 9510  spues.........au
	defb 074h,06fh,072h,03ah,020h,00dh,020h,020h,020h,020h,050h,061h,063h,06fh,020h,04dh	; 9520  tor: .    Paco M
	defb 065h,06eh,065h,06eh,064h,065h,07ah,00dh,00dh,067h,072h,061h,066h,069h,063h,06fh	; 9530  enendez..grafico
	defb 073h,020h,079h,020h,063h,061h,072h,061h,074h,075h,06ch,061h,03ah,020h,00dh,020h	; 9540  s y caratula: . 
	defb 020h,020h,020h,04ah,075h,061h,06eh,020h,044h,065h,06ch,063h,061h,06eh,00dh,00dh	; 9550     Juan Delcan..
	defb 063h,06fh,070h,079h,072h,069h,067h,068h,074h,03ah,00dh,020h,020h,020h,020h,04fh	; 9560  copyright:.    O
	defb 070h,065h,072h,061h,020h,053h,06fh,066h,074h,00dh,01ah,000h,000h,01ah,01ah,01ah	; 9570  pera Soft.......
	defb 01ah,01ah,01ah,000h,01ah,054h,04fh,031h,020h,020h,024h,024h,024h,0ffh,000h,0ffh	; 9580  .....TO1  $$$...
	defb 020h,020h,04ah,075h,061h,06eh,020h,044h,065h,06ch,063h,061h,06eh,00dh,00dh,063h	; 9590    Juan Delcan..c
	defb 06fh,070h,079h,072h,069h,067h,068h,074h,03ah,00dh,020h,020h,020h,020h,04fh,070h	; 95a0  opyright:.    Op
	defb 065h,072h,061h,020h,053h,06fh,066h,074h,00dh,01ah,000h,000h,000h,000h,000h,000h	; 95b0  era Soft........
	defb 000h,000h,000h,01ah,020h,06ch,06fh,00dh,071h,075h,065h,020h,073h,075h,063h,065h	; 95c0  .... lo.que suce
	defb 064h,069h,06fh,020h,064h,065h,073h,070h,075h,065h,073h,02eh,02eh,02eh,00dh,01ah	; 95d0  dio despues.....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,01ah,000h,000h,000h,000h,000h,000h	; 95e0  ................
	defb 000h,000h,000h,01ah,000h,000h,000h,000h,01ah,052h,045h,054h,009h,05ah,00dh,062h	; 95f0  .........RET.Z.b
	defb 054h,020h,048h,04ch,054h,020h,043h,04dh,043h,020h,053h,054h,043h,020h,043h,04dh	; 9600  T HLT CMC STC CM
	defb 041h,020h,044h,041h,041h,020h,052h,041h,052h,020h,052h,041h,04ch,020h,052h,052h	; 9610  A DAA RAR RAL RR
	defb 043h,020h,052h,04ch,043h,020h,04eh,04fh,050h,020h,043h,050h,049h,020h,04fh,052h	; 9620  C RLC NOP CPI OR
	defb 049h,020h,058h,052h,049h,020h,041h,04eh,049h,020h,053h,042h,049h,020h,049h,04eh	; 9630  I XRI ANI SBI IN
	defb 020h,020h,053h,055h,049h,020h,04fh,055h,054h,020h,041h,043h,049h,020h,041h,044h	; 9640    SUI OUT ACI AD
	defb 049h,020h,043h,041h,04ch,04ch,04ah,04dh,050h,020h,04ch,044h,041h,020h,053h,054h	; 9650  I CALLJMP LDA ST
	defb 041h,020h,04ch,048h,04ch,044h,053h,048h,04ch,044h,04dh,04fh,056h,020h,041h,044h	; 9660  A LHLDSHLDMOV AD
	defb 044h,020h,041h,044h,043h,020h,053h,055h,042h,020h,053h,042h,042h,020h,041h,04eh	; 9670  D ADC SUB SBB AN
	defb 072h,061h,07ah,06fh,073h,02ch,020h,063h,06fh,06eh,020h,06ch,061h,020h,074h,065h	; 9680  razos, con la te
	defb 072h,02dh,00dh,06eh,075h,072h,061h,020h,064h,065h,020h,075h,06eh,020h,070h,061h	; 9690  r-.nura de un pa
	defb 064h,072h,065h,02ch,020h,079h,00dh,06dh,065h,020h,064h,069h,06ah,06fh,020h,061h	; 96a0  dre, y.me dijo a
	defb 064h,069h,06fh,000h,02eh,020h,04ah,061h,06dh,061h,073h,00dh,076h,06fh,06ch,076h	; 96b0  dio.. Jamas.volv
	defb 069h,020h,061h,020h,076h,065h,072h,06ch,06fh,02eh,00dh,020h,041h,068h,06fh,072h	; 96c0  i a verlo.. Ahor
	defb 061h,02ch,020h,079h,061h,020h,065h,06eh,020h,065h,06ch,020h,075h,06dh,02dh,00dh	; 96d0  a, ya en el um-.
	defb 062h,072h,061h,06ch,020h,064h,065h,020h,06ch,061h,020h,06dh,075h,065h,072h,074h	; 96e0  bral de la muert
	defb 065h,02ch,00dh,063h,075h,061h,06eh,074h,06fh,020h,06dh,061h,073h,020h,072h,065h	; 96f0  e,.cuanto mas re
	defb 06ch,065h,06fh,020h,06ch,061h,00dh,068h,069h,073h,074h,06fh,072h,069h,061h,020h	; 9700  leo la.historia 
	defb 071h,075h,065h,020h,064h,065h,020h,065h,06ch,06ch,06fh,020h,068h,061h,00dh,072h	; 9710  que de ello ha.r
	defb 065h,073h,075h,06ch,074h,061h,064h,06fh,02ch,020h,06dh,065h,06eh,06fh,073h,020h	; 9720  esultado, menos 
	defb 073h,065h,00dh,073h,069h,020h,065h,073h,074h,061h,020h,063h,06fh,06eh,074h,069h	; 9730  se.si esta conti
	defb 065h,06eh,065h,020h,06fh,020h,06eh,06fh,00dh,075h,06eh,061h,020h,074h,072h,061h	; 9740  ene o no.una tra
	defb 06dh,061h,020h,064h,069h,073h,074h,069h,06eh,067h,075h,069h,062h,06ch,065h,00dh	; 9750  ma distinguible.
	defb 064h,065h,020h,06ch,061h,020h,06dh,065h,072h,061h,020h,073h,075h,063h,065h,073h	; 9760  de la mera suces
	defb 069h,06fh,06eh,00dh,06eh,061h,074h,075h,072h,061h,06ch,020h,064h,065h,020h,06ch	; 9770  ion.natural de l
	defb 06fh,073h,020h,061h,063h,06fh,06eh,074h,065h,02dh,00dh,063h,069h,06dh,069h,065h	; 9780  os aconte-.cimie
	defb 06eh,074h,06fh,073h,020h,079h,020h,064h,065h,020h,06ch,06fh,073h,00dh,06dh,06fh	; 9790  ntos y de los.mo
	defb 06dh,065h,06eh,074h,06fh,073h,020h,071h,075h,065h,020h,06ch,06fh,073h,020h,072h	; 97a0  mentos que los r
	defb 065h,02dh,00dh,000h,061h,063h,069h,06fh,06eh,061h,06eh,020h,065h,06eh,074h,072h	; 97b0  e-..acionan entr
	defb 065h,020h,073h,069h,02eh,020h,059h,00dh,065h,073h,020h,064h,075h,072h,06fh,020h	; 97c0  e si. Y.es duro 
	defb 070h,061h,072h,061h,020h,065h,073h,074h,065h,00dh,076h,069h,065h,06ah,06fh,020h	; 97d0  para este.viejo 
	defb 06dh,06fh,06eh,06ah,065h,020h,06eh,06fh,020h,073h,061h,062h,065h,072h,00dh,073h	; 97e0  monje no saber.s
	defb 069h,020h,06ch,061h,020h,06ch,065h,074h,072h,061h,020h,071h,075h,065h,020h,068h	; 97f0  i la letra que h
	defb 061h,020h,065h,073h,02dh,00dh,063h,072h,069h,074h,06fh,020h,063h,06fh,06eh,074h	; 9800  a es-.crito cont
	defb 069h,065h,06eh,065h,020h,06fh,020h,06eh,06fh,00dh,061h,06ch,067h,075h,06eh,020h	; 9810  iene o no.algun 
	defb 073h,065h,06eh,074h,069h,064h,06fh,020h,06fh,063h,075h,06ch,074h,06fh,02ch,00dh	; 9820  sentido oculto,.
	defb 06eh,069h,020h,073h,069h,020h,063h,06fh,06eh,074h,069h,065h,06eh,065h,020h,06dh	; 9830  ni si contiene m
	defb 061h,073h,020h,064h,065h,00dh,075h,06eh,06fh,02ch,020h,06fh,020h,06dh,075h,063h	; 9840  as de.uno, o muc
	defb 068h,06fh,073h,02ch,020h,06fh,020h,06eh,069h,06eh,02dh,00dh,067h,075h,06eh,06fh	; 9850  hos, o nin-.guno
	defb 02eh,00dh,020h,050h,065h,072h,06fh,020h,071h,075h,069h,07ah,061h,073h,020h,065h	; 9860  .. Pero quizas e
	defb 073h,074h,061h,00dh,069h,06eh,063h,061h,070h,061h,063h,069h,064h,061h,064h,020h	; 9870  sta.incapacidad 
	defb 073h,065h,061h,020h,070h,072h,06fh,02dh,00dh,064h,075h,063h,074h,06fh,020h,064h	; 9880  sea pro-.ducto d
	defb 065h,020h,06ch,061h,020h,073h,06fh,06dh,062h,072h,061h,00dh,071h,075h,065h,020h	; 9890  e la sombra.que 
	defb 06ch,061h,020h,067h,072h,061h,06eh,020h,074h,069h,06eh,069h,065h,062h,06ch,061h	; 98a0  la gran tiniebla
	defb 00dh,071h,075h,000h,020h,073h,065h,020h,061h,070h,072h,06fh,078h,069h,06dh,061h	; 98b0  .qu. se aproxima
	defb 02ch,020h,070h,072h,06fh,02dh,00dh,079h,065h,063h,074h,061h,020h,020h,073h,06fh	; 98c0  , pro-.yecta  so
	defb 062h,072h,065h,020h,020h,065h,073h,074h,065h,00dh,06dh,075h,06eh,064h,06fh,020h	; 98d0  bre  este.mundo 
	defb 079h,061h,020h,076h,069h,065h,06ah,06fh,02eh,00dh,020h,048h,061h,063h,065h,020h	; 98e0  ya viejo.. Hace 
	defb 066h,072h,069h,06fh,020h,065h,06eh,020h,065h,06ch,00dh,073h,063h,072h,069h,070h	; 98f0  frio en el.scrip
	defb 074h,06fh,072h,069h,075h,06dh,02ch,020h,06dh,065h,020h,064h,075h,065h,06ch,065h	; 9900  torium, me duele
	defb 00dh,065h,06ch,020h,070h,075h,06ch,067h,061h,072h,02eh,020h,044h,065h,06ah,06fh	; 9910  .el pulgar. Dejo
	defb 020h,065h,073h,074h,065h,00dh,074h,065h,078h,074h,06fh,02ch,020h,06eh,06fh,020h	; 9920   este.texto, no 
	defb 073h,065h,020h,070h,061h,072h,061h,00dh,071h,075h,069h,065h,06eh,02ch,020h,065h	; 9930  se para.quien, e
	defb 073h,074h,065h,020h,074h,065h,078h,074h,06fh,02ch,020h,071h,075h,065h,00dh,079h	; 9940  ste texto, que.y
	defb 061h,020h,06eh,06fh,020h,073h,065h,020h,064h,065h,020h,071h,075h,065h,020h,068h	; 9950  a no se de que h
	defb 061h,02dh,00dh,062h,06ch,061h,02eh,00dh,01ah,000h,000h,065h,065h,065h,020h,01ah	; 9960  a-.bla.....eee .
	defb 01ah,01ah,01ah,01ah,01ah,01ah,01ah,01ah,002h,052h,045h,054h,009h,05ah,00dh,062h	; 9970  .........RET.Z.b
	defb 000h,032h,065h,019h,0c3h,02ch,007h,03ah,005h,01ah,0b7h,0cah,094h,010h,0cdh,025h	; 9980  .2e..,.:.......%
	defb 011h,03ah,065h,000h,0feh,020h,0c2h,01ch,009h,0cdh,09fh,010h,03ah,075h,000h,0feh	; 9990  .:e.. ......:u..
	defb 020h,0c2h,027h,009h,0cdh,0aeh,010h,021h,000h,000h,0c3h,049h,00ch,0cdh,059h,011h	; 99a0   .'....!...I..Y.
	defb 07ch,0b7h,0c2h,000h,010h,0cdh,0fdh,010h,0dah,02ch,007h,0cdh,0f8h,010h,0dah,02ch	; 99b0  |........,.....,
	defb 007h,07dh,002h,003h,0c3h,035h,009h,0afh,032h,06ch,019h,0cdh,0fah,012h,0cdh,07eh	; 99c0  .}...5..2l.....~
	defb 011h,032h,06dh,019h,0cdh,08dh,013h,0e5h,0cdh,08dh,013h,022h,06eh,019h,0e5h,0cdh	; 99d0  .2m........"n...
	defb 08dh,013h,022h,070h,019h,044h,04dh,0d1h,0e1h,0c3h,073h,009h,0e5h,021h,06ch,019h	; 99e0  .."p.DM...s..!l.
	defb 036h,0ffh,0e1h,0f3h,0cah,08fh,009h,0dah,07dh,009h,022h,076h,01ah,0e6h,07fh,03dh	; 99f0  6.......}."v...=
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a60  ................
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9a70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 9a90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aa0  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ae0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 9af0  ................
	defb 000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b00  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b10  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b20  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b30  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b40  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b50  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b60  ................
	defb 000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9b70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b80  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh	; 9b90  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba0  ................
	defb 0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bb0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bc0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bd0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9be0  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,000h,0ffh,0ffh,0ffh,0ffh	; 9bf0  ................

; ----------------------------------------------------------------------
; DATOS borde_arriba: El dibujo del borde de arriba: 48 letras
;   0x9c00..0x9d80  (384 bytes)
DATA_borde_arriba:
	defb 0f0h,0f0h,0f0h,0f0h,0e1h,0c2h,084h,008h,0f0h,0c3h,084h,008h,001h,001h,001h,001h	; 9c00  ................
	defb 087h,008h,003h,00fh,00eh,00eh,00eh,00eh,00fh,000h,00ch,000h,000h,000h,000h,000h	; 9c10  ................
	defb 00fh,000h,008h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9c20  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9c30  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9c40  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9c50  ................
	defb 03ch,003h,004h,008h,009h,009h,004h,003h,0f0h,00fh,000h,000h,002h,002h,009h,00fh	; 9c60  <...............
	defb 0f0h,00fh,000h,000h,004h,004h,002h,00fh,0f0h,00fh,000h,000h,009h,009h,004h,00fh	; 9c70  ................
	defb 0f0h,00fh,000h,000h,002h,002h,009h,00fh,0f0h,00fh,000h,000h,004h,004h,002h,00fh	; 9c80  ................
	defb 0f0h,00fh,000h,000h,009h,009h,004h,00fh,0f0h,00fh,000h,000h,002h,002h,009h,00fh	; 9c90  ................
	defb 0f0h,00fh,000h,000h,004h,004h,002h,00fh,0f0h,00fh,000h,000h,009h,009h,004h,00fh	; 9ca0  ................
	defb 0f0h,00fh,001h,002h,003h,002h,009h,00eh,0f0h,078h,03ch,012h,01ah,009h,009h,000h	; 9cb0  .........x<.....
	defb 0f0h,0f0h,0e1h,0c2h,0c2h,084h,084h,008h,0f0h,00fh,00ch,002h,00eh,00ah,00ch,003h	; 9cc0  ................
	defb 0f0h,00fh,000h,000h,004h,004h,009h,00fh,0f0h,00fh,000h,000h,009h,009h,002h,00fh	; 9cd0  ................
	defb 0f0h,00fh,000h,000h,002h,002h,004h,00fh,0f0h,00fh,000h,000h,004h,004h,009h,00fh	; 9ce0  ................
	defb 0f0h,00fh,000h,000h,009h,009h,002h,00fh,0f0h,00fh,000h,000h,002h,002h,004h,00fh	; 9cf0  ................
	defb 0f0h,00fh,000h,000h,004h,004h,009h,00fh,0f0h,00fh,000h,000h,009h,009h,002h,00fh	; 9d00  ................
	defb 0f0h,00fh,000h,000h,002h,002h,004h,00fh,0c3h,00eh,001h,000h,004h,004h,009h,00eh	; 9d10  ................
	defb 00fh,000h,000h,008h,008h,008h,000h,000h,078h,034h,025h,012h,012h,012h,001h,000h	; 9d20  ........x4%.....
	defb 00fh,008h,000h,008h,008h,008h,000h,008h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9d30  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h	; 9d40  ................
	defb 00fh,000h,000h,000h,000h,000h,000h,000h,00fh,000h,001h,000h,000h,000h,000h,000h	; 9d50  ................
	defb 00fh,000h,003h,000h,000h,000h,000h,000h,03ch,003h,008h,00eh,007h,007h,007h,007h	; 9d60  ........<.......
	defb 0f0h,03ch,012h,001h,008h,008h,008h,008h,0f0h,0f0h,0f0h,0f0h,078h,034h,012h,001h	; 9d70  .<..........x4..

; ----------------------------------------------------------------------
; DATOS borde_derecho: El dibujo del borde derecho: 192 lineas de dos bytes
;   0x9d80..0x9f00  (384 bytes)
DATA_borde_derecho:
	defb 0f0h,0f0h,03ch,0f0h,012h,0f0h,001h,0f0h,008h,078h,008h,034h,008h,012h,008h,001h	; 9d80  ..<......x.4....
	defb 008h,001h,008h,001h,008h,016h,007h,03ch,000h,034h,000h,034h,000h,034h,000h,034h	; 9d90  .......<.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9da0  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9db0  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,03ch,001h,0f0h,012h,0f0h,007h,078h,000h,078h,000h,078h,000h,078h	; 9dc0  .4.<.....x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9dd0  .x.x.x.x.x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9de0  .x.x.x.x.x.x.x.x
	defb 000h,078h,007h,078h,00fh,078h,03ch,0f0h,03ch,0f0h,03ch,0f0h,03ch,0f0h,03ch,0f0h	; 9df0  .x.x.x<.<.<.<.<.
	defb 03ch,0f0h,034h,0f0h,034h,0f0h,034h,0f0h,034h,0f0h,012h,0f0h,012h,0f0h,001h,0f0h	; 9e00  <.4.4.4.4.......
	defb 001h,0f0h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9e10  ...x.x.x.x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9e20  .x.x.x.x.x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9e30  .x.x.x.x.x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h,000h,078h	; 9e40  .x.x.x.x.x.x.x.x
	defb 000h,078h,000h,078h,000h,078h,000h,078h,00fh,078h,034h,0f0h,012h,0f0h,001h,0f0h	; 9e50  .x.x.x.x.x4.....
	defb 000h,078h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9e60  .x.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9e70  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9e80  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9e90  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9ea0  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,003h,078h,004h,034h,000h,034h,000h,034h	; 9eb0  .4.4.4.4.x.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9ec0  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h,000h,034h	; 9ed0  .4.4.4.4.4.4.4.4
	defb 000h,034h,000h,034h,000h,034h,000h,034h,007h,03ch,008h,016h,008h,001h,008h,001h	; 9ee0  .4.4.4.4.<......
	defb 008h,001h,008h,012h,008h,034h,008h,078h,001h,0f0h,012h,0f0h,03ch,0f0h,0f0h,0f0h	; 9ef0  .....4.x....<...

; ----------------------------------------------------------------------
; DATOS borde_izquierdo: El dibujo del borde izquierdo
;   0x9f00..0xa080  (384 bytes)
DATA_borde_izquierdo:
	defb 0f0h,0f0h,0f0h,0c3h,0f0h,084h,0f0h,008h,0e1h,001h,0c2h,001h,084h,001h,008h,001h	; 9f00  ................
	defb 008h,001h,008h,001h,086h,001h,0c3h,00eh,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; 9f10  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; 9f20  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f30  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f40  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f50  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0f0h,008h,0f0h,084h,0f0h,0c2h,0e1h,00fh,0e1h,001h	; 9f60  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f70  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f80  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9f90  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9fa0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9fb0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9fc0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9fd0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9fe0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h,0e1h,000h	; 9ff0  ................
	defb 0e1h,000h,0e1h,000h,0e1h,001h,0e1h,00fh,0f0h,0c2h,0f0h,084h,0f0h,008h,0e1h,000h	; a000  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; a010  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; a020  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; a030  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; a040  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h	; a050  ................
	defb 0c2h,000h,0c2h,000h,0c2h,000h,0c2h,000h,0c3h,00eh,086h,001h,008h,001h,008h,001h	; a060  ................
	defb 008h,001h,084h,001h,0c2h,001h,0e1h,001h,0f0h,008h,0f0h,084h,0f0h,0c3h,0f0h,0f0h	; a070  ................

; ----------------------------------------------------------------------
; DATOS borde_abajo: El dibujo del borde de abajo
;   0xa080..0xa200  (384 bytes)
DATA_borde_abajo:
	defb 008h,084h,0c2h,0e1h,0f0h,0f0h,0f0h,0f0h,001h,001h,001h,001h,008h,084h,0c3h,0f0h	; a080  ................
	defb 00eh,00eh,00eh,00eh,00fh,003h,008h,087h,000h,000h,000h,000h,000h,00ch,000h,00fh	; a090  ................
	defb 000h,000h,000h,000h,000h,008h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a0a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a0b0  ................
	defb 000h,000h,001h,003h,003h,016h,016h,03ch,006h,00fh,00fh,00fh,00fh,0f0h,0f0h,0f0h	; a0c0  .......<........
	defb 000h,00eh,00fh,00fh,00fh,0f0h,0f0h,0f0h,000h,000h,00eh,00fh,00fh,00fh,0f0h,0f0h	; a0d0  ................
	defb 000h,000h,000h,008h,00ch,00fh,0f0h,0f0h,000h,000h,000h,000h,000h,000h,008h,087h	; a0e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a0f0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a100  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a110  ................
	defb 002h,002h,001h,000h,000h,000h,000h,00fh,000h,000h,000h,008h,008h,008h,00fh,0f0h	; a120  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,000h,000h,000h,000h,000h,000h,00fh,0f0h	; a130  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,000h,000h,000h,000h,000h,000h,00fh,0f0h	; a140  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,008h,004h,004h,002h,002h,003h,01eh,0f0h	; a150  ................
	defb 000h,000h,000h,000h,000h,00fh,0f0h,0f0h,000h,000h,001h,001h,001h,00fh,0e1h,0f0h	; a160  ................
	defb 004h,008h,000h,000h,000h,000h,00fh,0f0h,000h,000h,000h,000h,000h,000h,00fh,0f0h	; a170  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,000h,000h,000h,000h,000h,000h,00fh,0f0h	; a180  ................
	defb 000h,000h,000h,000h,000h,000h,00fh,0f0h,000h,000h,001h,001h,001h,001h,00fh,0e1h	; a190  ................
	defb 008h,008h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a1a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a1b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,000h,000h,00fh	; a1c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,00fh,000h,000h,000h,000h,000h,001h,000h,00fh	; a1d0  ................
	defb 000h,000h,000h,000h,000h,003h,000h,00fh,007h,007h,007h,007h,00fh,008h,003h,03ch	; a1e0  ...............<
	defb 008h,008h,008h,008h,001h,012h,03ch,0f0h,001h,012h,034h,078h,0f0h,0f0h,0f0h,0f0h	; a1f0  ......<...4x....

; ======================================================================
; CODIGO 0xa200..0xa221  (33 bytes)
; ======================================================================


entrada:		; Entrada: escribe el pergamino
	jp con_su_texto		;a200   ; el texto y la musica que tocan
entrada_final:		; Entrada del final: otra musica y otro texto
	jp texto_final		;a203   ; la musica del final y su texto
con_su_texto:		; El texto y la musica que tocan
	ld ix,08800h		;a206   ; el texto
	ld a,001h		;a20a   ; el momento
	jr $+111		;a20c   ; dibuja el pergamino en blanco y lo escribe
texto_final:		; La musica del final y su texto
	ld hl,08400h		;a20e   ; la musica del final
	ld de,08000h		;a211   ; donde se toca
	ld bc,00400h		;a214   ; 1024 bytes
	ldir		;a217   ; copia la musica del final en: la musica
	ld ix,09000h		;a219   ; el texto del final
	ld a,001h		;a21d   ; el momento
	jr $+92		;a21f   ; dibuja el pergamino en blanco y lo escribe

; ----------------------------------------------------------------------
; DATOS huecos_1: Ceros
;   0xa221..0xa256  (53 bytes)
DATA_huecos_1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a221  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a231  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a241  ................
	defb 000h,000h,000h,000h,000h	; a251

; ======================================================================
; CODIGO 0xa256..0xa4e9  (659 bytes)
; ======================================================================


musica_a_medias:		; La interrupcion: toca la musica una vez si y otra no
	di			;a256   ; sin interrupciones mientras: una mas
	push af			;a257   ; guarda A y banderas mientras llama a toca_musica
	ld a,000h		;a258   ; el numero se escribe aqui desde 0xA25D: una mas
	inc a			;a25a   ; una mas
	and 001h		;a25b   ; el numero se escribe aqui desde 0xA27D
	ld (0a259h),a		;a25d   ; lo escribe dentro de la instruccion de 0xA258
	call z,toca_musica		;a260   ; los tres canales
	pop af			;a263   ; A y banderas otra vez, como en 0xA257
	ret			;a264   ; fin de musica_a_medias
pon_interrupcion:		; Engancha la musica y la interrupcion
	di			;a265   ; sin interrupciones mientras: la instruccion jp
	ld a,0c3h		;a266   ; la instruccion jp
	ld hl,musica_a_medias		;a268   ; la rutina: la interrupcion
	ld (0fd9fh),a		;a26b   ; el gancho de la BIOS
	ld (0fda0h),hl		;a26e   ; su direccion
	ld (00038h),a		;a271   ; y la interrupcion
	ld hl,0abafh		;a274   ; la rutina: la interrupcion
	ld (00039h),hl		;a277   ; con la suya
	ret			;a27a   ; fin de pon_interrupcion
escribe_pergamino:		; Dibuja el pergamino en blanco y lo escribe
	push ix		;a27b   ; guarda IX mientras llama a pon_interrupcion y empieza_musica
	ld (0a25ch),a		;a27d   ; lo escribe dentro de la instruccion de 0xA25B
	call pon_interrupcion		;a280   ; engancha la musica y la interrupcion
	call empieza_musica		;a283   ; empieza la partitura de 0x8000
	di			;a286   ; sin interrupciones mientras: todo del color que tapa
	call color_en_blanco		;a287   ; todo del color que tapa
	call dibuja_pergamino		;a28a   ; dibuja la hoja y sus cuatro bordes
	call color_de_hoja		;a28d   ; todo del color de la hoja
	pop ix		;a290   ; IX otra vez: escribe el texto de IX
	ei			;a292   ; vuelven las interrupciones, y con ellas la musica
	call escribe_texto		;a293   ; escribe el texto de IX
	call calla		;a296   ; los tres canales, callados
	di			;a299   ; sin interrupciones: va a usar la pila o el VDP
	ret			;a29a   ; fin de escribe_pergamino
dibuja_pergamino:		; Dibuja la hoja y sus cuatro bordes
	ld hl,04000h		;a29b   ; la copia de la pantalla, en 0x4000
	ld b,018h		;a29e   ; 24 vueltas
fila_de_hoja:		; Una fila de la hoja
	push bc			;a2a0   ; guarda BC: el bucle lo gasta
	push hl			;a2a1   ; guarda HL: el bucle lo gasta
	ld d,h			;a2a2   ; el principio de la fila
	ld e,l			;a2a3   ; byte bajo
	inc de			;a2a4   ; DE al byte siguiente, para la proxima
	ld (hl),0ffh		;a2a5   ; blanco a un lado
	ld bc,00020h		;a2a7   ; 32 bytes: cuatro letras
	ldir		;a2aa   ; copia la copia de la pantalla,
	ld (hl),000h		;a2ac   ; en negro lo de en medio
	ld bc,000c0h		;a2ae   ; 192 bytes
	ldir		;a2b1   ; copia la copia de la pantalla,
	ld (hl),0ffh		;a2b3   ; y blanco al otro
	ld bc,0001fh		;a2b5   ; 31 bytes
	ldir		;a2b8   ; copia la copia de la pantalla,
	pop hl			;a2ba   ; HL otra vez: 256 bytes mas: la fila siguiente
	inc h			;a2bb   ; 256 bytes mas: la fila siguiente
	pop bc			;a2bc   ; BC otra vez: columna 32, linea 0
	djnz fila_de_hoja		;a2bd   ; repite desde 0xA2A0, 24 vueltas: el principio de la fila
	ld hl,00020h		;a2bf   ; columna 32, linea 0
	call direccion_cpc		;a2c2   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ld de,09c00h		;a2c5   ; el dibujo del borde de arriba
	call borde_horizontal		;a2c8   ; el borde de arriba o el de abajo
	ld hl,000dah		;a2cb   ; columna 218, linea 0
	call direccion_cpc		;a2ce   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ld de,09d80h		;a2d1   ; el del borde derecho
	call borde_vertical		;a2d4   ; un borde de los lados
	ld hl,00020h		;a2d7   ; columna 32
	call direccion_cpc		;a2da   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ld de,09f00h		;a2dd   ; el del borde izquierdo
	call borde_vertical		;a2e0   ; un borde de los lados
	ld hl,0b820h		;a2e3   ; linea 184
	call direccion_cpc		;a2e6   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ld de,0a080h		;a2e9   ; el del borde de abajo
	call borde_horizontal		;a2ec   ; el borde de arriba o el de abajo
	ld hl,04000h		;a2ef   ; la copia
	ld de,00000h		;a2f2   ; a la VRAM
	ld bc,01800h		;a2f5   ; 6144 bytes
	push af			;a2f8   ; guarda A mientras prepara el VDP
	di			;a2f9   ; sin interrupciones mientras: byte bajo
	ld a,e			;a2fa   ; byte bajo
	out (099h),a		;a2fb   ; al VDP
	ld a,d			;a2fd   ; byte alto
	and 03fh		;a2fe   ; 14 bits
	or 040h		;a300   ; para escribir
	out (099h),a		;a302   ; al VDP
	ex (sp),hl			;a304   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a305   ; tiempo muerto: el VDP no va mas deprisa
a_la_vram:		; Copia a la VRAM
	ld a,(hl)			;a306   ; lee la copia
	out (098h),a		;a307   ; a la VRAM
	inc hl			;a309   ; HL al byte siguiente de la copia
	dec bc			;a30a   ; BC, una vuelta menos
	ld a,b			;a30b   ; queda algo en BC?
	or c			;a30c   ; cero si los dos bytes de BC lo son
	jr nz,a_la_vram		;a30d   ; no: copia a la VRAM
	ei			;a30f   ; vuelven las interrupciones, y con ellas la musica
	pop af			;a310   ; A y banderas otra vez, como en 0xA2F8
	ret			;a311   ; fin de a_la_vram
vram_byte:		; Escribe A en la VRAM, en DE
	di			;a312   ; sin interrupciones mientras: el dato
	push af			;a313   ; guarda el dato
	ld a,e			;a314   ; byte bajo
	out (099h),a		;a315   ; al VDP
	ld a,d			;a317   ; byte alto
	and 03fh		;a318   ; 14 bits
	or 040h		;a31a   ; para escribir
	out (099h),a		;a31c   ; al VDP
	ex (sp),hl			;a31e   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a31f   ; tiempo muerto: el VDP no va mas deprisa
	pop af			;a320   ; A y banderas otra vez: a la VRAM
	out (098h),a		;a321   ; a la VRAM
	ei			;a323   ; vuelven las interrupciones, y con ellas la musica
	ret			;a324   ; fin de vram_byte
borde_horizontal:		; El borde de arriba o el de abajo: 48 letras
	ld c,030h		;a325   ; 48 letras
borde_horizontal_1:
	ld b,008h		;a327   ; 8 vueltas
	push hl			;a329   ; guarda HL mientras llama a medio_byte y baja_cpc
borde_horizontal_2:
	ld a,(de)			;a32a   ; la linea de esta letra
	call medio_byte		;a32b   ; pinta medio byte
	call baja_cpc		;a32e   ; una linea mas abajo en la pantalla del Amstrad CPC
	inc de			;a331   ; DE al byte siguiente, para la proxima
	djnz borde_horizontal_2		;a332   ; repite desde 0xA32A, 8 vueltas: la linea de esta letra
	pop hl			;a334   ; HL otra vez: la letra siguiente
	inc hl			;a335   ; HL al byte siguiente, para la proxima
	dec c			;a336   ; la letra siguiente
	jr nz,borde_horizontal_1		;a337   ; no: atras, a 0xA327: 8 vueltas
	ret			;a339   ; fin de borde_horizontal
borde_vertical:		; Un borde de los lados: 192 lineas
	ld b,0c0h		;a33a   ; 192 vueltas
borde_vertical_1:
	ld a,(de)			;a33c   ; el medio byte de la izquierda
	call medio_byte		;a33d   ; pinta medio byte
	inc hl			;a340   ; HL al byte siguiente, para la proxima
	inc de			;a341   ; DE al byte siguiente: el medio byte de la derecha
	ld a,(de)			;a342   ; el medio byte de la derecha
	call medio_byte		;a343   ; pinta medio byte
	dec hl			;a346   ; a la izquierda otra vez
	inc de			;a347   ; DE al byte siguiente, para la proxima
	call baja_cpc		;a348   ; una linea mas abajo en la pantalla del Amstrad CPC
	djnz borde_vertical_1		;a34b   ; repite desde 0xA33C, 192 vueltas: el medio byte de la izquierda
	ret			;a34d   ; fin de borde_vertical
repone_esquina:		; Repone el borde por donde ya ha pasado la hoja
	push hl			;a34e   ; guarda HL mientras llama a direccion_cpc y medio_byte
	push bc			;a34f   ; guarda BC mientras llama a direccion_cpc y medio_byte
	ld d,000h		;a350   ; 16 bits
	ld a,l			;a352   ; la columna
	add a,004h		;a353   ; cuatro mas
	ld l,a			;a355   ; la nueva
	ld a,030h		;a356   ; 48
	sub c			;a358   ; menos lo que lleva
	add a,a			;a359   ; x 4: menos lo que lleva
	add a,a			;a35a   ; x 4: menos lo que lleva
	ld e,a			;a35b   ; cuatro bytes por letra
	ex de,hl			;a35c   ; HL pasa a DE: cuatro bytes por letra
	add hl,hl			;a35d   ; x 2: cuatro bytes por letra
	ld bc,09c00h		;a35e   ; el borde de arriba
	add hl,bc			;a361   ; mas lo suyo
	ex de,hl			;a362   ; HL pasa a DE: mas lo suyo
	call direccion_cpc		;a363   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	push hl			;a366   ; guarda HL mientras llama a medio_byte y baja_cpc
	ld b,008h		;a367   ; 8 vueltas
repone_esquina_1:
	ld a,(de)			;a369   ; el borde de arriba, por donde ha pasado la hoja
	call medio_byte		;a36a   ; pinta medio byte
	call baja_cpc		;a36d   ; una linea mas abajo en la pantalla del Amstrad CPC
	inc de			;a370   ; DE al byte siguiente, para la proxima
	djnz repone_esquina_1		;a371   ; repite desde 0xA369, 8 vueltas: el borde de arriba
	pop hl			;a373   ; HL otra vez: 8 vueltas
	inc hl			;a374   ; HL al byte siguiente, para la proxima
	ld b,008h		;a375   ; 8 vueltas
repone_esquina_2:
	ld a,(de)			;a377   ; el borde de arriba, por donde ha pasado la hoja
	call medio_byte		;a378   ; pinta medio byte
	call baja_cpc		;a37b   ; una linea mas abajo en la pantalla del Amstrad CPC
	inc de			;a37e   ; DE al byte siguiente, para la proxima
	djnz repone_esquina_2		;a37f   ; repite desde 0xA377, 8 vueltas: el borde de arriba
	pop bc			;a381   ; BC otra vez: lo que lleva
	push bc			;a382   ; guarda BC mientras llama a direccion_cpc y medio_byte
	ld a,c			;a383   ; lo que lleva
	dec a			;a384   ; tres menos
	dec a			;a385   ; cada vez
	dec a			;a386   ; cada vez
	add a,a			;a387   ; x 4: cada vez
	add a,a			;a388   ; x 4: cada vez
	ld h,a			;a389   ; la linea
	ld l,0dah		;a38a   ; la columna del borde derecho
	ld e,a			;a38c   ; donde va
	ld d,000h		;a38d   ; 16 bits
	ex de,hl			;a38f   ; HL pasa a DE: 16 bits
	add hl,hl			;a390   ; x 2: 16 bits
	ld bc,09d80h		;a391   ; el dibujo del borde derecho
	add hl,bc			;a394   ; mas lo suyo
	ex de,hl			;a395   ; HL pasa a DE: mas lo suyo
	call direccion_cpc		;a396   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ld b,008h		;a399   ; 8 vueltas
repone_esquina_3:
	ld a,(de)			;a39b   ; el borde derecho, medio izquierdo
	call medio_byte		;a39c   ; pinta medio byte
	inc hl			;a39f   ; HL al byte siguiente, para la proxima
	inc de			;a3a0   ; DE al byte siguiente: el borde derecho, medio derecho
	ld a,(de)			;a3a1   ; el borde derecho, medio derecho
	call medio_byte		;a3a2   ; pinta medio byte
	dec hl			;a3a5   ; a la izquierda otra vez
	inc de			;a3a6   ; DE al byte siguiente, para la proxima
	call baja_cpc		;a3a7   ; una linea mas abajo en la pantalla del Amstrad CPC
	djnz repone_esquina_3		;a3aa   ; repite desde 0xA39B, 8 vueltas: el borde derecho, medio izquierdo
	pop bc			;a3ac   ; BC otra vez, como en 0xA382
	pop hl			;a3ad   ; HL otra vez, como en 0xA34E
	ret			;a3ae   ; fin de repone_esquina
pasa_pagina:		; La hoja se da la vuelta, de una esquina a la otra
	ld b,02dh		;a3af   ; 45 vueltas
	ld c,003h		;a3b1   ; el lado, al principio
	ld hl,000d3h		;a3b3   ; donde empieza
pasa_primera:		; Mientras crece el doblez
	push bc			;a3b6   ; guarda BC mientras llama a doblez y espera
	push hl			;a3b7   ; guarda HL mientras llama a doblez y espera
	ld b,c			;a3b8   ; el lado
	call doblez		;a3b9   ; dibuja la hoja doblandose
	ld bc,000c8h		;a3bc   ; la pausa
	call espera		;a3bf   ; cuenta BC hasta cero
	pop hl			;a3c2   ; HL otra vez: repone el borde por donde ya ha pasado
	pop bc			;a3c3   ; BC otra vez: repone el borde por donde ya ha pasado
	call repone_esquina		;a3c4   ; repone el borde por donde ya ha pasado la hoja
	dec l			;a3c7   ; cuatro puntos
	dec l			;a3c8   ; a la izquierda
	dec l			;a3c9   ; cada vez
	dec l			;a3ca   ; cada vez
	inc c			;a3cb   ; uno mas
	djnz pasa_primera		;a3cc   ; repite desde 0xA3B6, 45 vueltas: el lado
	call repone_esquina		;a3ce   ; repone el borde por donde ya ha pasado la hoja
	ld b,02eh		;a3d1   ; 46 vueltas
	ld c,02fh		;a3d3   ; 47: el lado mas largo
	ld hl,00420h		;a3d5   ; donde empieza la otra mitad
pasa_segunda:		; Mientras se acaba
	push bc			;a3d8   ; guarda BC mientras llama a doblez y espera
	ld b,c			;a3d9   ; el lado
	push hl			;a3da   ; guarda HL mientras llama a doblez y espera
	call doblez		;a3db   ; dibuja la hoja doblandose
	ld bc,000c8h		;a3de   ; la pausa
	call espera		;a3e1   ; cuenta BC hasta cero
	pop hl			;a3e4   ; HL otra vez: la linea
	push hl			;a3e5   ; guarda HL mientras llama a direccion_cpc y medio_byte
	ld a,h			;a3e6   ; la linea
	sub 004h		;a3e7   ; cuatro menos
	ld h,a			;a3e9   ; la nueva
	push af			;a3ea   ; guarda A y banderas mientras llama a direccion_cpc
	call direccion_cpc		;a3eb   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	pop af			;a3ee   ; A y banderas otra vez: lo que lleva
	ld e,a			;a3ef   ; lo que lleva
	ld d,000h		;a3f0   ; 16 bits
	ex de,hl			;a3f2   ; HL pasa a DE: 16 bits
	add hl,hl			;a3f3   ; x 2: 16 bits
	ld bc,09f00h		;a3f4   ; el dibujo del borde izquierdo
	add hl,bc			;a3f7   ; mas lo suyo
	ex de,hl			;a3f8   ; HL pasa a DE: mas lo suyo
	ld b,004h		;a3f9   ; 4 vueltas
pasa_segunda_1:
	ld a,(de)			;a3fb   ; el borde izquierdo, medio izquierdo
	call medio_byte		;a3fc   ; pinta medio byte
	inc de			;a3ff   ; DE al byte siguiente, para la proxima
	inc hl			;a400   ; HL al byte siguiente, para la proxima
	ld a,(de)			;a401   ; el borde izquierdo, medio derecho
	call medio_byte		;a402   ; pinta medio byte
	inc de			;a405   ; DE al byte siguiente, para la proxima
	dec hl			;a406   ; a la izquierda otra vez
	call baja_cpc		;a407   ; una linea mas abajo en la pantalla del Amstrad CPC
	djnz pasa_segunda_1		;a40a   ; repite desde 0xA3FB, 4 vueltas: el borde izquierdo, medio izquierdo
	pop hl			;a40c   ; HL otra vez: repone el borde de abajo
	pop bc			;a40d   ; BC otra vez: repone el borde de abajo
	push bc			;a40e   ; guarda BC mientras llama a repone_abajo
	push hl			;a40f   ; guarda HL mientras llama a repone_abajo
	call repone_abajo		;a410   ; repone el borde de abajo
	pop hl			;a413   ; HL otra vez: la linea
	ld a,h			;a414   ; la linea
	add a,004h		;a415   ; cuatro mas
	ld h,a			;a417   ; la nueva
	pop bc			;a418   ; BC otra vez: el doblez, un punto menos
	dec c			;a419   ; el doblez, un punto menos
	djnz pasa_segunda		;a41a   ; repite desde 0xA3D8, 46 vueltas: el lado
	call repone_abajo		;a41c   ; repone el borde de abajo
	ld c,000h		;a41f   ; cero: el final
repone_abajo:		; Repone el borde de abajo
	ld a,c			;a421   ; lo que lleva
	add a,a			;a422   ; x 4: lo que lleva
	add a,a			;a423   ; x 4: lo que lleva
	ld e,a			;a424   ; cuatro por letra
	ld d,000h		;a425   ; 16 bits
	add a,020h		;a427   ; desde la columna 32
	ld l,a			;a429   ; en L
	ld h,0b8h		;a42a   ; linea 184
	call direccion_cpc		;a42c   ; de columna y linea a direccion de la pantalla del Amstrad CPC
	ex de,hl			;a42f   ; HL pasa a DE: de columna y linea a direccion de la pantalla
	add hl,hl			;a430   ; x 2: de columna y linea a direccion de la pantalla
	ld bc,0a080h		;a431   ; el dibujo del borde de abajo
	add hl,bc			;a434   ; mas lo suyo
	ex de,hl			;a435   ; HL pasa a DE: mas lo suyo
	ld b,008h		;a436   ; 8 vueltas
repone_abajo_1:
	ld a,(de)			;a438   ; el borde de abajo
	call medio_byte		;a439   ; pinta medio byte
	inc de			;a43c   ; DE al byte siguiente, para la proxima
	call baja_cpc		;a43d   ; una linea mas abajo en la pantalla del Amstrad CPC
	djnz repone_abajo_1		;a440   ; repite desde 0xA438, 8 vueltas: el borde de abajo
	ret			;a442   ; fin de repone_abajo
escribe_texto:		; Escribe el texto de IX
	ld l,02ch		;a443   ; el margen de la izquierda
	ld h,010h		;a445   ; la primera linea
	ld (0a6bdh),hl		;a447   ; donde se escribe
letra_siguiente:		; Lee una letra; el espacio lo corta
	push ix		;a44a   ; guarda IX mientras llama a lee_teclado y tecla
	call lee_teclado		;a44c   ; lee el teclado
	ei			;a44f   ; vuelven las interrupciones, y con ellas la musica
	ld a,02fh		;a450   ; el espacio
	call tecla		;a452   ; Z si la tecla A no esta pulsada
	pop ix		;a455   ; IX otra vez: se ha pulsado el espacio: deja de escribir
	ret nz			;a457   ; se ha pulsado el espacio: deja de escribir
	ld a,(ix+000h)		;a458   ; lee la letra
	cp 01ah		;a45b   ; 0x1A: fin del texto
	jr z,letra_siguiente		;a45d   ; si: lee una letra
	inc ix		;a45f   ; IX al byte siguiente
	cp 00dh		;a461   ; 0x0D: linea nueva
	jr nz,espacio		;a463   ; no: el espacio
	ld hl,(0a6bdh)		;a465   ; donde se escribe
	call linea_nueva		;a468   ; baja una linea, y pasa la hoja si no caben mas
	jr letra_siguiente		;a46b   ; lee una letra
espacio:		; El espacio: avanza sin escribir
	cp 020h		;a46d   ; el espacio
	jr nz,cambio_de_hoja		;a46f   ; no: el 0x0A pasa la hoja
	ld a,00ah		;a471   ; diez puntos
	call avanza		;a473   ; avanza A puntos, con su espera
	jr letra_siguiente		;a476   ; lee una letra
cambio_de_hoja:		; El 0x0A pasa la hoja
	cp 00ah		;a478   ; 0x0A: pasa la hoja
	jr nz,dibuja_letra		;a47a   ; no: una letra
	call hoja_nueva		;a47c   ; espera, pasa la hoja y vuelve arriba
	jr letra_siguiente		;a47f   ; lee una letra
dibuja_letra:		; Una letra: rojo si es mayuscula
	ld c,a			;a481   ; en C
	and 060h		;a482   ; minuscula o mayuscula
	cp 040h		;a484   ; 0x40: mayuscula
	ld a,00fh		;a486   ; la instruccion rrca
	ld (0a4dfh),a		;a488   ; lo escribe dentro de la instruccion de 0xA4DE
	ld a,c			;a48b   ; la letra
	ld hl,0a6bfh		;a48c   ; la tabla de letras
	sub 020h		;a48f   ; desde el espacio
	add a,a			;a491   ; x 2: desde el espacio
	call hl_mas_a		;a492   ; HL + A, sin tocar otros registros: donde empieza cada letra
	ld e,(hl)			;a495   ; E, byte bajo de donde empieza cada letra
	inc hl			;a496   ; HL al byte siguiente de donde empieza cada letra
	ld d,(hl)			;a497   ; D, byte alto de donde empieza cada letra
	push de			;a498   ; DE pasa a IY
	pop iy		;a499   ; y ya esta en IY
trazo:		; Un punto de la letra, como lo haria la pluma
	ld bc,00258h		;a49b   ; la velocidad de la pluma
	call espera		;a49e   ; cuenta BC hasta cero
	ld a,(iy+000h)		;a4a1   ; lee el punto
	inc iy		;a4a4   ; IY al byte siguiente
	ld c,a			;a4a6   ; en C
	and 0f0h		;a4a7   ; la parte alta
	cp 0f0h		;a4a9   ; 0xF0: se acabo la letra
	jr nz,pon_punto		;a4ab   ; no: pone el punto en su sitio
	ld a,c			;a4ad   ; el ancho
	and 00fh		;a4ae   ; lo que avanza
	call avanza		;a4b0   ; avanza A puntos, con su espera
	jr letra_siguiente		;a4b3   ; lee una letra
pon_punto:		; Pone el punto en su sitio
	ld a,c			;a4b5   ; lo que va a la derecha
	and 00fh		;a4b6   ; solo eso
	ld hl,(0a6bdh)		;a4b8   ; donde se escribe
	add a,l			;a4bb   ; mas la columna
	ld l,a			;a4bc   ; la columna del punto
	push af			;a4bd   ; guarda A y banderas mientras llama a a_direccion
	ld a,c			;a4be   ; lo que va hacia abajo
	rlca			;a4bf   ; los bits altos, abajo: lo que va hacia abajo
	rlca			;a4c0   ; los bits altos, abajo: lo que va hacia abajo
	rlca			;a4c1   ; los bits altos, abajo: lo que va hacia abajo
	rlca			;a4c2   ; los bits altos, abajo: lo que va hacia abajo
	and 00fh		;a4c3   ; solo eso
	add a,h			;a4c5   ; mas la linea
	ld h,a			;a4c6   ; la linea del punto
	call a_direccion		;a4c7   ; de columna y linea a direccion
	pop af			;a4ca   ; A y banderas otra vez: la columna dentro del byte
	and 007h		;a4cb   ; la columna dentro del byte
	ld b,a			;a4cd   ; en B
	ld a,080h		;a4ce   ; el primer punto
	jr z,pinta_punto		;a4d0   ; si: pinta el punto
mascara_punto:		; El punto dentro del byte
	rrca			;a4d2   ; un punto a la derecha
	djnz mascara_punto		;a4d3   ; repite desde 0xA4D2, B vueltas: un punto a la derecha
pinta_punto:		; Pinta el punto
	ld c,a			;a4d5   ; el punto
	ld a,(hl)			;a4d6   ; lo que ya habia en ese byte
	or c			;a4d7   ; con lo que habia
	ld (hl),a			;a4d8   ; en la copia de 0x4000
	ex de,hl			;a4d9   ; HL pasa a DE: en la copia
	call vram_byte		;a4da   ; escribe A en la VRAM, en DE
	ex de,hl			;a4dd   ; HL pasa a DE: escribe A en la VRAM, en DE
	ld a,000h		;a4de   ; el numero se escribe aqui desde 0xA488: la instruccion rrca
	jr trazo		;a4e0   ; un punto de la letra, como lo haria la pluma
espera:		; Cuenta BC hasta cero
	nop			;a4e2   ; hueco
	dec bc			;a4e3   ; BC, una vuelta menos
	ld a,b			;a4e4   ; queda algo en BC?
	or c			;a4e5   ; cero si los dos bytes de BC lo son
	jr nz,espera		;a4e6   ; no: cuenta BC hasta cero
	ret			;a4e8   ; fin de espera

; ----------------------------------------------------------------------
; DATOS colores: El color que tapa y el de la hoja
;   0xa4e9..0xa4eb  (2 bytes)
DATA_colores:
	defb 011h,01ah	; a4e9

; ======================================================================
; CODIGO 0xa4eb..0xa5d5  (234 bytes)
; ======================================================================


color_en_blanco:		; Todo del color que tapa
	ld hl,0a4e9h		;a4eb   ; un color para todo
	jr llena_colores		;a4ee   ; llena los 6144 bytes de colores
color_de_hoja:		; Todo del color de la hoja
	ld hl,0a4eah		;a4f0   ; el color de la hoja
llena_colores:		; Llena los 6144 bytes de colores
	di			;a4f3   ; sin interrupciones mientras: los colores
	ld de,02000h		;a4f4   ; los colores
	ld a,e			;a4f7   ; byte bajo
	out (099h),a		;a4f8   ; al VDP
	ld a,d			;a4fa   ; byte alto
	and 03fh		;a4fb   ; 14 bits
	or 040h		;a4fd   ; para escribir
	out (099h),a		;a4ff   ; al VDP
	ex (sp),hl			;a501   ; tiempo muerto: el VDP no va mas deprisa
	ex (sp),hl			;a502   ; tiempo muerto: el VDP no va mas deprisa
	ld e,(hl)			;a503   ; el color
	ld bc,01800h		;a504   ; 5120 bytes: la zona de juego
un_byte_de_color:		; Uno a uno
	ld a,e			;a507   ; tinta y papel
	out (098h),a		;a508   ; a la VRAM
	dec bc			;a50a   ; BC, una vuelta menos
	ld a,b			;a50b   ; queda algo en BC?
	or c			;a50c   ; cero si los dos bytes de BC lo son
	jr nz,un_byte_de_color		;a50d   ; no: uno a uno
	ei			;a50f   ; vuelven las interrupciones, y con ellas la musica
	ret			;a510   ; fin de un_byte_de_color
avanza:		; Avanza A puntos, con su espera
	push af			;a511   ; guarda A y banderas mientras llama a espera
	ld bc,00bb8h		;a512   ; una pausa
	call espera		;a515   ; cuenta BC hasta cero
	pop af			;a518   ; A y banderas otra vez: donde se escribe
	ld hl,(0a6bdh)		;a519   ; donde se escribe
	add a,l			;a51c   ; mas lo que avanza
	ld l,a			;a51d   ; la columna nueva
	ld (0a6bdh),hl		;a51e   ; lo apunta
	ret			;a521   ; fin de avanza
linea_nueva:		; Baja una linea, y pasa la hoja si no caben mas
	ld bc,0ea60h		;a522   ; una pausa larga
	call espera		;a525   ; cuenta BC hasta cero
	ld a,010h		;a528   ; 16 lineas
	ld l,02ch		;a52a   ; el margen de la izquierda
	add a,h			;a52c   ; mas la linea
	ld h,a			;a52d   ; la nueva
	ld (0a6bdh),hl		;a52e   ; lo apunta
	cp 0a4h		;a531   ; 164: ya no caben mas
	ret c			;a533   ; aun cabe otra linea en la hoja
hoja_nueva:		; Espera, pasa la hoja y vuelve arriba
	ld hl,0102ch		;a534   ; linea 16, columna 44
	ld (0a6bdh),hl		;a537   ; lo apunta
	ld b,003h		;a53a   ; 3 vueltas
hoja_nueva_1:
	push bc			;a53c   ; guarda BC mientras llama a espera
	ld bc,00000h		;a53d   ; 65536 vueltas
	call espera		;a540   ; cuenta BC hasta cero
	pop bc			;a543   ; BC otra vez: la hoja se da la vuelta
	djnz hoja_nueva_1		;a544   ; repite desde 0xA53C, 3 vueltas: 65536 vueltas
	push ix		;a546   ; guarda IX mientras llama a pasa_pagina
	call pasa_pagina		;a548   ; la hoja se da la vuelta, de una esquina a la otra
	pop ix		;a54b   ; IX otra vez, como en 0xA546
	ret			;a54d   ; fin de hoja_nueva
medio_byte:		; Pinta medio byte: de una direccion de la pantalla del Amstrad CPC a la del MSX
	push af			;a54e   ; guarda A y banderas: el bucle lo gasta
	push hl			;a54f   ; guarda HL: el bucle lo gasta
	push bc			;a550   ; guarda BC: el bucle lo gasta
	push de			;a551   ; guarda DE: el bucle lo gasta
	ld c,a			;a552   ; el byte del dibujo
	rrca			;a553   ; la otra mitad del byte
	rrca			;a554   ; la otra mitad del byte
	rrca			;a555   ; la otra mitad del byte
	rrca			;a556   ; la otra mitad del byte
	or c			;a557   ; una mitad o la otra
	ld c,a			;a558   ; en C
	ld a,h			;a559   ; la direccion, byte alto
	rrca			;a55a   ; entre 8: la direccion, byte alto
	rrca			;a55b   ; entre 8: la direccion, byte alto
	rrca			;a55c   ; entre 8: la direccion, byte alto
	and 007h		;a55d   ; la linea dentro de la letra
	ld d,a			;a55f   ; en D
	ld e,000h		;a560   ; la letra, de momento
	bit 0,l		;a562   ; la mitad par o impar
	push af			;a564   ; guarda A y banderas: el bucle lo gasta
	ld a,h			;a565   ; la direccion, byte alto
	and 007h		;a566   ; sin la linea
	ld b,008h		;a568   ; 8 vueltas
medio_byte_1:
	sla l		;a56a   ; el bit que sigue de la direccion
	adc a,a			;a56c   ; divide entre 80, lo que ocupa una fila en el Amstrad
	cp 050h		;a56d   ; cabe?
	ccf			;a56f   ; el acarreo, del reves: ahora avisa de lo contrario
	jr nc,medio_byte_2		;a570   ; no: adelante, a 0xA575: un bit mas de la fila
	sub 050h		;a572   ; menos 80
	scf			;a574   ; acarreo: medio_byte dice que no
medio_byte_2:
	rl e		;a575   ; un bit mas de la fila
	djnz medio_byte_1		;a577   ; repite desde 0xA56A, 8 vueltas: el bit que sigue de la direccion
	sub 008h		;a579   ; la columna, ocho menos de margen
	srl a		;a57b   ; entre 2: la columna, ocho menos de margen
	and 01fh		;a57d   ; son 32
	add a,a			;a57f   ; x 8: son 32
	add a,a			;a580   ; x 8: son 32
	add a,a			;a581   ; x 8: son 32
	or d			;a582   ; con la linea
	ld l,a			;a583   ; byte bajo
	ld a,e			;a584   ; la fila
	and 01fh		;a585   ; 24 filas
	or 040h		;a587   ; en la copia de 0x4000
	ld h,a			;a589   ; byte alto
	di			;a58a   ; sin interrupciones mientras: el byte bajo
	ld a,l			;a58b   ; el byte bajo
	out (099h),a		;a58c   ; al VDP
	ld a,h			;a58e   ; el alto
	and 03fh		;a58f   ; 14 bits
	or 040h		;a591   ; para escribir
	out (099h),a		;a593   ; al VDP
	pop af			;a595   ; A y banderas otra vez: la mitad de la izquierda
	ld b,0f0h		;a596   ; la mitad de la izquierda
	jr z,medio_byte_3		;a598   ; si: adelante, a 0xA59C: que mitad
	ld b,00fh		;a59a   ; la de la derecha
medio_byte_3:
	ld a,b			;a59c   ; que mitad
	and c			;a59d   ; solo esa
	ld c,a			;a59e   ; en C
	ld a,b			;a59f   ; la otra
	cpl			;a5a0   ; lo contrario
	and (hl)			;a5a1   ; lo que habia
	or c			;a5a2   ; juntas
	ld (hl),a			;a5a3   ; en la copia de 0x4000
	out (098h),a		;a5a4   ; a la VRAM
	pop de			;a5a6   ; DE otra vez, como en 0xA551
	pop bc			;a5a7   ; BC otra vez, como en 0xA550
	pop hl			;a5a8   ; HL otra vez, como en 0xA54F
	pop af			;a5a9   ; A y banderas otra vez, como en 0xA54E
	ei			;a5aa   ; vuelven las interrupciones, y con ellas la musica
	ret			;a5ab   ; aqui hubo algo que quitaron
linea_de_abajo:		; Una linea mas abajo en la VRAM
	ld a,l			;a5ac   ; la linea dentro de la letra
	inc a			;a5ad   ; una mas
	ld l,a			;a5ae   ; es la nueva
	and 007h		;a5af   ; ocho por letra
	ret nz			;a5b1   ; no ha salido de la letra
	ld a,l			;a5b2   ; la letra de abajo
	sub 008h		;a5b3   ; ocho atras
	ld l,a			;a5b5   ; es la nueva
	inc h			;a5b6   ; 256 bytes mas
	ret			;a5b7   ; fin de linea_de_abajo
a_direccion:		; De columna y linea a direccion
	srl l		;a5b8   ; la columna entre 8: la letra
	srl l		;a5ba   ; la columna entre 8: la letra
	srl l		;a5bc   ; la columna entre 8: la letra
	push af			;a5be   ; guarda el ultimo bit
	sla l		;a5bf   ; x 8: donde empieza la letra
	sla l		;a5c1   ; x 8: donde empieza la letra
	sla l		;a5c3   ; x 8: donde empieza la letra
	ld a,h			;a5c5   ; la linea dentro de la letra
	and 007h		;a5c6   ; son ocho
	or l			;a5c8   ; con la columna
	ld l,a			;a5c9   ; el byte bajo
	ld a,h			;a5ca   ; la linea
	rrca			;a5cb   ; entre 8: la linea
	rrca			;a5cc   ; entre 8: la linea
	rrca			;a5cd   ; entre 8: la linea
	and 01fh		;a5ce   ; la fila
	or 040h		;a5d0   ; en la copia de 0x4000
	ld h,a			;a5d2   ; byte alto
	pop af			;a5d3   ; A y banderas otra vez, como en 0xA5BE
	ret			;a5d4   ; fin de a_direccion

; ----------------------------------------------------------------------
; DATOS teclas: Cada tecla: fila y bit
;   0xa5d5..0xa625  (80 bytes)
DATA_teclas:
	defb 045h,047h,046h,054h,051h,04eh,03fh,057h,044h,042h,052h,053h,050h,04ch,04dh,04bh	; a5d5  EGFTQN?WDBRSPLMK
	defb 043h,014h,03eh,00ch,04fh,030h,018h,031h,00dh,01dh,02ch,025h,01ch,024h,004h,028h	; a5e5  C.>.O0.1..,%.$.(
	defb 013h,02dh,02eh,01eh,006h,026h,010h,000h,016h,021h,019h,029h,020h,00eh,008h,040h	; a5f5  .-...&...!.) ..@
	defb 027h,02fh,022h,01fh,017h,012h,007h,00fh,02bh,023h,02ah,013h,002h,01ah,009h,001h	; a605  '/".....+#*.....
	defb 003h,01bh,03ah,00bh,03bh,00ah,033h,011h,035h,036h,037h,038h,039h,032h,034h,03dh	; a615  ..:.;.3.5678924=

; ======================================================================
; CODIGO 0xa625..0xa665  (64 bytes)
; ======================================================================


lee_teclado:		; Lee el teclado
	push bc			;a625   ; guarda BC mientras llama a llama_a_ranura
	push de			;a626   ; guarda DE mientras llama a llama_a_ranura
	push hl			;a627   ; guarda HL mientras llama a llama_a_ranura
	push af			;a628   ; guarda A y banderas mientras llama a llama_a_ranura
	push iy		;a629   ; guarda IY mientras llama a llama_a_ranura
	push ix		;a62b   ; guarda IX mientras llama a llama_a_ranura
	ld hl,0a665h		;a62d   ; la matriz de teclas
	ld de,0a66fh		;a630   ; las recien pulsadas
	ld bc,0000ah		;a633   ; diez filas
lee_teclado_1:
	push bc			;a636   ; guarda BC mientras llama a llama_a_ranura
	ld c,0feh		;a637   ; todas las filas
	ld a,b			;a639   ; la fila
	push de			;a63a   ; guarda DE mientras llama a llama_a_ranura
	push hl			;a63b   ; guarda HL mientras llama a llama_a_ranura
	push bc			;a63c   ; guarda BC mientras llama a llama_a_ranura
	ld ix,00141h		;a63d   ; BIOS: lee una fila
	ld iy,(0fcc0h)		;a641   ; BIOS: la ranura de la ROM
	call llama_a_ranura		;a645   ; llama a una rutina de otra ranura
	pop bc			;a648   ; BC otra vez: lo de ahora
	pop hl			;a649   ; HL otra vez: lo de ahora
	pop de			;a64a   ; DE otra vez: lo de ahora
	ld b,a			;a64b   ; lo de ahora
	or (hl)			;a64c   ; lo que estaba suelto antes
	ld (hl),b			;a64d   ; guarda lo de ahora
	cpl			;a64e   ; al reves: unos donde estaba suelta
	ld b,a			;a64f   ; en B
	ld a,(de)			;a650   ; las teclas recien pulsadas de esa fila
	and b			;a651   ; lo recien pulsado que siga
	or (hl)			;a652   ; y lo nuevo
	ld (de),a			;a653   ; las teclas recien pulsadas, al dia
	inc hl			;a654   ; HL al byte siguiente, para la proxima
	inc de			;a655   ; DE al byte siguiente, para la proxima
	pop bc			;a656   ; BC otra vez: la fila siguiente
	scf			;a657   ; acarreo: lee_teclado dice que no
	inc b			;a658   ; la fila siguiente
	dec c			;a659   ; una menos
	jr nz,lee_teclado_1		;a65a   ; no: atras, a 0xA636: todas las filas
	pop ix		;a65c   ; IX otra vez, como en 0xA62B
	pop iy		;a65e   ; IY otra vez, como en 0xA629
	pop af			;a660   ; A y banderas otra vez, como en 0xA628
	pop hl			;a661   ; HL otra vez, como en 0xA627
	pop de			;a662   ; DE otra vez, como en 0xA626
	pop bc			;a663   ; BC otra vez, como en 0xA625
	ret			;a664   ; fin de lee_teclado

; ----------------------------------------------------------------------
; DATOS teclado: El teclado, fila por fila
;   0xa665..0xa66f  (10 bytes)
DATA_teclado:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh	; a665  ..........

; ----------------------------------------------------------------------
; DATOS teclas_nuevas: Las teclas recien pulsadas
;   0xa66f..0xa689  (26 bytes)
DATA_teclas_nuevas:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0ffh,0d5h,0e5h,011h,06fh,0a6h,0cdh	; a66f  .............o..
	defb 094h,0a6h,0f5h,01ah,0b6h,012h,0f1h,0e1h,0d1h,0c9h	; a67f  ..........

; ======================================================================
; CODIGO 0xa689..0xa6b4  (43 bytes)
; ======================================================================


tecla:		; Z si la tecla A no esta pulsada
	push hl			;a689   ; guarda HL mientras llama a mira_en_matriz
	push de			;a68a   ; guarda DE mientras llama a mira_en_matriz
	ld de,0a665h		;a68b   ; el teclado, fila por fila
	call mira_en_matriz		;a68e   ; la fila y el bit de la tecla
	pop de			;a691   ; DE otra vez, como en 0xA68A
	pop hl			;a692   ; HL otra vez, como en 0xA689
	ret			;a693   ; fin de tecla
mira_en_matriz:		; La fila y el bit de la tecla
	push bc			;a694   ; guarda BC mientras llama a hl_mas_a
	ld hl,0a5d5h		;a695   ; cada tecla
	call hl_mas_a		;a698   ; HL + A, sin tocar otros registros: cada tecla
	ld a,(hl)			;a69b   ; lee cada tecla
	rrca			;a69c   ; entre 8: cada tecla
	rrca			;a69d   ; entre 8: cada tecla
	rrca			;a69e   ; entre 8: cada tecla
	and 00fh		;a69f   ; la fila
	add a,e			;a6a1   ; DE + A, sin tocar otros registros
	ld e,a			;a6a2   ; E, ya sumado
	adc a,d			;a6a3   ; el acarreo pasa a D
	sub e			;a6a4   ; sin contar E dos veces
	ld d,a			;a6a5   ; D, ya sumado: DE listo
	ld a,(hl)			;a6a6   ; lee cada tecla
	ld hl,0a6b4h		;a6a7   ; los ocho bits
	and 007h		;a6aa   ; el bit
	call hl_mas_a		;a6ac   ; HL + A, sin tocar otros registros: los ocho bits
	ld a,(de)			;a6af   ; la fila del teclado
	and (hl)			;a6b0   ; esta a cero?
	xor (hl)			;a6b1   ; al reves: no Z si se pulsa
	pop bc			;a6b2   ; BC otra vez, como en 0xA694
	ret			;a6b3   ; fin de mira_en_matriz

; ----------------------------------------------------------------------
; DATOS bits: Los ocho bits
;   0xa6b4..0xa6bd  (9 bytes)
DATA_bits:
	defb 001h,002h,004h,008h,010h,020h,040h,080h,000h	; a6b4  ..... @..

; ----------------------------------------------------------------------
; DATOS cursor: Donde se escribe: columna y linea
;   0xa6bd..0xa6bf  (2 bytes)
DATA_cursor:
	defb 000h,000h	; a6bd

; ----------------------------------------------------------------------
; DATOS tabla_de_letras: Donde empieza cada letra: cada una es una lista de
;   puntos, en el orden en que los hace la pluma
;   0xa6bf..0xa77a  (187 bytes)
DATA_tabla_de_letras:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a6bf  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0cbh,0ach,0d2h,0ach,0e3h,0ach,000h,000h	; a6cf  ................
	defb 000h,000h,0e8h,0ach,0feh,0ach,022h,0adh,000h,000h,000h,000h,000h,000h,042h,0adh	; a6df  ......".......B.
	defb 000h,000h,000h,000h,05dh,0adh,066h,0adh,000h,000h,000h,000h,000h,000h,000h,000h	; a6ef  ....].f.........
	defb 000h,000h,0ach,0adh,000h,000h,0fch,0adh,05ah,0aeh,0c1h,0aeh,000h,000h,00ch,0afh	; a6ff  ........Z.......
	defb 07bh,0afh,000h,000h,0d1h,0afh,000h,000h,00fh,0b0h,051h,0b0h,000h,000h,0c1h,0b0h	; a70f  {.........Q.....
	defb 02ch,0b1h,000h,000h,000h,000h,090h,0b1h,0f0h,0b1h,000h,000h,000h,000h,000h,000h	; a71f  ,...............
	defb 000h,000h,033h,0b2h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a72f  ..3.............
	defb 000h,000h,093h,0b2h,0bbh,0b2h,0eah,0b2h,008h,0b3h,037h,0b3h,057h,0b3h,07bh,0b3h	; a73f  ..........7.W.{.
	defb 0aah,0b3h,0d9h,0b3h,0f0h,0b3h,00eh,0b4h,032h,0b4h,04dh,0b4h,087h,0b4h,0adh,0b4h	; a74f  ........2.M.....
	defb 0d2h,0b4h,0fdh,0b4h,02bh,0b5h,047h,0b5h,063h,0b5h,087h,0b5h,0adh,0b5h,0d1h,0b5h	; a75f  ....+.G.c.......
	defb 0ffh,0b5h,01ch,0b6h,046h,0b6h,000h,000h,000h,000h,000h	; a76f  ....F......

; ======================================================================
; CODIGO 0xa77a..0xa819  (159 bytes)
; ======================================================================


direccion_cpc:		; De columna y linea a direccion de la pantalla del Amstrad CPC
	push de			;a77a   ; guarda DE, que lleva el dibujo
	srl l		;a77b   ; la columna entre 4: cuatro puntos por byte en el Amstrad
	srl l		;a77d   ; la columna entre 4: cuatro puntos por byte en el Amstrad
	ld a,l			;a77f   ; la columna
	ex af,af'			;a780   ; guarda A en el otro juego: la columna
	push af			;a781   ; guarda la columna
	ld a,h			;a782   ; la linea
	and 0f8h		;a783   ; la fila de letras
	ld l,a			;a785   ; en L
	ld a,h			;a786   ; la linea
	ld h,000h		;a787   ; 16 bits
	add hl,hl			;a789   ; x 2: 16 bits
	ld d,h			;a78a   ; fila x 8 y x 2
	ld e,l			;a78b   ; en DE
	add hl,hl			;a78c   ; x 4: en DE
	add hl,hl			;a78d   ; x 4: en DE
	add hl,de			;a78e   ; fila x 80
	and 007h		;a78f   ; la linea dentro de la letra
	add a,a			;a791   ; x 8: la linea dentro de la letra
	add a,a			;a792   ; x 8: la linea dentro de la letra
	add a,a			;a793   ; x 8: la linea dentro de la letra
	or h			;a794   ; con la fila
	or 0c0h		;a795   ; la pantalla del Amstrad: 0xC000
	ld h,a			;a797   ; byte alto
	pop af			;a798   ; A y banderas otra vez, como en 0xA781
	ex af,af'			;a799   ; recupera el A guardado
	add a,l			;a79a   ; HL + A, sin tocar otros registros
	ld l,a			;a79b   ; L, ya sumado
	adc a,h			;a79c   ; el acarreo pasa a H
	sub l			;a79d   ; sin contar L dos veces
	ld h,a			;a79e   ; H, ya sumado: HL listo
	ld de,00008h		;a79f   ; ocho mas: el margen
	add hl,de			;a7a2   ; la columna buena
	pop de			;a7a3   ; DE otra vez, como en 0xA77A
	ret			;a7a4   ; fin de direccion_cpc
baja_cpc:		; Una linea mas abajo en la pantalla del Amstrad CPC
	ld a,h			;a7a5   ; la linea siguiente
	add a,008h		;a7a6   ; 2048 bytes mas
	jr c,baja_cpc_1		;a7a8   ; si: adelante, a 0xA7AC: ya eran ocho: la fila siguiente
	ld h,a			;a7aa   ; es la nueva
	ret			;a7ab   ; fin de baja_cpc
baja_cpc_1:
	ld a,h			;a7ac   ; ya eran ocho: la fila siguiente
	and 0c7h		;a7ad   ; desde la primera linea
	ld h,a			;a7af   ; la nueva
	ld a,050h		;a7b0   ; 80 bytes por fila
	add a,l			;a7b2   ; mas lo que habia
	ld l,a			;a7b3   ; byte bajo
	ret nc			;a7b4   ; sin acarreo: el byte alto no cambia
	adc a,h			;a7b5   ; con el acarreo
	sub l			;a7b6   ; menos lo sumado
	ld h,a			;a7b7   ; byte alto
	ret			;a7b8   ; fin de baja_cpc
doblez:		; Dibuja la hoja doblandose: un triangulo de lado B
	sla b		;a7b9   ; cuatro lineas
	sla b		;a7bb   ; por paso
	call a_direccion		;a7bd   ; de columna y linea a direccion
	ld e,l			;a7c0   ; byte bajo
	ld d,h			;a7c1   ; byte alto
	ld c,080h		;a7c2   ; un punto
	jr nc,linea_del_doblez		;a7c4   ; no: una linea del triangulo
	ld c,0f8h		;a7c6   ; o cinco, si cae a la derecha
linea_del_doblez:		; Una linea del triangulo
	ld a,0ffh		;a7c8   ; blanco
	ld (de),a			;a7ca   ; en la copia de 0x4000
	call vram_byte		;a7cb   ; escribe A en la VRAM, en DE
	ld a,b			;a7ce   ; lo que queda
	cp 009h		;a7cf   ; las ultimas no llevan sombra
	jr nc,linea_del_doblez_2		;a7d1   ; no: adelante, a 0xA7E8: el borde del doblez
	push de			;a7d3   ; guarda DE mientras llama a vram_byte
	ld a,0ffh		;a7d4   ; blanco
linea_del_doblez_1:
	push hl			;a7d6   ; guarda HL mientras llama a vram_byte
	ld (de),a			;a7d7   ; en la copia de 0x4000
	call vram_byte		;a7d8   ; escribe A en la VRAM, en DE
	and a			;a7db   ; quita el acarreo antes de restar
	sbc hl,de		;a7dc   ; ha llegado al borde?
	push af			;a7de   ; guarda si ha llegado al borde
	ld a,008h		;a7df   ; la letra de al lado
	add a,e			;a7e1   ; en E
	ld e,a			;a7e2   ; en E
	pop af			;a7e3   ; A y banderas otra vez: el borde del doblez
	pop hl			;a7e4   ; HL otra vez: el borde del doblez
	jr nz,linea_del_doblez_1		;a7e5   ; no: atras, a 0xA7D6: en la copia
	pop de			;a7e7   ; DE otra vez: el borde del doblez
linea_del_doblez_2:
	ld (hl),c			;a7e8   ; el borde del doblez
	ex de,hl			;a7e9   ; HL pasa a DE: el borde del doblez
	ld a,c			;a7ea   ; el mismo
	call vram_byte		;a7eb   ; escribe A en la VRAM, en DE
	ex de,hl			;a7ee   ; HL pasa a DE: escribe A en la VRAM, en DE
	cp 0f1h		;a7ef   ; cinco puntos o mas?
	jr c,linea_del_doblez_3		;a7f1   ; si: adelante, a 0xA804: el borde se mete un punto
	ld a,l			;a7f3   ; la letra de al lado
	add a,008h		;a7f4   ; ocho mas
	ld l,a			;a7f6   ; en L
	ld a,00fh		;a7f7   ; lo que se sale
	and (hl)			;a7f9   ; solo lo que habia
	ld (hl),a			;a7fa   ; en la copia de 0x4000
	ex de,hl			;a7fb   ; HL pasa a DE: en la copia
	call vram_byte		;a7fc   ; escribe A en la VRAM, en DE
	ex de,hl			;a7ff   ; HL pasa a DE: escribe A en la VRAM, en DE
	ld a,l			;a800   ; de vuelta
	sub 008h		;a801   ; ocho menos
	ld l,a			;a803   ; en L
linea_del_doblez_3:
	sra c		;a804   ; el borde se mete un punto
	jr nc,linea_del_doblez_4		;a806   ; no: adelante, a 0xA80E: una linea mas abajo en la VRAM
	ld c,080h		;a808   ; 0x80: empieza letra
	ld a,l			;a80a   ; la de al lado
	add a,008h		;a80b   ; ocho mas
	ld l,a			;a80d   ; en L
linea_del_doblez_4:
	call linea_de_abajo		;a80e   ; una linea mas abajo en la VRAM
	ex de,hl			;a811   ; HL pasa a DE: una linea mas abajo en la VRAM
	call linea_de_abajo		;a812   ; una linea mas abajo en la VRAM
	ex de,hl			;a815   ; HL pasa a DE: una linea mas abajo en la VRAM
	djnz linea_del_doblez		;a816   ; repite desde 0xA7C8, B vueltas: blanco
	ret			;a818   ; fin de linea_del_doblez

; ----------------------------------------------------------------------
; DATOS huecos_2: Restos
;   0xa819..0xa81d  (4 bytes)
DATA_huecos_2:
	defb 0f0h,0e0h,0c0h,080h	; a819

; ----------------------------------------------------------------------
; DATOS psg_comun: Lo comun de los tres canales
;   0xa81d..0xa824  (7 bytes)
DATA_psg_comun:
	defb 000h,000h,001h,000h,000h,000h,000h	; a81d

; ----------------------------------------------------------------------
; DATOS canales: Los tres canales
;   0xa824..0xa86c  (72 bytes)
DATA_canales:
	defb 000h,008h,009h,036h,080h,000h,000h,000h,000h,000h,000h,000h,000h,001h,000h,000h	; a824  ...6............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,002h,009h,012h,036h,080h,000h,000h,000h	; a834  ...........6....
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a844  ................
	defb 004h,00ah,024h,036h,080h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a854  ..$6............
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; a864  ........

; ----------------------------------------------------------------------
; DATOS notas: El periodo de las doce notas
;   0xa86c..0xa884  (24 bytes)
DATA_notas:
	defb 0eeh,00eh,018h,00eh,04dh,00dh,08eh,00ch,0dah,00bh,02fh,00bh,08fh,00ah,0f7h,009h	; a86c  ....M...../.....
	defb 068h,009h,0e1h,008h,061h,008h,0e9h,007h	; a87c  h...a...

; ======================================================================
; CODIGO 0xa884..0xab41  (701 bytes)
; ======================================================================


empieza_musica:		; Empieza la partitura de 0x8000
	ld hl,08000h		;a884   ; la partitura
	ld ix,0a827h		;a887   ; el canal A
	di			;a88b   ; sin interrupciones mientras: suena, y empieza ahora
	ld (ix+00eh),005h		;a88c   ; suena, y empieza ahora
	ld (ix+000h),l		;a890   ; donde empieza
	ld (ix+001h),h		;a893   ; byte alto
	ld (ix+002h),001h		;a896   ; una vuelta: a leer
	ei			;a89a   ; vuelven las interrupciones, y con ellas la musica
	ret			;a89b   ; fin de empieza_musica
toca_musica:		; Los tres canales
	ld a,(0a835h)		;a89c   ; el estado del canal A
	push bc			;a89f   ; guarda BC, que lo usa quien se interrumpio
	ld c,a			;a8a0   ; en C
	ld a,(0a84dh)		;a8a1   ; el del B
	or c			;a8a4   ; juntos
	ld c,a			;a8a5   ; en C
	ld a,(0a865h)		;a8a6   ; el del C
	or c			;a8a9   ; juntos
	and 001h		;a8aa   ; suena alguno?
	jr nz,toca_musica_2		;a8ac   ; no: adelante, a 0xA8B0: la velocidad
toca_musica_1:
	pop bc			;a8ae   ; BC otra vez, como en 0xA89F
	ret			;a8af   ; fin de toca_musica
toca_musica_2:
	push hl			;a8b0   ; guarda HL mientras llama a canal y al_psg
	push de			;a8b1   ; guarda DE mientras llama a canal y al_psg
	push ix		;a8b2   ; guarda IX mientras llama a canal y al_psg
	ld a,006h		;a8b4   ; la velocidad
	ld (0a81fh),a		;a8b6   ; el volumen general y el ritmo
	ld a,03fh		;a8b9   ; los tres canales, cerrados
	ld (0a81dh),a		;a8bb   ; el mezclador
	ld ix,0a827h		;a8be   ; el canal A
	call canal		;a8c2   ; un paso del canal
	ld ix,0a83fh		;a8c5   ; el B
	call canal		;a8c9   ; un paso del canal
	ld ix,0a857h		;a8cc   ; el C
	call canal		;a8d0   ; un paso del canal
	ld ix,0a827h		;a8d3   ; el canal A
	call al_psg		;a8d7   ; lleva al PSG lo que haya cambiado del canal
	ld ix,0a83fh		;a8da   ; el canal B
	call al_psg		;a8de   ; lleva al PSG lo que haya cambiado del canal
	ld ix,0a857h		;a8e1   ; el canal C
	call al_psg		;a8e5   ; lleva al PSG lo que haya cambiado del canal
	ld hl,(0a81dh)		;a8e8   ; lo comun de los tres canales
	ld a,l			;a8eb   ; el que hay
	cp h			;a8ec   ; el que toca
	jr z,toca_musica_3		;a8ed   ; si: adelante, a 0xA8F8
	ld (0a81eh),a		;a8ef   ; guarda el mezclador que hay puesto
	ld c,a			;a8f2   ; en C
	ld a,007h		;a8f3   ; el mezclador
	call psg		;a8f5   ; escribe C en el registro A del PSG
toca_musica_3:
	pop ix		;a8f8   ; IX otra vez, como en 0xA8B2
	pop de			;a8fa   ; DE otra vez, como en 0xA8B1
	pop hl			;a8fb   ; HL otra vez, como en 0xA8B0
	jp toca_musica_1		;a8fc   ; atras, a 0xA8AE
al_psg:		; Lleva al PSG lo que haya cambiado del canal
	ld l,(ix+00eh)		;a8ff   ; estado del canal
	bit 0,l		;a902   ; el bit 0: el canal suena?
	ret z			;a904   ; el canal no suena
	bit 2,l		;a905   ; el bit 2: callado
	ret nz			;a907   ; el canal esta callado
	bit 7,l		;a908   ; el bit 7: silencio
	ret nz			;a90a   ; es un silencio
	bit 6,l		;a90b   ; el bit 6: ha cambiado el tono
	jr z,al_psg_1		;a90d   ; si: adelante, a 0xA922: el bit 5: ha cambiado el volumen
	ld c,(ix+003h)		;a90f   ; periodo
	ld a,(ix-003h)		;a912   ; su registro de periodo
	call psg		;a915   ; escribe C en el registro A del PSG
	ld c,(ix+004h)		;a918   ; periodo, byte alto
	ld a,(ix-003h)		;a91b   ; su registro de periodo
	inc a			;a91e   ; el registro que sigue: byte alto
	call psg		;a91f   ; escribe C en el registro A del PSG
al_psg_1:
	bit 5,l		;a922   ; el bit 5: ha cambiado el volumen
	jr z,al_psg_3		;a924   ; si: adelante, a 0xA958: solo el tono
	bit 4,l		;a926   ; el bit 4: usa la envolvente del PSG
	jr nz,al_psg_2		;a928   ; no: adelante, a 0xA935: envolvente, byte bajo
	ld a,(ix-002h)		;a92a   ; su registro de volumen
	ld c,(ix+007h)		;a92d   ; volumen
	call psg		;a930   ; escribe C en el registro A del PSG
	jr al_psg_3		;a933   ; adelante, a 0xA958: solo el tono
al_psg_2:
	ld a,(0a820h)		;a935   ; envolvente, byte bajo
	ld c,a			;a938   ; en C
	ld a,00bh		;a939   ; el registro 11
	call psg		;a93b   ; escribe C en el registro A del PSG
	ld a,(0a821h)		;a93e   ; envolvente, byte alto
	ld c,a			;a941   ; en C
	ld a,00ch		;a942   ; el registro 12
	call psg		;a944   ; escribe C en el registro A del PSG
	ld a,(0a822h)		;a947   ; forma de la envolvente
	ld c,a			;a94a   ; en C
	ld a,00dh		;a94b   ; el registro 13
	call psg		;a94d   ; escribe C en el registro A del PSG
	ld a,(ix-002h)		;a950   ; su registro de volumen
	ld c,010h		;a953   ; 16: que mande la envolvente
	call psg		;a955   ; escribe C en el registro A del PSG
al_psg_3:
	ld a,007h		;a958   ; solo el tono
	bit 1,l		;a95a   ; el bit 1: lleva ruido
	jr z,al_psg_4		;a95c   ; si: adelante, a 0xA96F: su mascara en el mezclador
	ld a,03fh		;a95e   ; tono y ruido
	bit 3,l		;a960   ; el bit 3: ruido nuevo
	jr z,al_psg_4		;a962   ; si: adelante, a 0xA96F: su mascara en el mezclador
	ld a,(0a823h)		;a964   ; el ruido
	ld c,a			;a967   ; en C
	ld a,006h		;a968   ; el registro 6
	call psg		;a96a   ; escribe C en el registro A del PSG
	ld a,03fh		;a96d   ; tono y ruido
al_psg_4:
	and (ix-001h)		;a96f   ; su mascara en el mezclador
	ld c,a			;a972   ; en C
	ld a,(0a81dh)		;a973   ; lo comun de los tres canales
	xor c			;a976   ; los abre
	ld (0a81dh),a		;a977   ; lo comun de los tres canales
	ret			;a97a   ; fin de al_psg
canal:		; Un paso del canal: nota nueva o envolventes
	ld a,(ix+00eh)		;a97b   ; estado del canal
	bit 0,a		;a97e   ; el bit 0: el canal suena?
	ret z			;a980   ; el canal no suena
	and 087h		;a981   ; quita las marcas de cambio
	ld (ix+00eh),a		;a983   ; estado del canal
	dec (ix+002h)		;a986   ; lo que queda de nota
	jp nz,envolventes		;a989   ; no: las dos envolventes
	ld (ix+00eh),001h		;a98c   ; estado del canal
	ld e,(ix+000h)		;a990   ; por donde va la partitura
	ld d,(ix+001h)		;a993   ; la partitura, byte alto
orden_de_musica:		; Mira si lo que viene es una orden
	ld b,006h		;a996   ; 6 vueltas
	ld hl,0ab41h		;a998   ; las seis ordenes de las partituras
orden_de_musica_1:
	ld a,(de)			;a99b   ; lo que viene en la partitura
	cp (hl)			;a99c   ; es esta orden?
	jr nz,orden_de_musica_2		;a99d   ; no: adelante, a 0xA9B0: 0xFF: fin de la partitura
	inc hl			;a99f   ; HL al byte siguiente de las seis ordenes de las partituras
	ld a,(hl)			;a9a0   ; lee las seis ordenes de las partituras
	inc hl			;a9a1   ; HL al byte siguiente: byte alto
	ld h,(hl)			;a9a2   ; byte alto
	ld l,a			;a9a3   ; en HL
	ld bc,orden_de_musica		;a9a4   ; al acabar, vuelve a leer
	push bc			;a9a7   ; guarda BC: se saca mas adelante, en otra parte
	ex de,hl			;a9a8   ; HL pasa a DE: al acabar, vuelve a leer
	inc hl			;a9a9   ; HL al byte siguiente, que es el que toca
	ld c,(hl)			;a9aa   ; C, byte bajo de la direccion leida
	inc hl			;a9ab   ; HL al byte siguiente, que es el que toca
	ld b,(hl)			;a9ac   ; B, byte alto: a la rutina de la orden
	inc hl			;a9ad   ; HL al byte siguiente, para la proxima
	ex de,hl			;a9ae   ; HL pasa a DE, y al reves
	jp (hl)			;a9af   ; a la rutina de la orden
orden_de_musica_2:
	inc hl			;a9b0   ; HL al byte siguiente, para la proxima
	inc hl			;a9b1   ; HL al byte siguiente, para la proxima
	inc hl			;a9b2   ; HL al byte siguiente, para la proxima
	djnz orden_de_musica_1		;a9b3   ; repite desde 0xA99B, 6 vueltas: lo que viene en la partitura
	cp 0ffh		;a9b5   ; 0xFF: fin de la partitura
	jr nz,nota		;a9b7   ; no: una nota
	ld (ix+00eh),000h		;a9b9   ; estado del canal
	ret			;a9bd   ; fin de orden_de_musica
nota:		; Una nota: tono, octava y lo que dura
	ex de,hl			;a9be   ; HL pasa a DE, y al reves
	ld b,001h		;a9bf   ; las envolventes, desde el principio
	ld (ix+011h),b		;a9c1   ; espera de la de tono
	ld (ix+008h),b		;a9c4   ; tramo de la de tono
	ld (ix+012h),b		;a9c7   ; espera de la de volumen
	ld (ix+00dh),b		;a9ca   ; tramo de la de volumen
	dec b			;a9cd   ; B a cero
	ld (ix+00ch),b		;a9ce   ; por donde va la de volumen
	ld (ix+009h),b		;a9d1   ; por donde va la de tono
	ld c,(hl)			;a9d4   ; tono y octava
	inc hl			;a9d5   ; HL al byte siguiente: lo que dura la nota
	ld a,(hl)			;a9d6   ; lo que dura la nota
	inc hl			;a9d7   ; HL al byte siguiente, para la proxima
	ld (ix+002h),a		;a9d8   ; lo que queda de nota
	bit 7,c		;a9db   ; el bit 7: con ruido
	jr z,pon_tono		;a9dd   ; si: el periodo de la nota
	ld a,(hl)			;a9df   ; el tono del ruido
	ld (0a823h),a		;a9e0   ; guarda el ruido
	set 1,(ix+00eh)		;a9e3   ; pone el bit 1: estado del canal
	set 3,(ix+00eh)		;a9e7   ; pone el bit 3: estado del canal
	inc hl			;a9eb   ; HL al byte siguiente, para la proxima
pon_tono:		; El periodo de la nota
	ld (ix+007h),000h		;a9ec   ; volumen
	ld (ix+000h),l		;a9f0   ; por donde va la partitura
	ld (ix+001h),h		;a9f3   ; la partitura, byte alto
	set 7,(ix+00eh)		;a9f6   ; pone el bit 7: estado del canal
	ld a,c			;a9fa   ; el tono y la octava
	and 00fh		;a9fb   ; el tono
	cp 00fh		;a9fd   ; 15: silencio
	ret z			;a9ff   ; un silencio: no hay tono que poner
	res 7,(ix+00eh)		;aa00   ; quita el bit 7: estado del canal
	add a,a			;aa04   ; x 2: el tono
	ld hl,0a86ch		;aa05   ; el periodo de las doce notas
	call hl_mas_a		;aa08   ; HL + A, sin tocar otros registros: el periodo de las doce notas
	ld e,(hl)			;aa0b   ; E, byte bajo de el periodo de las doce notas
	inc hl			;aa0c   ; HL al byte siguiente de el periodo de las doce notas
	ld d,(hl)			;aa0d   ; D, byte alto de el periodo de las doce notas
	ld a,c			;aa0e   ; la octava
	rrca			;aa0f   ; entre 16: la octava
	rrca			;aa10   ; entre 16: la octava
	rrca			;aa11   ; entre 16: la octava
	rrca			;aa12   ; entre 16: la octava
	and 007h		;aa13   ; solo eso
	ex de,hl			;aa15   ; HL pasa a DE: el periodo de las doce notas
	call baja_octavas		;aa16   ; divide el periodo entre dos por cada octava
	ld (ix+003h),l		;aa19   ; periodo
	ld (ix+004h),h		;aa1c   ; periodo, byte alto
envolventes:		; Las dos envolventes
	bit 7,(ix+00eh)		;aa1f   ; mira el bit 7: estado del canal
	ret nz			;aa23   ; es un silencio: sin envolventes
	bit 2,(ix+00eh)		;aa24   ; mira el bit 2: estado del canal
	ret nz			;aa28   ; el canal esta callado: sin envolventes
	ld a,(0a8b5h)		;aa29   ; la velocidad de la musica
	push af			;aa2c   ; guarda A y banderas mientras llama a envolvente_volumen
envolventes_1:
	push af			;aa2d   ; guarda A y banderas mientras llama a envolvente_volumen
	call envolvente_volumen		;aa2e   ; un paso de la envolvente de volumen
	pop af			;aa31   ; A y banderas otra vez: tantas veces como el ritmo
	dec a			;aa32   ; tantas veces como el ritmo
	jr nz,envolventes_1		;aa33   ; no: atras, a 0xAA2D: un paso de la envolvente de volumen
	pop af			;aa35   ; A y banderas otra vez: un paso de la envolvente de tono
envolventes_2:
	push af			;aa36   ; guarda A y banderas mientras llama a envolvente_tono
	call envolvente_tono		;aa37   ; un paso de la envolvente de tono
	pop af			;aa3a   ; A y banderas otra vez: y otras tantas
	dec a			;aa3b   ; y otras tantas
	jr nz,envolventes_2		;aa3c   ; no: atras, a 0xAA36: un paso de la envolvente de tono
	ret			;aa3e   ; fin de envolventes
envolvente_tono:		; Un paso de la envolvente de tono
	dec (ix+011h)		;aa3f   ; espera de la de tono
	ret nz			;aa42   ; aun no toca mover el tono
	dec (ix+008h)		;aa43   ; tramo de la de tono
	call z,tramo_de_tono		;aa46   ; el tramo siguiente de la de tono
	ld a,(ix+00fh)		;aa49   ; ritmo de la de tono
	ld (ix+011h),a		;aa4c   ; espera de la de tono
	ld a,(ix+013h)		;aa4f   ; cuanto cambia el periodo
	ld d,000h		;aa52   ; con signo
	bit 7,a		;aa54   ; negativo?
	jr z,envolvente_tono_1		;aa56   ; si: adelante, a 0xAA59: periodo
	dec d			;aa58   ; negativo
envolvente_tono_1:
	ld l,(ix+003h)		;aa59   ; periodo
	ld h,(ix+004h)		;aa5c   ; periodo, byte alto
	ld e,a			;aa5f   ; en DE
	add hl,de			;aa60   ; el periodo, mas eso
	ld (ix+003h),l		;aa61   ; periodo
	ld (ix+004h),h		;aa64   ; periodo, byte alto
	set 6,(ix+00eh)		;aa67   ; pone el bit 6: estado del canal
	ret			;aa6b   ; fin de envolvente_tono
tramo_de_tono:		; El tramo siguiente de la de tono
	ld a,(ix+009h)		;aa6c   ; por donde va la de tono
	ld l,(ix+005h)		;aa6f   ; envolvente de tono
	ld h,(ix+006h)		;aa72   ; envolvente de tono, byte alto
	call hl_mas_a		;aa75   ; HL + A, sin tocar otros registros
	ld a,(hl)			;aa78   ; cuantas veces, o una marca
	cp 07fh		;aa79   ; 0x7F: se queda asi
	jr nz,tramo_de_tono_1		;aa7b   ; no: adelante, a 0xAA8D: 0x80: vuelve a empezar
	ld a,0ffh		;aa7d   ; 255 vueltas
	ld (ix+011h),a		;aa7f   ; espera de la de tono
	ld (ix+00fh),a		;aa82   ; ritmo de la de tono
	ld (ix+008h),a		;aa85   ; tramo de la de tono
	ld (ix+013h),000h		;aa88   ; cuanto cambia el periodo
	ret			;aa8c   ; fin de tramo_de_tono
tramo_de_tono_1:
	cp 080h		;aa8d   ; 0x80: vuelve a empezar
	jr nz,tramo_de_tono_2		;aa8f   ; no: adelante, a 0xAA97: tramo de la de tono
	xor a			;aa91   ; A a cero, para por donde va la de tono
	ld (ix+009h),a		;aa92   ; por donde va la de tono
	jr tramo_de_tono		;aa95   ; el tramo siguiente de la de tono
tramo_de_tono_2:
	ld (ix+008h),a		;aa97   ; tramo de la de tono
	inc hl			;aa9a   ; HL al byte siguiente: cuanto sube o baja el periodo
	ld a,(hl)			;aa9b   ; cuanto sube o baja el periodo
	ld (ix+013h),a		;aa9c   ; cuanto cambia el periodo
	inc hl			;aa9f   ; HL al byte siguiente: cada cuantas interrupciones
	ld a,(hl)			;aaa0   ; cada cuantas interrupciones
	ld (ix+00fh),a		;aaa1   ; ritmo de la de tono
	ld (ix+011h),a		;aaa4   ; espera de la de tono
	ld a,(ix+009h)		;aaa7   ; por donde va la de tono
	add a,003h		;aaaa   ; tres bytes por tramo
	ld (ix+009h),a		;aaac   ; por donde va la de tono
	ret			;aaaf   ; fin de tramo_de_tono
envolvente_volumen:		; Un paso de la envolvente de volumen
	dec (ix+012h)		;aab0   ; espera de la de volumen
	ret nz			;aab3   ; aun no toca mover el volumen
	dec (ix+00dh)		;aab4   ; tramo de la de volumen
	call z,tramo_de_volumen		;aab7   ; el tramo siguiente de la de volumen
	set 5,(ix+00eh)		;aaba   ; pone el bit 5: estado del canal
	ld a,(ix+010h)		;aabe   ; ritmo de la de volumen
	ld (ix+012h),a		;aac1   ; espera de la de volumen
	bit 4,(ix+00eh)		;aac4   ; mira el bit 4: estado del canal
	ret nz			;aac8   ; el volumen lo lleva la envolvente del PSG
	ld a,(ix+007h)		;aac9   ; volumen
	add a,(ix+014h)		;aacc   ; cuanto cambia el volumen
	and 00fh		;aacf   ; entre 0 y 15
	ld (ix+007h),a		;aad1   ; volumen
	ld c,a			;aad4   ; en C
	ret			;aad5   ; fin de envolvente_volumen
tramo_de_volumen:		; El tramo siguiente de la de volumen
	ld a,(ix+00ch)		;aad6   ; por donde va la de volumen
	ld l,(ix+00ah)		;aad9   ; envolvente de volumen
	ld h,(ix+00bh)		;aadc   ; envolvente de volumen, byte alto
	call hl_mas_a		;aadf   ; HL + A, sin tocar otros registros
	ld a,(hl)			;aae2   ; cuantas veces, o una marca
	cp 07fh		;aae3   ; 0x7F: se queda asi
	jr nz,tramo_de_volumen_1		;aae5   ; no: adelante, a 0xAAF7: 0x80: vuelve a empezar
	ld a,0ffh		;aae7   ; 255 vueltas
	ld (ix+012h),a		;aae9   ; espera de la de volumen
	ld (ix+010h),a		;aaec   ; ritmo de la de volumen
	ld (ix+00dh),a		;aaef   ; tramo de la de volumen
	ld (ix+014h),000h		;aaf2   ; cuanto cambia el volumen
	ret			;aaf6   ; fin de tramo_de_volumen
tramo_de_volumen_1:
	cp 080h		;aaf7   ; 0x80: vuelve a empezar
	jr nz,tramo_de_volumen_2		;aaf9   ; no: adelante, a 0xAB01: el bit 7: usa la envolvente del PSG
	xor a			;aafb   ; A a cero, para por donde va la de volumen
	ld (ix+00ch),a		;aafc   ; por donde va la de volumen
	jr tramo_de_volumen		;aaff   ; el tramo siguiente de la de volumen
tramo_de_volumen_2:
	bit 7,a		;ab01   ; el bit 7: usa la envolvente del PSG
	jr z,tramo_de_volumen_3		;ab03   ; si: adelante, a 0xAB28: tramo de la de volumen
	and 00fh		;ab05   ; la forma
	ld (0a822h),a		;ab07   ; guarda forma de la envolvente
	inc hl			;ab0a   ; HL al byte siguiente: el periodo de la envolvente, byte bajo
	ld a,(hl)			;ab0b   ; el periodo de la envolvente, byte bajo
	ld (0a820h),a		;ab0c   ; guarda envolvente, byte bajo
	inc hl			;ab0f   ; HL al byte siguiente: el periodo de la envolvente, byte alto
	ld a,(hl)			;ab10   ; el periodo de la envolvente, byte alto
	ld (0a821h),a		;ab11   ; guarda envolvente, byte alto
	inc hl			;ab14   ; HL al byte siguiente: cuanto dura
	ld a,(hl)			;ab15   ; cuanto dura
	ld (ix+012h),a		;ab16   ; espera de la de volumen
	ld (ix+00dh),001h		;ab19   ; tramo de la de volumen
	set 4,(ix+00eh)		;ab1d   ; pone el bit 4: estado del canal
	ld a,(ix+00ch)		;ab21   ; por donde va la de volumen
	add a,004h		;ab24   ; cuatro bytes de estos
	jr tramo_de_volumen_4		;ab26   ; adelante, a 0xAB3D: por donde va la de volumen
tramo_de_volumen_3:
	ld (ix+00dh),a		;ab28   ; tramo de la de volumen
	inc hl			;ab2b   ; HL al byte siguiente: cuanto sube o baja el volumen
	ld a,(hl)			;ab2c   ; cuanto sube o baja el volumen
	ld (ix+014h),a		;ab2d   ; cuanto cambia el volumen
	inc hl			;ab30   ; HL al byte siguiente: cada cuantas interrupciones
	ld a,(hl)			;ab31   ; cada cuantas interrupciones
	ld (ix+010h),a		;ab32   ; ritmo de la de volumen
	ld (ix+012h),a		;ab35   ; espera de la de volumen
	ld a,(ix+00ch)		;ab38   ; por donde va la de volumen
	add a,003h		;ab3b   ; tres bytes por tramo
tramo_de_volumen_4:
	ld (ix+00ch),a		;ab3d   ; por donde va la de volumen
	ret			;ab40   ; fin de tramo_de_volumen

; ----------------------------------------------------------------------
; DATOS ordenes_de_musica: Las seis ordenes de las partituras
;   0xab41..0xab53  (18 bytes)
DATA_ordenes_de_musica:
	defb 0feh,056h,0abh,0fdh,065h,0abh,0fbh,074h,0abh,0fch,082h,0abh,0fah,07bh,0abh,0f9h	; ab41  .V..e..t.....{..
	defb 053h,0abh	; ab51

; ======================================================================
; CODIGO 0xab53..0xaccb  (376 bytes)
; ======================================================================


m_salta:		; Orden 0xF9: la partitura sigue en otro sitio
	ld d,b			;ab53   ; la partitura, byte alto
	ld e,c			;ab54   ; byte bajo
	ret			;ab55   ; fin de m_salta
m_canal_b:		; Orden 0xFE: empieza otra partitura en el canal B
	ld (0a83fh),bc		;ab56   ; donde empieza la del canal B
	ld a,005h		;ab5a   ; suena, y empieza ahora
	ld (0a84dh),a		;ab5c   ; su estado
	ld a,001h		;ab5f   ; una vuelta: a leer
	ld (0a841h),a		;ab61   ; lo que queda de nota
	ret			;ab64   ; fin de m_canal_b
m_canal_c:		; Orden 0xFD: empieza otra partitura en el canal C
	ld (0a857h),bc		;ab65   ; donde empieza la del canal C
	ld a,005h		;ab69   ; suena, y empieza ahora
	ld (0a865h),a		;ab6b   ; guarda estado del canal C
	ld a,001h		;ab6e   ; una vuelta: a leer
	ld (0a859h),a		;ab70   ; guarda lo que queda de nota en el canal C
	ret			;ab73   ; fin de m_canal_c
m_env_tono:		; Orden 0xFB: cambia la envolvente de tono
	ld (ix+005h),c		;ab74   ; envolvente de tono
	ld (ix+006h),b		;ab77   ; envolvente de tono, byte alto
	ret			;ab7a   ; fin de m_env_tono
m_env_volumen:		; Orden 0xFA: cambia la envolvente de volumen
	ld (ix+00ah),c		;ab7b   ; envolvente de volumen
	ld (ix+00bh),b		;ab7e   ; envolvente de volumen, byte alto
	ret			;ab81   ; fin de m_env_volumen
m_nada:		; Orden 0xFC: nada
	ret			;ab82   ; esta orden no hace nada
hl_mas_a:		; HL + A
	add a,l			;ab83   ; HL + A, sin tocar otros registros
	ld l,a			;ab84   ; L, ya sumado
	adc a,h			;ab85   ; el acarreo pasa a H
	sub l			;ab86   ; sin contar L dos veces
	ld h,a			;ab87   ; H, ya sumado: HL listo
	ret			;ab88   ; esta orden no hace nada
psg:		; Escribe C en el registro A del PSG
	ld b,c			;ab89   ; el valor
	push bc			;ab8a   ; guarda BC, que saldra en A y banderas
	out (0a0h),a		;ab8b   ; elige el registro del PSG
	pop af			;ab8d   ; A y banderas, con lo que habia en BC
	out (0a1h),a		;ab8e   ; su valor
	ret			;ab90   ; fin de psg
baja_octavas:		; Divide el periodo entre dos por cada octava
	and a			;ab91   ; mira si A es cero
	ret z			;ab92   ; octava 0: tal como viene de la tabla
	dec a			;ab93   ; la octava 1 es la de la tabla
	ret z			;ab94   ; octava 1: tal como viene de la tabla
baja_octavas_1:
	srl h		;ab95   ; el periodo entre 2: una octava mas aguda
	rr l		;ab97   ; y la parte baja
	dec a			;ab99   ; una octava menos
	jr nz,baja_octavas_1		;ab9a   ; no: atras, a 0xAB95: el periodo entre 2: una octava mas aguda
	ret			;ab9c   ; fin de baja_octavas
calla:		; Los tres canales, callados
	ld a,084h		;ab9d   ; 0x84: callado
	ld (0a835h),a		;ab9f   ; el canal A
	ld (0a84dh),a		;aba2   ; el B
	ld (0a865h),a		;aba5   ; el C
	ld c,03fh		;aba8   ; los tres canales, cerrados
	ld a,007h		;abaa   ; el mezclador
	jp psg		;abac   ; escribe C en el registro A del PSG
interrupcion:		; La interrupcion: llama a la de la BIOS
	di			;abaf   ; sin interrupciones: va a usar la pila o el VDP
	push af			;abb0   ; guarda A y banderas mientras llama a llama_a_ranura
	push bc			;abb1   ; guarda BC mientras llama a llama_a_ranura
	push hl			;abb2   ; guarda HL mientras llama a llama_a_ranura
	push de			;abb3   ; guarda DE mientras llama a llama_a_ranura
	push ix		;abb4   ; guarda IX mientras llama a llama_a_ranura
	push iy		;abb6   ; guarda IY mientras llama a llama_a_ranura
	ex af,af'			;abb8   ; guarda A en el otro juego
	push af			;abb9   ; guarda A y banderas mientras llama a llama_a_ranura
	exx			;abba   ; cambia al otro juego de registros: la interrupcion
	push bc			;abbb   ; guarda BC mientras llama a llama_a_ranura
	push hl			;abbc   ; guarda HL mientras llama a llama_a_ranura
	push de			;abbd   ; guarda DE mientras llama a llama_a_ranura
	ld ix,00038h		;abbe   ; la interrupcion
	ld iy,(0fcc0h)		;abc2   ; BIOS: la ranura de la ROM
	call llama_a_ranura		;abc6   ; llama a una rutina de otra ranura
	pop de			;abc9   ; DE otra vez, como en 0xABBD
	pop hl			;abca   ; HL otra vez, como en 0xABBC
	pop bc			;abcb   ; BC otra vez, como en 0xABBB
	exx			;abcc   ; vuelve a los de antes
	pop af			;abcd   ; A y banderas otra vez, como en 0xABB9
	ex af,af'			;abce   ; recupera el A guardado
	pop iy		;abcf   ; IY otra vez, como en 0xABB6
	pop ix		;abd1   ; IX otra vez, como en 0xABB4
	pop de			;abd3   ; DE otra vez, como en 0xABB3
	pop hl			;abd4   ; HL otra vez, como en 0xABB2
	pop bc			;abd5   ; BC otra vez, como en 0xABB1
	pop af			;abd6   ; A y banderas otra vez, como en 0xABB0
	ret			;abd7   ; fin de interrupcion
llama_a_ranura:		; Llama a una rutina de otra ranura
	exx			;abd8   ; cambia al otro juego de registros
	ex af,af'			;abd9   ; guarda A en el otro juego
	push iy		;abda   ; IY pasa a A y banderas
	pop af			;abdc   ; y ya esta en A y banderas
	push ix		;abdd   ; IX pasa a HL
	pop hl			;abdf   ; y ya esta en HL
	call mascaras_de_ranura		;abe0   ; prepara las mascaras de la ranura
	jp m,ranura_ampliada		;abe3   ; salta: la ranura es ampliada
	in a,(0a8h)		;abe6   ; las ranuras de las cuatro paginas
	push af			;abe8   ; guarda A y banderas: se saca mas adelante, en otra parte
	and c			;abe9   ; sin esa pagina
	or b			;abea   ; con la suya
	exx			;abeb   ; vuelve a los de antes
	jp 0f38ch		;abec   ; BIOS CLPRIM - Routine that calls a routine in a primary slot | BIOS: cambia, llama y vuelve
mascaras_de_ranura:		; Prepara las mascaras de la ranura
	di			;abef   ; sin interrupciones mientras: la ranura
	push af			;abf0   ; guarda la ranura
	ld a,h			;abf1   ; la direccion
	rlca			;abf2   ; los bits altos, abajo: la direccion
	rlca			;abf3   ; los bits altos, abajo: la direccion
	and 003h		;abf4   ; la pagina
	ld e,a			;abf6   ; en E
	ld a,0c0h		;abf7   ; la mascara de la pagina
mascaras_de_ranura_1:
	rlca			;abf9   ; la mascara, a la pagina siguiente
	rlca			;abfa   ; la mascara, a la pagina siguiente
	dec e			;abfb   ; una pagina menos
	jp p,mascaras_de_ranura_1		;abfc   ; hasta la pagina que toca
	ld e,a			;abff   ; la mascara
	cpl			;ac00   ; lo contrario
	ld c,a			;ac01   ; en C
	pop af			;ac02   ; A y banderas otra vez: la ranura
	push af			;ac03   ; guarda A y banderas: el bucle lo gasta
	and 003h		;ac04   ; la ranura
	inc a			;ac06   ; una mas
	ld b,a			;ac07   ; en B
	ld a,0abh		;ac08   ; para sumar de 0x55 en 0x55
mascaras_de_ranura_2:
	add a,055h		;ac0a   ; la ranura, repetida en las cuatro paginas
	djnz mascaras_de_ranura_2		;ac0c   ; repite desde 0xAC0A, B vueltas: la ranura
	ld d,a			;ac0e   ; se guarda
	and e			;ac0f   ; solo en la suya
	ld b,a			;ac10   ; en B
	pop af			;ac11   ; A y banderas otra vez, como en 0xAC03
	and a			;ac12   ; sale sin acarreo, y con Z si A es cero
	ret			;ac13   ; sale con Z si A es cero, y sin acarreo de mascaras_de_ranura
ranura_ampliada:		; La ranura es ampliada
	push af			;ac14   ; guarda la ranura
	and 003h		;ac15   ; es la ranura 0?
	jr nz,ranura_ampliada_1		;ac17   ; no: adelante, a 0xAC1F: pone la subranura
	ld a,h			;ac19   ; la direccion
	and 0c0h		;ac1a   ; es la pagina 0?
	jp z,a_la_pagina_0		;ac1c   ; si: llamada a la pagina 0 de una ranura ampliada
ranura_ampliada_1:
	pop af			;ac1f   ; A y banderas otra vez: pone la subranura
	call pon_subranura		;ac20   ; pone la subranura
	push af			;ac23   ; A y banderas pasa a IY
	pop iy		;ac24   ; y ya esta en IY
	push hl			;ac26   ; guarda HL, que saldra en DE
	push bc			;ac27   ; guarda BC mientras llama a llama_a_ranura
	ld c,a			;ac28   ; la ranura
	ld b,000h		;ac29   ; en BC
	ld a,l			;ac2b   ; lo que habia
	and h			;ac2c   ; sin esta pagina
	or d			;ac2d   ; con la nueva
	ld hl,0fcc5h		;ac2e   ; BIOS: lo que hay en cada subranura
	add hl,bc			;ac31   ; la de esta
	ld (hl),a			;ac32   ; lo guarda en BIOS: lo que hay en cada subranura
	push hl			;ac33   ; guarda HL mientras llama a llama_a_ranura
	ex af,af'			;ac34   ; guarda A en el otro juego: llama a una rutina de otra ranura
	exx			;ac35   ; cambia al otro juego de registros: llama a una rutina de otra ranura
	call llama_a_ranura		;ac36   ; llama a una rutina de otra ranura
	exx			;ac39   ; vuelve a los de antes
	ex af,af'			;ac3a   ; recupera el A guardado
	pop hl			;ac3b   ; HL otra vez: estaban puestas las interrupciones
	pop bc			;ac3c   ; BC otra vez: estaban puestas las interrupciones
	pop de			;ac3d   ; DE, con lo que habia en HL
	ld a,i		;ac3e   ; estaban puestas las interrupciones?
	push af			;ac40   ; guarda si habia interrupciones
	ld a,b			;ac41   ; lo que habia de ranuras
	and 03fh		;ac42   ; sin la pagina 3
	or c			;ac44   ; con la de la ampliada
	di			;ac45   ; sin interrupciones mientras: las ranuras de las cuatro paginas
	out (0a8h),a		;ac46   ; las ranuras de las cuatro paginas
	ld a,e			;ac48   ; la subranura de antes
	ld (0ffffh),a		;ac49   ; la deja como estaba
	ld a,b			;ac4c   ; las ranuras de antes
	out (0a8h),a		;ac4d   ; las ranuras de las cuatro paginas
	ld (hl),e			;ac4f   ; y lo apunta
	pop af			;ac50   ; A y banderas otra vez: no las habia: vuelve sin ellas
	jp po,ranura_ampliada_2		;ac51   ; no las habia: vuelve sin ellas
	ei			;ac54   ; vuelven las interrupciones, y con ellas la musica
ranura_ampliada_2:
	ex af,af'			;ac55   ; guarda A en el otro juego
	exx			;ac56   ; cambia al otro juego de registros
	ret			;ac57   ; fin de ranura_ampliada
pon_subranura:		; Pone la subranura
	push af			;ac58   ; guarda la ranura
	ld a,d			;ac59   ; la ranura
	and 0c0h		;ac5a   ; solo la de la pagina 3
	ld c,a			;ac5c   ; en C
	pop af			;ac5d   ; A y banderas otra vez: la ranura
	push af			;ac5e   ; guarda la ranura
	ld d,a			;ac5f   ; la ranura entera
	in a,(0a8h)		;ac60   ; las ranuras de las cuatro paginas
	ld b,a			;ac62   ; en B
	and 03fh		;ac63   ; sin la pagina 3
	or c			;ac65   ; con esta
	out (0a8h),a		;ac66   ; las ranuras de las cuatro paginas
	ld a,d			;ac68   ; la ranura entera
	rrca			;ac69   ; los bits bajos, arriba: la ranura entera
	rrca			;ac6a   ; los bits bajos, arriba: la ranura entera
	and 003h		;ac6b   ; la subranura
	ld d,a			;ac6d   ; en D
	ld a,0abh		;ac6e   ; para sumar de 0x55 en 0x55
pon_subranura_1:
	add a,055h		;ac70   ; repetida en las cuatro paginas
	dec d			;ac72   ; una menos
	jp p,pon_subranura_1		;ac73   ; hasta la subranura que toca
	and e			;ac76   ; solo en la suya
	ld d,a			;ac77   ; en D
	ld a,e			;ac78   ; la mascara
	cpl			;ac79   ; la mascara, al reves: las paginas que no se tocan
	ld h,a			;ac7a   ; en H
	ld a,(0ffffh)		;ac7b   ; las subranuras que hay
	cpl			;ac7e   ; se leen del reves
	ld l,a			;ac7f   ; en L
	and h			;ac80   ; sin esta pagina
	or d			;ac81   ; con la nueva
	ld (0ffffh),a		;ac82   ; puesta
	ld a,b			;ac85   ; las ranuras de antes
	out (0a8h),a		;ac86   ; las ranuras de las cuatro paginas
	pop af			;ac88   ; A y banderas otra vez: la ranura
	and 003h		;ac89   ; la ranura
	ret			;ac8b   ; fin de pon_subranura
a_la_pagina_0:		; Llamada a la pagina 0 de una ranura ampliada
	pop af			;ac8c   ; saca A y banderas, que se guardo antes de llegar aqui
	ld d,0fch		;ac8d   ; la mascara de la pagina 0
	and 00ch		;ac8f   ; la subranura
	rrca			;ac91   ; los bits bajos, arriba: la subranura
	rrca			;ac92   ; los bits bajos, arriba: la subranura
	ld h,a			;ac93   ; en H
	in a,(0a8h)		;ac94   ; las ranuras de las cuatro paginas
	ld b,a			;ac96   ; en B
	and 03fh		;ac97   ; sin la pagina 3
	out (0a8h),a		;ac99   ; las ranuras de las cuatro paginas
	ld a,(0ffffh)		;ac9b   ; las subranuras que hay
	cpl			;ac9e   ; se leen del reves
	ld c,a			;ac9f   ; en C
	and d			;aca0   ; sin la pagina 0
	or h			;aca1   ; con la nueva
	ld e,a			;aca2   ; en E
	ld (0ffffh),a		;aca3   ; puesta
	ld a,b			;aca6   ; las ranuras
	and d			;aca7   ; sin la pagina 0
	out (0a8h),a		;aca8   ; las ranuras de las cuatro paginas
	ld a,b			;acaa   ; lo de antes
	ld (0ffc5h),a		;acab   ; BIOS: por si salta desde ahi
	push bc			;acae   ; guarda BC mientras llama a la BIOS
	exx			;acaf   ; cambia al otro juego de registros: BIOS: cambia, llama y vuelve
	ex af,af'			;acb0   ; guarda A en el otro juego: BIOS: cambia, llama y vuelve
	call 0f398h		;acb1   ; BIOS: cambia, llama y vuelve
	di			;acb4   ; sin interrupciones mientras: lo de antes
	ex af,af'			;acb5   ; recupera el A guardado: lo de antes
	exx			;acb6   ; vuelve a los de antes: lo de antes
	pop bc			;acb7   ; BC otra vez: lo de antes
	ld a,b			;acb8   ; lo de antes
	and 03fh		;acb9   ; sin la pagina 3
	out (0a8h),a		;acbb   ; las ranuras de las cuatro paginas
	ld a,c			;acbd   ; la subranura de antes
	ld (0ffffh),a		;acbe   ; puesta
	ld a,b			;acc1   ; las ranuras de antes
	out (0a8h),a		;acc2   ; las ranuras de las cuatro paginas
	ld a,c			;acc4   ; la subranura de antes
	ld (0fcc5h),a		;acc5   ; y apuntada
	ex af,af'			;acc8   ; guarda A en el otro juego
	exx			;acc9   ; cambia al otro juego de registros
	ret			;acca   ; fin de a_la_pagina_0

; ----------------------------------------------------------------------
; DATOS trazos: Los trazos de las letras: cada byte, un punto; 0xF0 a 0xFF,
;   fin de la letra y lo que avanza
;   0xaccb..0xb66b  (2464 bytes)
DATA_trazos:
	defb 0a2h,0a3h,0b2h,0b3h,0c3h,0d2h,0f4h,070h,080h,091h,081h,082h,092h,093h,083h,073h	; accb  .......p.......s
	defb 074h,084h,075h,085h,086h,086h,097h,0f8h,0a2h,0a3h,0b2h,0b3h,0f4h,060h,051h,042h	; acdb  t.u..........`QB
	defb 033h,043h,053h,052h,063h,062h,073h,072h,083h,082h,093h,092h,0a3h,0a2h,0b3h,0b2h	; aceb  3CSRcbsr........
	defb 0c3h,0b4h,0f5h,060h,050h,041h,032h,033h,034h,035h,044h,045h,046h,056h,055h,065h	; acfb  ...`PA2345DEFVUe
	defb 064h,074h,073h,083h,082h,092h,091h,0a1h,0a0h,0b0h,0c0h,0b1h,0b2h,0b3h,0c3h,0b4h	; ad0b  dts.............
	defb 0c4h,0b5h,0a6h,0b5h,0a6h,097h,0f8h,050h,041h,032h,033h,034h,043h,044h,045h,046h	; ad1b  .......PA234CDEF
	defb 037h,046h,055h,064h,073h,072h,073h,074h,085h,096h,095h,0a6h,0a5h,0b5h,0c4h,0c3h	; ad2b  7FUdsrst........
	defb 0b3h,0c2h,0b2h,0b1h,0a0h,090h,0f8h,050h,041h,032h,033h,034h,043h,044h,045h,046h	; ad3b  .......PA234CDEF
	defb 037h,046h,055h,064h,073h,082h,083h,092h,093h,0a2h,0a3h,0b2h,0b3h,0c3h,0b4h,081h	; ad4b  7FUds...........
	defb 084h,0f8h,072h,073h,082h,083h,0a2h,0a3h,0b2h,0b3h,0f4h,072h,073h,082h,083h,0a2h	; ad5b  ..rs.......rs...
	defb 0a3h,0b2h,0b3h,0c3h,0d2h,0f4h,050h,041h,052h,051h,062h,061h,072h,071h,082h,081h	; ad6b  ......PARQbarq..
	defb 092h,091h,0a2h,0a1h,0b2h,0b1h,0c1h,0c0h,0d0h,063h,054h,045h,056h,055h,066h,065h	; ad7b  .........cTEVUfe
	defb 076h,075h,086h,085h,096h,095h,0a6h,0a5h,0b6h,0b5h,0c5h,0c4h,0d4h,067h,058h,049h	; ad8b  vu...........gXI
	defb 05ah,059h,06ah,069h,07ah,079h,08ah,089h,09ah,099h,0aah,0a9h,0bah,0b9h,0c9h,0c8h	; ad9b  ZYjizy..........
	defb 0f0h,022h,013h,004h,005h,006h,015h,014h,025h,016h,017h,027h,026h,035h,036h,037h	; adab  ."......%..'&567
	defb 038h,047h,048h,057h,058h,059h,068h,079h,069h,078h,07ah,08ah,089h,099h,09ah,09bh	; adbb  8GHWXYhyixz.....
	defb 0aah,0abh,0bah,0bbh,0bch,0cbh,0dbh,0cch,0ddh,0dch,060h,051h,042h,043h,044h,054h	; adcb  ..........`QBCDT
	defb 053h,052h,063h,064h,073h,082h,092h,0a1h,0b1h,0c0h,0d0h,0c1h,0d1h,0d2h,0c2h,0d3h	; addb  SRcds...........
	defb 0c4h,083h,093h,084h,094h,085h,095h,086h,096h,087h,097h,088h,098h,065h,066h,067h	; adeb  .............efg
	defb 0feh,003h,012h,021h,022h,032h,031h,040h,041h,042h,052h,051h,050h,060h,061h,062h	; adfb  ...!"21@ABRQP`ab
	defb 072h,071h,070h,080h,081h,082h,083h,093h,092h,091h,090h,0a1h,0a2h,0b1h,0c2h,0b2h	; ae0b  rqp.............
	defb 0a3h,0b3h,0c3h,0d4h,0c4h,0b4h,0a4h,0a5h,0b5h,0c5h,0d5h,0d6h,0c6h,0b6h,0b7h,0c7h	; ae1b  ................
	defb 0d7h,0d8h,0c8h,0b8h,0b9h,0c9h,0d9h,0cah,0bah,0bbh,0cbh,0bch,0adh,024h,025h,026h	; ae2b  .............$%&
	defb 016h,017h,007h,008h,018h,019h,009h,01ah,01bh,00ch,035h,036h,045h,046h,055h,056h	; ae3b  ..........56EFUV
	defb 066h,065h,075h,076h,085h,028h,038h,048h,058h,068h,078h,088h,098h,0a8h,0feh,000h	; ae4b  feuv.(8HXhx.....
	defb 010h,011h,021h,012h,022h,013h,023h,033h,034h,024h,014h,015h,025h,035h,036h,026h	; ae5b  ..!.".#34$..%56&
	defb 016h,017h,027h,037h,038h,028h,018h,019h,029h,039h,049h,04ah,03ah,02ah,02bh,03bh	; ae6b  ..'78(..)9IJ:*+;
	defb 03ch,04ch,04bh,05ah,05bh,05ch,06ch,06bh,06ah,07ah,07bh,07ch,08ch,08bh,08ah,09ah	; ae7b  <LKZ[\lkjz{|....
	defb 09bh,09ch,0ach,0abh,0aah,0bbh,0bah,0c9h,0d8h,0c8h,0c7h,0d7h,0d6h,0c6h,0b6h,0b5h	; ae8b  ................
	defb 0c5h,0c4h,0b4h,0b3h,0c3h,0c2h,0b2h,0c1h,0d0h,042h,052h,053h,063h,062h,072h,073h	; ae9b  .........BRScbrs
	defb 083h,082h,093h,092h,0a3h,0a5h,095h,085h,075h,065h,055h,045h,066h,067h,068h,069h	; aeab  ........ueUEfghi
	defb 089h,088h,087h,086h,071h,0feh,020h,011h,002h,003h,004h,013h,014h,015h,024h,034h	; aebb  ....q. .......$4
	defb 033h,043h,042h,052h,053h,063h,062h,073h,072h,083h,082h,092h,0a2h,0b1h,0c0h,0a4h	; aecb  3CBRScbsr.......
	defb 095h,086h,085h,076h,075h,066h,065h,056h,055h,046h,045h,036h,027h,018h,009h,00ah	; aedb  ...vufeVUFE6'...
	defb 019h,01ah,01bh,02bh,02ah,03ah,0d2h,0c3h,0c4h,0b4h,0b5h,0c5h,0b6h,0c6h,0b7h,0c7h	; aeeb  ...+*:..........
	defb 0d7h,0c8h,0b9h,0bah,0abh,060h,071h,074h,077h,067h,068h,058h,059h,069h,06ah,05bh	; aefb  .....`qtwghXYij[
	defb 0feh,080h,091h,092h,093h,083h,084h,085h,076h,077h,068h,078h,069h,079h,07ah,06ah	; af0b  ........vwhxiyzj
	defb 06bh,06ch,07bh,08ah,08bh,09ah,09bh,0aah,0abh,0bah,0bbh,0cah,0cbh,0dah,0dbh,0eah	; af1b  kl{.............
	defb 0ebh,0dch,0c9h,0d8h,0d7h,0e7h,0e6h,0d6h,0e5h,0d5h,0c5h,0d4h,0e4h,0d3h,0c4h,0c3h	; af2b  ................
	defb 0c2h,0c1h,0b2h,0b3h,0b4h,0a4h,0a3h,0a2h,092h,093h,094h,083h,082h,072h,073h,074h	; af3b  .............rst
	defb 064h,063h,062h,052h,053h,054h,044h,043h,042h,032h,033h,034h,010h,021h,022h,023h	; af4b  dcbRSTDCB234.!"#
	defb 024h,015h,016h,007h,017h,008h,018h,009h,019h,028h,029h,01ah,02ah,039h,03ah,02bh	; af5b  $........().*9:+
	defb 01ch,026h,036h,046h,056h,066h,076h,086h,096h,0a6h,0b6h,0c6h,0d6h,0d8h,0c8h,0feh	; af6b  .&6FVfv.........
	defb 000h,011h,012h,013h,004h,005h,006h,007h,016h,015h,014h,024h,025h,026h,036h,035h	; af7b  ...........$%&65
	defb 034h,044h,045h,046h,056h,055h,054h,064h,065h,066h,076h,075h,074h,084h,085h,086h	; af8b  4DEFVUTdefvut...
	defb 096h,095h,094h,0a4h,0a5h,0a6h,0b5h,0c4h,0b4h,0c3h,0b3h,0b2h,0a2h,0a1h,0b0h,022h	; af9b  ..............."
	defb 023h,032h,042h,052h,062h,072h,082h,092h,097h,088h,079h,06ah,05ah,04ah,03ah,057h	; afab  #2BRbr....yjZJ:W
	defb 048h,039h,049h,04ah,03bh,05ah,059h,069h,06ah,07ah,089h,08ah,099h,09ah,0a9h,0aah	; afbb  H9IJ;ZYijz......
	defb 0b9h,0cah,0bah,0bbh,0ach,0feh,03ah,02bh,02ah,01bh,01ah,00ah,009h,019h,018h,027h	; afcb  ......:+*......'
	defb 036h,047h,037h,046h,057h,056h,067h,066h,077h,076h,087h,086h,097h,096h,0a7h,0a6h	; afdb  6G7FWVgfwv......
	defb 0b6h,0c5h,0d4h,0d3h,0c3h,0d2h,0c2h,0c1h,0b1h,0b0h,0a0h,0a1h,0b2h,0a1h,091h,090h	; afeb  ................
	defb 080h,081h,071h,062h,0b4h,0a4h,094h,084h,074h,064h,054h,044h,034h,025h,016h,007h	; affb  ..qb....tdTD4%..
	defb 055h,085h,051h,0fch,010h,001h,002h,003h,014h,013h,023h,022h,032h,033h,044h,045h	; b00b  U.Q.......#"23DE
	defb 046h,047h,048h,039h,02ah,029h,01ah,019h,009h,008h,018h,017h,026h,036h,035h,054h	; b01b  FGH9*)......&65T
	defb 055h,056h,066h,065h,064h,074h,075h,076h,086h,085h,084h,094h,095h,096h,0a5h,0a4h	; b02b  UVfedtuv........
	defb 0b3h,0c2h,0b4h,0b5h,0b6h,0c6h,0b7h,0c7h,0b8h,0c8h,0b9h,0c9h,0bah,0bbh,0ach,0a8h	; b03b  ................
	defb 098h,088h,078h,068h,058h,0feh,0b0h,0b1h,0a2h,0a1h,092h,091h,082h,081h,072h,071h	; b04b  ..xhX.........rq
	defb 062h,061h,052h,051h,042h,041h,031h,032h,021h,020h,021h,022h,013h,004h,005h,014h	; b05b  baRQBA12! !"....
	defb 024h,034h,044h,054h,064h,074h,084h,094h,0a4h,0b4h,0c3h,0d2h,0d1h,0d0h,015h,016h	; b06b  $4DTdt..........
	defb 025h,026h,027h,036h,037h,046h,047h,056h,057h,066h,067h,076h,077h,086h,087h,096h	; b07b  %&'67FGVWfgvw...
	defb 097h,0a6h,0a7h,0b7h,0b6h,0c6h,0d6h,0d5h,0c7h,0d6h,018h,009h,00ah,01ah,019h,029h	; b08b  ...............)
	defb 039h,049h,059h,069h,079h,089h,099h,0a9h,0b9h,0c9h,01bh,02ah,02bh,02ch,03bh,03ch	; b09b  9IYiy......*+,;<
	defb 04bh,04ch,05bh,05ch,06bh,06ch,07bh,07ch,08bh,08ch,09bh,09ch,0abh,0ach,0bch,0bbh	; b0ab  KL[\kl{|........
	defb 0cbh,0dah,06ah,065h,064h,0feh,012h,022h,021h,032h,031h,030h,040h,041h,042h,052h	; b0bb  ..jed.."!210@ABR
	defb 051h,050h,060h,061h,062h,072h,071h,070h,080h,081h,082h,092h,091h,090h,0a1h,0a2h	; b0cb  QP`abrqp........
	defb 0b2h,0b3h,0c3h,0c4h,0b4h,0c5h,0d6h,0c6h,0c7h,0b7h,0b8h,0b9h,0a8h,0a9h,0aah,0abh	; b0db  ................
	defb 09bh,09ah,099h,098h,088h,089h,08ah,08bh,07bh,07ah,079h,078h,068h,069h,06ah,06bh	; b0eb  ........{zyxhijk
	defb 05bh,05ah,059h,058h,048h,048h,049h,04ah,04bh,03bh,03ah,039h,038h,029h,028h,018h	; b0fb  [ZYXHHIJK;:98)(.
	defb 027h,017h,007h,006h,016h,026h,015h,005h,004h,014h,013h,003h,013h,036h,035h,045h	; b10b  '....&.......65E
	defb 046h,056h,055h,056h,066h,065h,075h,076h,086h,085h,095h,096h,0a5h,0a4h,057h,087h	; b11b  FVUVfeuv......W.
	defb 0fch,003h,004h,014h,013h,012h,022h,023h,024h,034h,033h,032h,042h,043h,044h,054h	; b12b  ......"#$432BCDT
	defb 053h,052h,062h,063h,064h,074h,073h,072h,082h,083h,084h,094h,093h,092h,0a2h,0a3h	; b13b  SRbcdtsr........
	defb 0a4h,0b4h,0b3h,0b2h,0c2h,0c3h,0c4h,0d3h,0d2h,0d1h,0c0h,010h,021h,025h,016h,026h	; b14b  ............!%.&
	defb 027h,017h,007h,008h,018h,009h,019h,01ah,01bh,01ch,00dh,02bh,02ah,029h,039h,03ah	; b15b  '..........+*)9:
	defb 03bh,04bh,04ah,049h,059h,05ah,05bh,06bh,06ah,069h,079h,07ah,07bh,089h,078h,088h	; b16b  ;KJIYZ[kjiyz{.x.
	defb 098h,097h,087h,077h,076h,086h,075h,065h,061h,070h,037h,047h,057h,067h,077h,0a7h	; b17b  ...wv.ueap7GWgw.
	defb 0b7h,0c7h,0d6h,048h,0feh,0d0h,0c1h,0b2h,0c2h,0b3h,0c3h,0b4h,0c4h,0b5h,0c5h,0d6h	; b18b  ...H............
	defb 0c6h,0c7h,0d7h,0d8h,0c8h,0d9h,0c9h,0cah,0bah,0bbh,0ach,0abh,0aah,09ah,09bh,09ch	; b19b  ................
	defb 09dh,08ch,08bh,08ah,07bh,07ah,069h,079h,078h,068h,067h,077h,076h,066h,065h,075h	; b1ab  ....{ziyxhgwvfeu
	defb 064h,074h,073h,063h,062h,051h,052h,053h,042h,043h,033h,024h,025h,015h,006h,016h	; b1bb  dtscbQRSBC3$%...
	defb 026h,027h,017h,007h,008h,018h,028h,038h,049h,039h,029h,019h,01ah,02ah,03ah,02bh	; b1cb  &'....(8I9)..*:+
	defb 01ch,00dh,058h,085h,094h,0a3h,060h,070h,071h,081h,082h,092h,093h,094h,095h,096h	; b1db  ..X...`pq.......
	defb 097h,098h,0a9h,0b9h,0feh,020h,011h,002h,012h,003h,013h,004h,014h,005h,015h,025h	; b1eb  ..... .........%
	defb 026h,016h,006h,007h,017h,027h,028h,018h,008h,019h,029h,01ah,02ah,02bh,01bh,01ch	; b1fb  &....'(...).*+..
	defb 00dh,034h,043h,044h,053h,054h,063h,064h,073h,074h,083h,084h,093h,094h,0a3h,0a4h	; b20b  .4CDSTcdst......
	defb 0b3h,0b4h,0c4h,0b5h,0c5h,0d5h,0d6h,0c6h,0c7h,0d7h,0c8h,0b8h,0b9h,0a9h,09ah,0a7h	; b21b  ................
	defb 097h,087h,077h,067h,057h,047h,037h,0feh,020h,011h,002h,003h,014h,013h,012h,022h	; b22b  ..wgWG7. ......"
	defb 023h,024h,034h,033h,032h,042h,043h,044h,054h,053h,052h,062h,063h,064h,074h,075h	; b23b  #$432BCDTSRbcdtu
	defb 076h,077h,078h,079h,068h,069h,06ah,05ah,059h,058h,048h,049h,04ah,03ah,039h,038h	; b24b  vwxyhijZYXHIJ:98
	defb 028h,029h,02ah,01bh,02ah,019h,018h,008h,007h,016h,027h,026h,036h,047h,046h,056h	; b25b  ()*.*.....'&6GFV
	defb 066h,076h,086h,085h,094h,093h,0a2h,0a3h,0a4h,0b4h,0b3h,0b2h,0c2h,0c3h,0c4h,0d4h	; b26b  fv..............
	defb 0d5h,0c5h,0c6h,0b7h,0a8h,099h,09ah,0abh,0aah,0bbh,0bah,0cbh,0cah,0d9h,0c8h,0b7h	; b27b  ................
	defb 0a6h,095h,094h,093h,082h,081h,090h,0feh,040h,041h,051h,052h,043h,044h,054h,055h	; b28b  ........@AQRCDTU
	defb 046h,065h,064h,075h,074h,084h,085h,095h,094h,0a4h,0a5h,0b4h,0b5h,0b6h,0c5h,0b4h	; b29b  Fedut...........
	defb 0c3h,0c2h,0c1h,0b2h,0b1h,0b0h,0a1h,0a0h,091h,090h,081h,080h,071h,072h,083h,0f8h	; b2ab  ............qr..
	defb 001h,010h,011h,012h,021h,022h,032h,031h,041h,042h,052h,051h,061h,062h,072h,071h	; b2bb  ....!"21ABRQabrq
	defb 081h,082h,092h,091h,0a2h,0a1h,0b0h,0b1h,0b2h,0b3h,0c2h,0c3h,0c4h,0b5h,0b6h,0a5h	; b2cb  ................
	defb 0a6h,095h,096h,085h,086h,075h,076h,065h,066h,055h,056h,045h,044h,053h,0f8h,0b6h	; b2db  .....uvefUVEDS..
	defb 0b5h,0c4h,0c3h,0c2h,0b3h,0b2h,0b1h,0b0h,0a1h,0a2h,092h,091h,082h,081h,072h,071h	; b2eb  ..............rq
	defb 062h,061h,052h,051h,043h,044h,045h,054h,055h,056h,066h,065h,0f8h,050h,051h,060h	; b2fb  baRQCDETUVfe.PQ`
	defb 061h,070h,071h,080h,090h,081h,091h,0a0h,0a1h,0b0h,0b1h,0b2h,0c1h,0c2h,0c3h,0b4h	; b30b  apq.............
	defb 0b5h,0b6h,0a5h,0a4h,095h,094h,085h,084h,075h,074h,065h,064h,055h,054h,053h,044h	; b31b  ........utedUTSD
	defb 043h,042h,033h,032h,031h,022h,021h,020h,011h,010h,000h,0f7h,0a6h,0b5h,0c4h,0c3h	; b32b  CB321"! ........
	defb 0c2h,0b3h,0b2h,0b1h,0b0h,0a1h,0a2h,091h,092h,081h,082h,071h,072h,061h,062h,051h	; b33b  ...........qrabQ
	defb 052h,043h,044h,045h,054h,055h,056h,066h,065h,074h,083h,0f8h,0c2h,0b3h,0b2h,0b1h	; b34b  RCDETUVfet......
	defb 0a2h,0a1h,092h,091h,082h,081h,072h,071h,062h,061h,052h,051h,042h,041h,042h,031h	; b35b  ......rqbaRQBAB1
	defb 032h,021h,022h,011h,012h,003h,004h,014h,015h,016h,040h,041h,042h,043h,044h,0f7h	; b36b  2!".......@ABCD.
	defb 0b3h,0b2h,0b1h,0a2h,0a1h,0a0h,0a0h,0a0h,091h,090h,081h,080h,071h,070h,061h,060h	; b37b  ............qpa`
	defb 050h,051h,042h,043h,044h,053h,054h,055h,064h,056h,065h,074h,075h,084h,085h,094h	; b38b  PQBCDSTUdVetu...
	defb 095h,0a4h,0a5h,0b4h,0b5h,0c5h,0c4h,0d5h,0d4h,0e3h,0e2h,0d2h,0d1h,0d0h,0f7h,003h	; b39b  ................
	defb 002h,011h,010h,010h,021h,020h,031h,030h,041h,040h,051h,050h,061h,060h,071h,070h	; b3ab  ....! 10A@QPa`qp
	defb 081h,080h,091h,090h,0a1h,0a0h,0b0h,0b1h,0c1h,0b2h,062h,053h,044h,055h,054h,065h	; b3bb  ..........bSDUTe
	defb 064h,075h,074h,085h,084h,095h,094h,0a4h,0a5h,0b4h,0b5h,0c5h,0b6h,0f7h,050h,041h	; b3cb  dut...........PA
	defb 052h,051h,061h,062h,072h,071h,081h,082h,092h,091h,0a1h,0a2h,0b2h,0b1h,0c2h,0b3h	; b3db  RQabrq..........
	defb 021h,011h,021h,022h,0f5h,044h,053h,054h,055h,064h,065h,075h,074h,084h,085h,095h	; b3eb  !.!".DSTUdeut...
	defb 094h,0a4h,0a5h,0b5h,0b4h,0c4h,0c5h,0d5h,0d4h,0e4h,0e3h,0e2h,0d2h,0d1h,024h,014h	; b3fb  ..............$.
	defb 014h,025h,0f8h,040h,041h,042h,051h,052h,061h,062h,071h,072h,081h,082h,091h,092h	; b40b  .%.@ABQRabqr....
	defb 0a1h,0a2h,0b2h,0b1h,0c0h,0c1h,0c2h,057h,056h,065h,064h,074h,083h,094h,095h,0a5h	; b41b  .......WVedt....
	defb 0a6h,0b5h,0b6h,0c6h,0c7h,0b8h,0f9h,000h,011h,022h,021h,032h,031h,042h,041h,052h	; b42b  ........."!21BAR
	defb 051h,062h,061h,072h,071h,082h,081h,092h,091h,0a2h,0a1h,0b0h,0b1h,0b2h,0c2h,0c3h	; b43b  Qbarq...........
	defb 0b4h,0f5h,050h,041h,052h,051h,061h,062h,072h,071h,081h,082h,092h,091h,0a1h,0a2h	; b44b  ..PARQabrq......
	defb 0b2h,0b1h,0c2h,0b3h,063h,054h,045h,055h,056h,066h,065h,075h,076h,086h,085h,095h	; b45b  ....cTEUVfeuv...
	defb 096h,0a6h,0a5h,0b5h,0b6h,0c6h,0b7h,067h,058h,049h,05ah,059h,069h,06ah,07ah,079h	; b46b  .......gXIZYijzy
	defb 089h,08ah,09ah,099h,0a9h,0aah,0bah,0b9h,0cah,0bbh,0bbh,0fch,050h,041h,052h,051h	; b47b  ............PARQ
	defb 061h,062h,072h,071h,081h,082h,092h,091h,0a1h,0a2h,0b2h,0b1h,0c2h,0b3h,063h,054h	; b48b  abrq..........cT
	defb 045h,055h,056h,066h,065h,075h,076h,086h,085h,095h,096h,0a6h,0a5h,0b5h,0b6h,0c6h	; b49b  EUVfeuv.........
	defb 0b7h,0f8h,042h,043h,044h,053h,054h,055h,064h,065h,074h,075h,084h,085h,094h,095h	; b4ab  ..BCDSTUdetu....
	defb 0a5h,0a4h,0b5h,0b4h,0c3h,0c2h,0c1h,0b2h,0b1h,0b0h,0a1h,0a0h,091h,090h,081h,080h	; b4bb  ................
	defb 071h,070h,061h,060h,051h,050h,0f7h,0b3h,0a3h,0b4h,0a5h,0a6h,095h,096h,085h,086h	; b4cb  qpa`QP..........
	defb 075h,076h,065h,054h,055h,066h,056h,045h,044h,043h,052h,041h,040h,051h,062h,061h	; b4db  uveTUfVEDCRA@Qba
	defb 072h,071h,082h,081h,092h,091h,0a2h,0a1h,0b2h,0b1h,0c2h,0c1h,0d2h,0d1h,0e2h,0e1h	; b4eb  rq..............
	defb 0e0h,0f8h,0b3h,0b2h,0b1h,0a2h,0a1h,0a0h,091h,090h,081h,080h,071h,070h,061h,060h	; b4fb  ............qpa`
	defb 050h,051h,042h,043h,044h,053h,054h,055h,056h,065h,064h,075h,074h,085h,084h,095h	; b50b  PQBCDSTUVedut...
	defb 094h,0a5h,0a4h,0b5h,0b4h,0c5h,0c4h,0d5h,0d4h,0e5h,0e4h,0e3h,0e4h,0e5h,0e6h,0f7h	; b51b  ................
	defb 0b4h,0c3h,0c2h,0b1h,0b0h,0b2h,0a1h,0a2h,091h,092h,081h,082h,071h,072h,061h,062h	; b52b  ............qrab
	defb 051h,040h,041h,052h,043h,044h,045h,054h,055h,056h,065h,0f8h,047h,056h,055h,054h	; b53b  Q@ARCDETUVe.GVUT
	defb 044h,043h,052h,051h,061h,062h,072h,073h,074h,085h,086h,096h,095h,0a6h,0a5h,0b6h	; b54b  DCRQabrst.......
	defb 0b5h,0c4h,0c3h,0b3h,0b2h,0b1h,0c0h,0f8h,001h,012h,023h,022h,033h,032h,043h,042h	; b55b  ..........#"32CB
	defb 053h,052h,053h,062h,063h,072h,073h,082h,083h,092h,093h,0a2h,0a3h,0b2h,0b3h,0b1h	; b56b  SRSbcrs.........
	defb 0b2h,0b3h,0c3h,0c4h,0b5h,060h,051h,052h,053h,054h,045h,0f6h,050h,041h,052h,051h	; b57b  .....`QRSTE.PARQ
	defb 061h,062h,072h,071h,081h,082h,092h,091h,0a1h,0a2h,0b2h,0b1h,0c2h,0c3h,0b4h,054h	; b58b  abrq...........T
	defb 045h,056h,055h,065h,066h,076h,075h,085h,086h,096h,095h,0a5h,0a6h,0b6h,0b5h,0c6h	; b59b  EVUefvu.........
	defb 0b7h,0f8h,050h,041h,052h,051h,061h,062h,072h,071h,081h,082h,092h,091h,0a1h,0a2h	; b5ab  ..PARQabrq......
	defb 0b2h,0b1h,0c2h,0c3h,055h,056h,046h,057h,066h,065h,075h,076h,086h,085h,095h,096h	; b5bb  ....UVFWfeuv....
	defb 0a5h,0a6h,0b5h,0b4h,0c4h,0f8h,050h,041h,052h,051h,061h,062h,072h,071h,081h,082h	; b5cb  ......PARQabrq..
	defb 092h,091h,0a1h,0a2h,0b2h,0b1h,0c2h,0b3h,063h,054h,045h,055h,056h,066h,065h,075h	; b5db  ........cTEUVfeu
	defb 076h,086h,085h,095h,096h,0a6h,0a5h,0b5h,0b6h,0c6h,0b7h,020h,021h,022h,032h,033h	; b5eb  v.......... !"23
	defb 034h,035h,026h,0f8h,040h,041h,052h,053h,062h,063h,073h,074h,083h,084h,093h,094h	; b5fb  45&.@ARSbcst....
	defb 0a4h,0a5h,0b4h,0b5h,0c6h,0c7h,0c0h,0b1h,0a2h,093h,074h,084h,074h,065h,056h,047h	; b60b  ..........t.teVG
	defb 0f8h,040h,041h,051h,052h,061h,062h,071h,072h,081h,082h,091h,092h,093h,0a2h,0a3h	; b61b  .@AQRabqr.......
	defb 0a4h,095h,096h,085h,086h,075h,076h,065h,066h,055h,056h,046h,047h,0a6h,0b5h,0b6h	; b62b  .....uvefUVFG...
	defb 0c6h,0c5h,0d6h,0d5h,0e4h,0e3h,0d3h,0d2h,0d1h,0e2h,0f8h,060h,051h,042h,043h,044h	; b63b  ...........`QBCD
	defb 053h,054h,055h,056h,047h,056h,065h,074h,083h,093h,0a2h,0b1h,0c0h,0b1h,0b2h,0b3h	; b64b  STUVGVet........
	defb 0b4h,0c3h,0c4h,0c5h,0b6h,0a7h,073h,074h,075h,0f8h,000h,055h,056h,066h,065h,075h	; b65b  ......stu..UVfeu

; ----------------------------------------------------------------------
; DATOS resto_msdos: Resto: los mensajes del COMMAND.COM del MS-DOS, el del PC
;   de los programadores
;   0xb66b..0xb7eb  (384 bytes)
DATA_resto_msdos:
	defb 06fh,067h,072h,061h,06dh,020h,074h,06fh,0ffh,020h,062h,069h,067h,020h,074h,06fh	; b66b  ogram to. big to
	defb 020h,066h,069h,074h,020h,069h,06eh,020h,06dh,065h,06dh,06fh,072h,079h,024h,020h	; b67b   fit in memory$ 
	defb 020h,03ch,044h,049h,052h,03eh,020h,024h,020h,066h,069h,06ch,065h,024h,020h,062h	; b68b   <DIR> $ file$ b
	defb 079h,000h,065h,073h,020h,066h,072h,065h,065h,024h,046h,069h,06ch,065h,020h,06eh	; b69b  y.es free$File n
	defb 06fh,074h,020h,066h,06fh,075h,06eh,064h,000h,041h,072h,065h,020h,079h,06fh,075h	; b6ab  ot found.Are you
	defb 020h,073h,075h,072h,065h,020h,028h,059h,02fh,04eh,029h,03fh,020h,024h,052h,065h	; b6bb   sure (Y/N)? $Re
	defb 06eh,061h,06dh,065h,020h,065h,072h,072h,06fh,072h,024h,049h,06eh,076h,061h,06ch	; b6cb  name error$Inval
	defb 069h,064h,020h,070h,061h,072h,061h,06dh,065h,074h,065h,072h,024h,046h,069h,06ch	; b6db  id parameter$Fil
	defb 065h,020h,063h,061h,06eh,06eh,06fh,074h,020h,062h,065h,020h,063h,06fh,070h,069h	; b6eb  e cannot be copi
	defb 000h,064h,020h,06fh,06eh,074h,06fh,020h,069h,074h,0ffh,065h,06ch,066h,024h,043h	; b6fb  .d onto it.elf$C
	defb 06fh,06eh,074h,065h,06eh,074h,020h,06fh,066h,020h,064h,065h,073h,074h,069h,06eh	; b70b  ontent of destin
	defb 061h,074h,069h,06fh,06eh,020h,06ch,06fh,073h,074h,020h,062h,065h,066h,06fh,072h	; b71b  ation lost befor
	defb 065h,020h,063h,06fh,070h,079h,00dh,00ah,024h,046h,069h,06ch,065h,020h,063h,072h	; b72b  e copy..$File cr
	defb 065h,061h,074h,069h,06fh,06eh,020h,065h,072h,072h,06fh,072h,024h,057h,072h,069h	; b73b  eation error$Wri
	defb 074h,065h,020h,065h,072h,072h,06fh,072h,024h,049h,06eh,073h,075h,066h,066h,069h	; b74b  te error$Insuffi
	defb 063h,069h,065h,06eh,074h,020h,064h,069h,073h,06bh,020h,073h,070h,061h,063h,065h	; b75b  cient disk space
	defb 024h,020h,063h,06fh,070h,069h,065h,064h,0ffh,043h,075h,072h,072h,065h,06eh,074h	; b76b  $ copied.Current
	defb 020h,064h,061h,074h,065h,020h,069h,073h,020h,024h,049h,06eh,076h,061h,06ch,069h	; b77b   date is $Invali
	defb 064h,020h,064h,061h,074h,065h,024h,00dh,00ah,045h,06eh,074h,065h,072h,020h,06eh	; b78b  d date$..Enter n
	defb 065h,000h,020h,064h,061h,074h,065h,03ah,020h,024h,043h,075h,072h,072h,065h,06eh	; b79b  e. date: $Curren
	defb 074h,020h,074h,069h,06dh,065h,020h,069h,000h,020h,024h,049h,06eh,076h,061h,06ch	; b7ab  t time i. $Inval
	defb 069h,064h,020h,074h,069h,06dh,065h,024h,00dh,00ah,045h,06eh,074h,065h,072h,020h	; b7bb  id time$..Enter 
	defb 06eh,065h,077h,020h,074h,069h,06dh,065h,03ah,020h,024h,053h,075h,06eh,04dh,06fh	; b7cb  new time: $SunMo
	defb 06eh,054h,075h,065h,057h,065h,064h,054h,068h,075h,046h,072h,069h,053h,061h,074h	; b7db  nTueWedThuFriSat

; ----------------------------------------------------------------------
; DATOS huecos_3: Restos y ceros
;   0xb7eb..0xb9f8  (525 bytes)
DATA_huecos_3:
	defb 043h,04fh,04dh,042h,041h,054h,01bh,079h,035h,000h,01bh,078h,035h,000h,01bh,041h	; b7eb  COMBAT.y5..x5..A
	defb 000h,000h,080h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h	; b7fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b80b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b81b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b82b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b83b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b84b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b85b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b86b  ................
	defb 000h,000h,000h,000h,00dh,00ch,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b87b  ................
	defb 000h,000h,000h,00dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b88b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b89b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b8eb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h	; b8fb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b90b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b91b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b92b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b93b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b94b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b95b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ffh,000h,000h,000h,000h,000h,000h,000h	; b96b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b97b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b98b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b99b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b9eb  .............

; ----------------------------------------------------------------------
; DATOS resto_fuente: Resto: un trozo del codigo fuente del cargador, con sus
;   comentarios
;   0xb9f8..0xc000  (1544 bytes)
DATA_resto_fuente:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,064h,03ah,020h,020h,064h,0ffh,020h,064h	; b9f8  ........d:  d. d
	defb 069h,072h,065h,063h,069h,06fh,06eh,02ch,06ch,06fh,06eh,067h,069h,074h,075h,064h	; ba08  irecion,longitud
	defb 00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h,020h	; ba18  .               
	defb 020h,03bh,020h,020h,020h,020h,020h,020h,020h,064h,062h,020h,063h,061h,062h,065h	; ba28   ;       db cabe
	defb 063h,065h,072h,061h,020h,028h,064h,065h,062h,065h,020h,065h,073h,074h,061h,072h	; ba38  cera (debe estar
	defb 020h,070h,061h,067h,069h,06eh,061h,064h,061h,020h,06ch,061h,020h,072h,06fh,06dh	; ba48   paginada la rom
	defb 029h,00dh,074h,072h,061h,073h,06ch,061h,020h,020h,065h,071h,075h,020h,034h,020h	; ba58  ).trasla  equ 4 
	defb 020h,020h,03bh,06ch,064h,069h,072h,03ah,020h,020h,064h,0ffh,020h,064h,065h,073h	; ba68    ;ldir:  d. des
	defb 064h,065h,02ch,068h,061h,073h,074h,061h,02ch,06ch,06fh,06eh,067h,069h,074h,075h	; ba78  de,hasta,longitu
	defb 064h,00dh,063h,06fh,070h,079h,020h,020h,020h,020h,065h,071h,075h,020h,035h,020h	; ba88  d.copy    equ 5 
	defb 020h,020h,03bh,063h,000h,070h,069h,061h,020h,075h,06eh,061h,020h,070h,061h,06eh	; ba98    ;c.pia una pan
	defb 074h,061h,06ch,06ch,061h,020h,06dh,06fh,064h,06fh,020h,000h,070h,065h,063h,074h	; baa8  talla modo .pect
	defb 072h,075h,06dh,020h,061h,020h,06dh,073h,078h,03ah,020h,064h,077h,020h,064h,069h	; bab8  rum a msx: dw di
	defb 072h,065h,063h,063h,069h,06fh,06eh,020h,064h,065h,066h,02eh,00dh,00dh,06ah,073h	; bac8  reccion def...js
	defb 072h,020h,020h,020h,020h,020h,065h,071h,075h,020h,036h,020h,020h,020h,03bh,073h	; bad8  r     equ 6   ;s
	defb 061h,06ch,074h,06fh,020h,061h,020h,073h,075h,062h,072h,075h,074h,069h,06eh,061h	; bae8  alto a subrutina
	defb 03ah,020h,064h,000h,020h,064h,069h,072h,065h,063h,063h,069h,06fh,0ffh,020h,064h	; baf8  : d. direccio. d
	defb 065h,020h,073h,061h,06ch,074h,06fh,00dh,073h,063h,072h,020h,020h,020h,020h,020h	; bb08  e salto.scr     
	defb 065h,071h,075h,020h,037h,020h,020h,020h,03bh,073h,063h,072h,065h,065h,06eh,020h	; bb18  equ 7   ;screen 
	defb 06dh,06fh,064h,065h,03ah,020h,020h,020h,064h,062h,020h,06dh,06fh,064h,06fh,020h	; bb28  mode:   db modo 
	defb 028h,064h,065h,062h,065h,020h,065h,073h,074h,061h,072h,020h,070h,061h,067h,069h	; bb38  (debe estar pagi
	defb 06eh,061h,064h,061h,020h,06ch,061h,020h,072h,06fh,06dh,029h,00dh,072h,065h,074h	; bb48  nada la rom).ret
	defb 075h,072h,06eh,020h,020h,065h,071h,075h,020h,038h,020h,020h,020h,03bh,073h,061h	; bb58  urn  equ 8   ;sa
	defb 06ch,065h,020h,064h,065h,06ch,020h,063h,061h,072h,067h,0ffh,064h,06fh,072h,00dh	; bb68  le del carg.dor.
	defb 00dh,074h,061h,062h,073h,061h,06ch,03ah,020h,064h,077h,020h,062h,075h,073h,072h	; bb78  .tabsal: dw busr
	defb 061h,06dh,02ch,070h,06fh,06eh,072h,061h,06dh,02ch,070h,06fh,06eh,072h,06fh,06dh	; bb88  am,ponram,ponrom
	defb 02ch,063h,061h,072h,000h,061h,072h,02ch,06ch,064h,069h,072h,061h,06dh,02ch,06ch	; bb98  ,car.ar,ldiram,l
	defb 064h,069h,076h,072h,02ch,073h,075h,062h,072h,075h,074h,000h,073h,063h,072h,065h	; bba8  divr,subrut.scre
	defb 065h,06eh,00dh,06bh,065h,069h,078h,03ah,020h,020h,020h,064h,077h,020h,030h,00dh	; bbb8  en.keix:   dw 0.
	defb 073h,074h,06bh,03ah,020h,020h,020h,020h,064h,077h,020h,030h,00dh,00dh,073h,063h	; bbc8  stk:    dw 0..sc
	defb 072h,065h,065h,06eh,03ah,03ah,00dh,020h,020h,020h,020h,020h,020h,020h,020h,020h	; bbd8  reen::.         
	defb 06ch,064h,020h,061h,02ch,028h,068h,06ch,029h,00dh,020h,020h,020h,020h,020h,020h	; bbe8  ld a,(hl).      
	defb 020h,020h,069h,000h,063h,020h,068h,06ch,00dh,020h,020h,020h,020h,0ffh,020h,020h	; bbf8    i.c hl.    .  
	defb 020h,06ch,064h,020h,028h,06bh,065h,069h,078h,029h,02ch,068h,06ch,00dh,020h,020h	; bc08   ld (keix),hl.  
	defb 020h,020h,020h,020h,020h,020h,06ah,070h,020h,063h,068h,067h,06dh,06fh,064h,00dh	; bc18        jp chgmod.
	defb 00dh,073h,075h,062h,072h,075h,074h,03ah,03ah,00dh,020h,020h,020h,020h,020h,020h	; bc28  .subrut::.      
	defb 020h,020h,020h,06ch,064h,020h,065h,02ch,028h,068h,06ch,029h,00dh,020h,020h,020h	; bc38     ld e,(hl).   
	defb 020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,06ch,00dh,020h,020h,020h,020h	; bc48       inc hl.    
	defb 020h,020h,020h,020h,06ch,064h,020h,064h,02ch,028h,068h,06ch,029h,00dh,020h,020h	; bc58      ld d,(hl).  
	defb 020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,0ffh,00dh,020h,020h,020h	; bc68        inc h..   
	defb 020h,020h,020h,020h,020h,06ch,064h,020h,028h,06bh,065h,069h,078h,029h,02ch,068h	; bc78       ld (keix),h
	defb 06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h,065h,078h,020h,064h,065h,02ch	; bc88  l.        ex de,
	defb 068h,06ch,00dh,06ah,000h,068h,06ch,03ah,020h,020h,020h,06ah,070h,020h,028h,068h	; bc98  hl.j.hl:   jp (h
	defb 06ch,029h,00dh,00dh,06ch,064h,069h,072h,061h,06dh,03ah,000h,00dh,020h,020h,020h	; bca8  l)..ldiram:..   
	defb 020h,020h,020h,020h,020h,06ch,064h,020h,065h,02ch,028h,068h,06ch,029h,00dh,020h	; bcb8       ld e,(hl). 
	defb 020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,06ch,00dh,020h,020h	; bcc8         inc hl.  
	defb 020h,020h,020h,020h,020h,020h,06ch,064h,020h,064h,02ch,028h,068h,06ch,029h,00dh	; bcd8        ld d,(hl).
	defb 020h,020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,06ch,00dh,020h	; bce8          inc hl. 
	defb 020h,020h,020h,000h,020h,020h,020h,070h,075h,073h,068h,020h,064h,0ffh,00dh,020h	; bcf8     .   push d.. 
	defb 020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h,065h,02ch,028h,068h,06ch,029h	; bd08         ld e,(hl)
	defb 00dh,020h,020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,06ch,00dh	; bd18  .        inc hl.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h,064h,02ch,028h,068h,06ch	; bd28          ld d,(hl
	defb 029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h,06ch	; bd38  ).        inc hl
	defb 00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h,063h,02ch,028h,068h	; bd48  .        ld c,(h
	defb 06ch,029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h,068h	; bd58  l).        inc h
	defb 06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,0ffh,020h,062h,02ch,028h	; bd68  l.        l. b,(
	defb 068h,06ch,029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,069h,06eh,063h,020h	; bd78  hl).        inc 
	defb 068h,06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h,028h,06bh	; bd88  hl.        ld (k
	defb 065h,069h,078h,029h,000h,068h,06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h	; bd98  eix).hl.        
	defb 070h,06fh,070h,020h,068h,06ch,00dh,020h,020h,020h,020h,000h,020h,020h,020h,06ch	; bda8  pop hl.    .   l
	defb 064h,069h,072h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,072h,065h,074h,00dh	; bdb8  dir.        ret.
	defb 00dh,06eh,06fh,062h,072h,069h,074h,03ah,020h,064h,062h,020h,031h,02ch,034h,02ch	; bdc8  .nobrit: db 1,4,
	defb 036h,02ch,031h,033h,02ch,031h,032h,02ch,037h,02ch,031h,031h,02ch,031h,034h,00dh	; bdd8  6,13,12,7,11,14.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,064h,062h,020h,031h,02ch,034h,02ch,039h	; bde8          db 1,4,9
	defb 02ch,038h,02ch,000h,02ch,035h,02ch,031h,030h,02ch,031h,035h,00dh,0ffh,06ch,064h	; bdf8  ,8,.,5,10,15..ld
	defb 069h,076h,072h,03ah,03ah,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h	; be08  ivr::.        ld
	defb 020h,065h,02ch,028h,068h,06ch,029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h	; be18   e,(hl).        
	defb 069h,06eh,063h,020h,068h,06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch	; be28  inc hl.        l
	defb 064h,020h,064h,02ch,028h,068h,06ch,029h,00dh,020h,020h,020h,020h,020h,020h,020h	; be38  d d,(hl).       
	defb 020h,069h,06eh,063h,020h,068h,06ch,00dh,020h,020h,020h,020h,020h,020h,020h,020h	; be48   inc hl.        
	defb 06ch,064h,020h,028h,06bh,065h,069h,078h,029h,02ch,068h,06ch,00dh,020h,020h,020h	; be58  ld (keix),hl.   
	defb 020h,020h,020h,020h,020h,065h,078h,020h,064h,065h,02ch,0ffh,06ch,00dh,020h,020h	; be68       ex de,.l.  
	defb 020h,020h,020h,020h,020h,020h,070h,075h,073h,068h,020h,068h,06ch,00dh,020h,020h	; be78        push hl.  
	defb 020h,020h,0eah,05fh,0eah,05fh,0eah,05fh,0b6h,05fh,02bh,060h,09ch,09fh,092h,0f3h	; be88    ._._._._+`....
	defb 014h,0fch,014h,003h,0c8h,0fch,0e2h,0aah,0bah,0aah,031h,0aah,00ch,00ch,033h,0a9h	; be98  ..........1...3.
	defb 0e8h,0a8h,0e2h,0aah,078h,0aah,031h,0aah,078h,0aah,031h,000h,000h,000h,022h,0a9h	; bea8  ....x.1.x.1...".
	defb 0e8h,0a8h,038h,000h,003h,000h,038h,000h,0fch,000h,063h,0a2h,0c0h,000h,084h,002h	; beb8  ..8...8...c.....
	defb 038h,000h,000h,000h,0ach,0fch,0fch,000h,003h,000h,038h,000h,054h,0ffh,0fch,000h	; bec8  8.........8.T...
	defb 003h,000h,041h,001h,092h,0f3h,054h,0ffh,0c9h,0abh,003h,000h,041h,001h,0fch,000h	; bed8  ..A...T.....A...
	defb 054h,0ffh,09dh,0b4h,016h,090h,087h,0b4h,03dh,044h,012h,001h,000h,013h,0e6h,0a4h	; bee8  T.......=D......
	defb 0a1h,0a4h,096h,0a2h,041h,001h,000h,001h,020h,06ch,064h,020h,064h,0ffh,02ch,037h	; bef8  ....A... ld d.,7
	defb 036h,038h,00dh,063h,069h,063h,061h,074h,072h,03ah,020h,06ch,064h,020h,061h,02ch	; bf08  68.cicatr: ld a,
	defb 028h,068h,06ch,029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,070h,075h,073h	; bf18  (hl).        pus
	defb 068h,020h,064h,065h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h	; bf28  h de.        ld 
	defb 064h,065h,02ch,06eh,06fh,062h,072h,069h,074h,00dh,020h,020h,020h,020h,020h,020h	; bf38  de,nobrit.      
	defb 020h,020h,062h,069h,074h,020h,037h,02ch,061h,00dh,020h,020h,020h,020h,020h,020h	; bf48    bit 7,a.      
	defb 020h,020h,06ah,072h,020h,07ah,02ch,06eh,06fh,062h,072h,00dh,020h,020h,020h,020h	; bf58    jr z,nobr.    
	defb 020h,020h,020h,020h,06ch,064h,020h,064h,065h,02ch,06eh,0ffh,062h,072h,069h,074h	; bf68      ld de,n.brit
	defb 02bh,038h,00dh,06eh,06fh,062h,072h,03ah,020h,020h,020h,06ch,064h,020h,063h,02ch	; bf78  +8.nobr:   ld c,
	defb 061h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,061h,06eh,064h,020h,037h,00dh	; bf88  a.        and 7.
	defb 020h,020h,020h,020h,000h,020h,020h,020h,070h,075h,073h,068h,020h,064h,065h,00dh	; bf98      .   push de.
	defb 020h,020h,020h,020h,020h,020h,020h,020h,063h,061h,06ch,000h,020h,061h,079h,064h	; bfa8          cal. ayd
	defb 065h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,06ch,064h,020h,061h,02ch,028h	; bfb8  e.        ld a,(
	defb 064h,065h,029h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,061h,064h,064h,020h	; bfc8  de).        add 
	defb 061h,02ch,061h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,061h,064h,064h,020h	; bfd8  a,a.        add 
	defb 061h,02ch,061h,00dh,020h,020h,020h,020h,020h,020h,020h,020h,061h,064h,064h,020h	; bfe8  a,a.        add 
	defb 061h,02ch,061h,000h,020h,020h,020h,020h	; bff8  a,a.    
