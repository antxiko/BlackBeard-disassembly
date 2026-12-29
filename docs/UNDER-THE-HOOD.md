# Under the hood

## The figures

| | |
|---|---|
| Dump | sha1 `742e79901e6780ad4e79f1ab6156a01edcefe94f` |
| Bytes in the listings | 56,161 |
| Code | 11,438 bytes |
| Data, all of it named | 44,723 bytes |
| Instructions | 5,915, 4,823 of them commented: 81.5% |

Reassembled, the seven listings give **the whole tape, byte for byte**.

The names of the routines, the variables and the data were written by hand. Almost all the comments are written by a program of ours from those names. Names and comments are in Spanish.

## The listings

| | |
|---|---|
| `topo.asm` | the Topo Soft intro |
| `cargador.asm`, `ranuras.asm` | read the tape and look for the RAM |
| `pantalla.asm` | the loading screen |
| `bajo.asm` | the tiles of the ship and the figures |
| `medio.asm` | more figures, the panel and the treasure island |
| `juego.asm` | the program and the plans |

![the intro](imagenes/presentacion.gif)

## The ship, tile by tile

Each deck is a grid of tiles of 32 by 32 pixels, eighteen high. There are **62 different tiles**. Each square holds two numbers: the colours, and which tile it is. One bit says whether it goes upside down, so the top and bottom rails are the same one.

On every turn the game **builds the whole window** in memory, seven by seven tiles, paints the figures on top and copies it to the screen.

## A program that touches itself up

- To shift a figure by the right number of pixels, the program **changes a jump** and enters halfway through a string of instructions.
- When you change decks, the picture opens like a window from where the pirate stands. The limits are written straight into the comparisons themselves.

## Chance

The dice come from **reading the MSX's fixed memory**: each throw mixes two of its bytes and jumps somewhere else.

| In `juego.asm` | |
|---|---|
| `una_vuelta` (0x9317) | one whole turn of the game |
| `truco_de_las_vidas` (0x936A) | the lives cheat |
| `monta_la_ventana` (0x983D) | building the window from the plan |
| `manda_los_colores` (0x9BC5) | the colours nobody sends |
| `abre_la_ventana` (0xA6AB) | the window that opens when you change decks |
| `numero_al_azar` (0xAECC) | the dice |
| `mueve_a_los_enemigos` (0xB228) | moving the enemies |
| `mira_si_da_en_un_cofre` (0xB4F4) | opening a chest with a shot |
| `borracho` (0xB861) | being drunk |
| `enciende_el_canion` (0xB8FC) | lighting the cannon |
| `vuela_la_bala` (0xB93A) | the cannon shot |
| `saca_el_decimo_cofre` (0xB9EF) | the tenth chest |
| `sin_municion` (0xBA3E) | the fourteenth pistol |


## Checked

- The four decks, against what the game paints.
- Opening a chest, the cannon shot, the hatches, the traps, the fourteenth pistol, the map and the cheat.
- The colour routine, run by hand.

**Not checked:** we have not tried it on a real MSX, nor with a joystick. We have not played a whole game: each scene is reached by putting the pirate in place. The English edition was compared, not played. And nobody has heard these sounds next to the originals.

## Rebuilding it

Put your tape in the root as `blackbeard.tsx` and run `make`. With an MSX1 BIOS in the `MSX_BIOS` variable, `make imagenes`, `make gif`, `make sonidos` and `make test_juego` rebuild the rest.
