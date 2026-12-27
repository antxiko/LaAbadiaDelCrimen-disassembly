# Secrets and bugs

## The source code left on the tape

In a gap in the parchment, where there are no more letters or strokes, **a piece of the program is still there just as it was written**, with its comments in Spanish. It is part of the loader (0xB9F8 in `pergamino.asm`). It starts in the middle of a sentence:

```
trasla  equ 4   ;ldir:  dw desde,hasta,longitud
copy    equ 5   ;copia una pantalla modo spectrum a msx: dw direccion def.
jsr     equ 6   ;salto a subrutina: dw direccion de salto
scr     equ 7   ;screen mode:   db modo (debe estar paginada la rom)
return  equ 8   ;sale del cargador

tabsal: dw busram,ponram,ponrom,cargar,ldiram,ldivr,subrut,screen
```

The comments say: from, to, length; copies a Spectrum-mode screen to MSX; jump to a subroutine; the ROM must be paged in; leaves the loader. It matches the program on the tape order for order, so in `interprete.asm` we have used **their names**. *(A few letters are missing, eaten by zeros; we have put them back.)*

There are more leftovers next to it: the messages of the **MS-DOS** on the computer they worked on, and the end of a score written in words: `octava 1, sol 64, octava 2, do 64, fin` (octave 1, G 64, octave 2, C 64, end).

## The programmers' keys

They had keys of their own to test the game, and **they are still in there**. They all go through a two-instruction routine, at 0x38D9, which always answers that nothing has been pressed.

A single byte brings them back: write **0xC9 at 0x38D9**. We have checked that **D then skips to the next hour**.

There are **ten slots to save the game** as well, and a **recorder**: it noted down the keys of a whole game and played it back on its own. They did not work in our test: on getting a game back from a slot, the game hangs.

## The music, in the Amstrad's key

The note table starts at 3822. With the Amstrad CPC's 1 MHz clock, that is a C. On the MSX, at 1.79 MHz, **it gives another note, ten semitones up**. It happens to all of them, so the tune is recognisable, but it sounds high.

There is a version of the tape corrected by fans. It changes those twelve notes and lowers the octave of some passages.

## The book is in plain sight

**The poisoned book is on Venantius's desk from the first day**, next to the parchment, and it can be picked up. We have done it. Mind you, without gloves, carrying it kills.

## A game with three computers inside

- The tiles are stored **like the Amstrad CPC's screens**, two bits per dot. At the start, the game converts them.
- The parchment routine **works out addresses on the Amstrad's screen** and turns each one into the MSX's, dot by dot.
- The colours of the loading screen and the panel are **the Spectrum's**, with a table to translate them.
- There is even an instruction left that sets up the memory port of the **128 KB Spectrum**, and does not use it.

## A spelling mistake

On the third day, the abbot fears "que **se halla** cometido otro crimen". It should be "haya": to a Spanish ear, much like writing "there" for "their".

## There, and never used

- Two routines to place objects that nobody calls: the parchment in the abbot's cell and the first key.
- The mirror's number is drawn from four, and if 0 comes up it is changed to 1. That is why **IXX comes up twice as often** as the others.
