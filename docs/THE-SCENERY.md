# The scenery language

There is not a single drawn screen on the tape. Each one is **a program**: a list of pieces laid one after another.

![a screen being built](imagenes/construye.gif)

*The church: 21 pieces, in the order the game lays them.*

There are two levels. The **screen** says which materials it uses, where and how big. And each **material** is in turn a program that knows how to draw itself.

## The screen: a list of pieces

Three bytes a piece, or four:

| Byte | |
|---|---|
| 1 | The material, times two. The spare bit says whether there is a fourth byte |
| 2 | 5 bits for X and 3 for the **width** |
| 3 | 5 bits for Y and 3 for the **length** |
| 4 | The height, if needed: it gives the depth, so that characters pass in front or behind |

An `FF` ends the list.

### A whole screen

**2E**, the shortest: 47 bytes.

![screen 2E](imagenes/p_2e.png)

| Bytes | Material | X | Y | Width | Length | Height |
|---|---|---|---|---|---|---|
| `1A 95 FD` | 0D, floor | 21 | 29 | 4 | 7 | - |
| `1A E8 79` | 0D, floor | 8 | 25 | 7 | 3 | - |
| `1E 30 51` | 0F, floor | 16 | 17 | 1 | 2 | - |
| `0D B7 14 02` | 06, colonnade, the other way | 23 | 20 | 5 | 0 | 2 |
| `91 47 F3 02` | 48, wall | 7 | 19 | 2 | 7 | 2 |
| `8F 47 EF 0A` | 47, wall | 7 | 15 | 2 | 7 | 10 |
| `0D 97 AD 14` | 06, colonnade, the other way | 23 | 13 | 4 | 5 | 20 |
| `0A 48 6B` | 05, colonnade | 8 | 11 | 2 | 3 | - |
| `80 D0 2E` | 40, wall with a corner | 16 | 14 | 6 | 1 | - |
| `27 25 3B 02` | 13, arches | 5 | 27 | 1 | 1 | 2 |
| `29 58 3F 02` | 14, arches, the other way | 24 | 31 | 2 | 1 | 2 |
| `8E 06 DC` | 47, wall | 6 | 28 | 0 | 6 | - |
| `18 4A 19` | 0C, steps | 10 | 25 | 2 | 0 | - |

*Counted in tiles of 16 x 8 dots. What you see runs from 8 to 23 in X and from 8 to 27 in Y: pieces may start outside.*

## The materials

![the materials](imagenes/materiales.png)

*The 82 the game uses, each as it first appears at that size. 01 is the wall and 0F, the floor that turns up most.*

A material is **twelve tiles and a program**. The width and the length are not dots: they are how many times it repeats each thing. The same program gives walls, colonnades and floors of any size.

## The orders

| Order | Routine | What it does |
|---|---|---|
| `FF` | 0x15D4 | End |
| `FE` | 0x1633 | Repeat as many times as the width |
| `FD` | 0x1640 | Repeat as many times as the length |
| `FC` | 0x1671 | Save the position |
| `FB` | 0x1675 | Go back to the saved position |
| `FA` | 0x1679 | End of the repeat |
| `F9` | 0x1689 | Paint tiles upwards |
| `F8` | 0x1697 | Paint tiles to the right |
| `F7` | 0x16E3 | Store an expression in a variable |
| `F6` | 0x15F1 | Down one |
| `F5` | 0x15F4 | One to the right |
| `F4` | 0x15F7 | Up one |
| `F3` | 0x15FA | One to the left |
| `F2` | 0x15FD | Add an expression to Y |
| `F1` | 0x1608 | Add an expression to X |
| `F0` | 0x1619 | Width plus one |
| `EF` | 0x1613 | Length plus one |
| `EE` | 0x1625 | Width minus one |
| `ED` | 0x161F | Length minus one |
| `EC` | 0x1756 | Call another material and come back |
| `EB` | 0x1690 | Paint tiles to the left |
| `EA` | 0x1743 | Jump somewhere else |
| `E9` | 0x172F | Backwards: everything after it is mirrored |
| `E8` | 0x172F | Same as E9 |
| `E7` | 0x172F | Same as E9 |
| `E6` | 0x172F | Same as E9 |
| `E5` | 0x172F | Same as E9 |
| `E4` | 0x174C | Call another material, but with this one's tiles |

The programs have **17 variables**, each named by one byte:

| | |
|---|---|
| `61` to `6C` | The twelve tiles |
| `6D` and `6E` | The width and the length |
| `6F` | The height |
| `70` and `71` | The depth, in each direction |

In an expression, a byte below `60` is a number, `82 n` is the number n and `84` changes the sign of what has been added so far. After each tile there may be `80`, which paints it and moves on, `81`, which paints it without moving, or how many times to paint it.

## One material, line by line

The wall (01) takes 23 bytes:

| Bytes | |
|---|---|
| `F7 71 01 6E 6E 84 71` | Y depth = Y depth - (1 + length + length) |
| `EF` | Length plus one |
| `FD` | Repeat as many times as the length: |
| `FC` | save the position |
| `F9 61` | paint tile 1 and go up |
| `FE F9 62 FA` | as many times as the width: tile 2 and up |
| `F9 63` | tile 3 and up |
| `FB F5 F4` | back down, one right and one up |
| `FA` | end of the repeat |
| `FF` | end |

**The wall facing the other way (02) is four bytes**: `E9 EA 11 0F`. "Backwards, and carry on in the wall". What was drawn to the right comes out to the left, and the two depths swap.

## Two layers per tile

Each spot holds two tiles, one behind and one in front, **each with its own depth**. When a third is laid, the front one moves to the back. When a character moves, the game repaints only that area, and slips the figure in between the floor and the wall where it belongs.

![a new screen](imagenes/pantalla.gif)

*Once it is built, the screen is shown in one go, opening out from the centre.*

## Checked

We wrote the interpreter separately, in Python (`tools/formatos.py`), and drew all 92 screens with it. Against what the game paints there are **0 different dots** in 91. In 72 there are 500: they are the mirror, which the game shuts at the start by changing one byte of its program.
