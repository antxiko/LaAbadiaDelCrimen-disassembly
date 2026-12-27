# La Abadía del Crimen - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **La Abadía del Crimen** (Opera Soft, 1987) for the MSX, a tape.

- **100 %** of the binary explained: 22,401 bytes of code and 72,453 of named data; not one byte unassigned.
- **100.0 %** of the instructions commented, 1,933 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- The three floors, with their stairs, their doors and the way through the labyrinth: [THE MAP](docs/THE-MAP.md).
- The language that draws each screen in 92 bytes: [THE SCENERY](docs/THE-SCENERY.md); and how it all fits: [THE COMPRESSION](docs/THE-COMPRESSION.md).
- The piece of original source code left behind on the tape, and the programmers' keys: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).
- Every picture and sound comes from reading the tape or running it on our own emulator.

The site: <https://antxiko.github.io/LaAbadiaDelCrimen-disassembly/>
(in Spanish: <https://antxiko.github.io/LaAbadiaDelCrimen-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `abadia.tsx` (sha1 `2742f340...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
