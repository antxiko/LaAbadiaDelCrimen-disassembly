# Under the hood

## The numbers

| | |
|---|---|
| Dump | sha1 `2742f34059ffafcc69d1e5be39046e312821618f` |
| Bytes in the listings | 94,854 |
| Code | 22,401 bytes |
| Data, all named | 72,453 bytes |
| Instructions | 12,105, commented 12,105: 100.0% |

Reassembled, the five listings give **the original tape byte for byte**.

## The tape

It holds 104 KB, but they are never all in memory. They come in by turns and overwrite each other:

1. `cargador.asm` looks for where the computer has its memory.
2. `interprete.asm` reads a **list of eight orders** that says what to load and where.
3. The loading screen, painted and thrown away.
4. `pergamino.asm`, with its music.
5. `juego.asm`, 60 KB, from address 0x0100 to 0xF0FF. **It covers even the system's own memory.**
6. `final.asm`, the second parchment, read only if the adventure is finished.

## The monks' language

What each monk does is not written in machine code: it is in **a second language**, different from the scenery's. Inside the program, a one-byte instruction says "what follows is an expression".

For example, the abbot, on waking (0x6108):

```
true if (guillermo.x < 96) AND ((hour == 1) OR (day == 1))
        if not true, skip
abbot.state = 11                 ; throws you out
```

On the tape, the first line is 11 bytes. Variables take one byte each, and the signs come after the numbers, as on old calculators.

It has one oddity: **true is 0**. So "AND" is the processor's *or* instruction, and "OR" is its *and*.

Every expression is translated in `juego.asm`.

| In `juego.asm` | |
|---|---|
| `busca_camino` (0x04FA) | finding the way |
| `orden_siguiente` (0x15C0) | the scenery language |
| `vuelta` (0x1B3A) | the main loop |
| `expresion` (0x34A9) | the monks' language |
| `tecla_de_programador` (0x38D9) | the disabled keys |
| `cuanto_has_resuelto` (0x397D) | the percentage |
| `busca_en_rejilla` (0x3BB4) | the way, square by square |
| `reflejo` (0x4E3D) | the reflection in the mirror |
| `l_camara` (0x57CD) | the logic: whom the camera follows |
| `l_malaquias` (0x589A) | Malachi's logic |
| `l_berengario` (0x5A7B) | Berengar's, Bernardo's and Jorge's |
| `l_severino` (0x5D03) | Severinus's, and Jorge's at the end |
| `l_adso` (0x5EDE) | Adso's |
| `l_hora` (0x6036) | what happens when the hour changes |
| `l_abad` (0x6108) | the abbot's |

## How they find their way

The monks walk on their own to anywhere in the abbey, and work it out on the spot:

1. First, **by screens**: with a plan of which screen leads to which, and which doors each one can open.
2. Then, **square by square** inside the screen, up to the edge they must leave by.

Both searches are the same one: filling out from one side until it touches the other. The list of squares still to look at is **the processor's own stack**.

The way is stored in orders of one to five bits: a 1 is "straight on", the commonest. It is costly, and so **only one character looks for a way in each turn**.

## Time

Some hours last as long as it takes to do something; others have a limit, counted in groups of 256 turns of the game:

| Day | night | prime | terce | sext | none | vespers | compline |
|---|---|---|---|---|---|---|---|
| 1 | - | - | - | - | - | - | - |
| 2 | - | - | 5 | - | 5 | - | - |
| 3 | - | - | 5 | - | 5 | - | - |
| 4 | 15 | - | - | - | 5 | - | - |
| 5 | 15 | - | 5 | - | - | - | - |
| 6 | 15 | - | 5 | - | 5 | - | - |
| 7 | 15 | - | - | - | 2 | - | - |

*The dash is "until something happens": the service ends, you go to bed, someone arrives.*

## Checked

- The 92 screens drawn from the data, against the game's: the same dot for dot, except for the mirror.
- The plans, walked from the entrance: **all 92 screens can be reached**.
- The scenes with the mirror, the poison, the ending and the keys brought back, run on our emulator.

**Not checked:** we have not played it from start to finish, nor on a real MSX.

## Rebuilding it

Put your tape in the root as `abadia.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
