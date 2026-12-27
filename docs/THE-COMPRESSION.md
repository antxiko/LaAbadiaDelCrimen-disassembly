# The compression

The game uses 64 KB of memory: program, graphics, 92 screens, three floors, 56 phrases and six characters that think. There is no general compressor. **Each thing is stored with the trick that suits it best.**

| | Stored | Unpacked | |
|---|---|---|---|
| The 92 screens | 8,465 bytes, plus 2,321 of materials | 471,040 bytes | 44 times less |
| The ground of the three floors | 2,283 bytes | 24,064 squares | 10 times less |
| The 56 phrases | 2,181 bytes | 3,260 letters | a third less |
| The seven monks | 1,425 bytes | 9,520 bytes | 7 times less |

*"Unpacked" is what the screens would take as 5,120-byte pictures, the ground at one byte per square and each monk with every figure.*

## The screens: programs

A screen takes **92 bytes on average**; the shortest, 47, and the longest, 167. It only says which materials it uses. The full story is in [THE SCENERY LANGUAGE](THE-SCENERY.html).

Before painting it is unpacked into 1,920 bytes: 20 rows of 16 spots, with two tiles and their depths in each. **It all comes from 256 tiles of 32 bytes.**

## The ground: blocks

Beneath each screen there is another map you do not see: **the height of every square**. It tells the monks where they can walk. Square by square it would not fit, so it is 542 blocks:

| | |
|---|---|
| Byte 1 | 4 bits of height, 3 of shape and 1 that says whether the size takes one byte or two |
| Bytes 2 and 3 | X and Y |
| Byte 4, and sometimes 5 | Width and height, minus one |

A flat block fills a rectangle. The other four are **ramps**: they go up or down one step per square.

The ramps hide a trick. The table at 0x2E2B does not hold numbers, it holds **processor instructions**: "add one", "take one away" or "nothing". The game writes them inside its own loop, and so it need not ask on every square.

Only a window of 24 x 24 squares around the screen is unpacked.

## The phrases: a dictionary

Each phrase is a list of words, at **one byte per word**. The words are stored just once in a dictionary of 239, and the last letter of each carries an extra bit: that way there is no need to say where it ends.

- `F9` glues an ending on to the word before it.
- `FA` to `FE` are the punctuation marks.
- The Spanish Ñ is the W, redrawn in the font.

| | |
|---|---|
| Dictionary | 1,257 bytes |
| The 56 phrases | 924 bytes |

## The monks: shared bodies

The seven monks share **a single habit**: eight half-length drawings, 725 bytes. For each one only two faces are stored, front and side, 50 bytes apiece. The game puts the face on top of the habit as it paints.

Those looking the other way are not stored. At the start **a table is worked out with every byte reversed**, and it is used to turn the drawings round.

## What is not compressed

The tiles, the letters and the drawings of William and Adso are stored as they are. There is no compression on the tape either: this game's figures come from **never storing anything twice**.
