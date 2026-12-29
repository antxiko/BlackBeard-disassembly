# Secrets and bugs

## The ship was in colour

[![the main deck in colour](imagenes/cubierta_color_peq.png)](imagenes/cubierta_color.png)

*The main deck with the colours the tape carries. For the exact shades we used the game's own table, with brightness on.*

The game is shown **in black and white**. But every piece of scenery stores its colours, and the plan says which ones to change so that the same barrel comes out green or brown.

And there is more: the program **works out those colours on every turn** and leaves them in memory. The one thing it does not do is send them to the screen.

The routine that would send them is inside (0x9BC5) and **nothing calls it**. We ran it by hand: it is half finished. It looks up the same colour twice and paints the ink the same as the paper, so you would get blotches. Why it was left like that, the tape does not say.

## Infinite lives

Press **U, X, Y and Z at the same time** during the game. The program changes its own instruction that takes lives away, and stops taking them until you load it again.

## Out of ammunition, with thirty bullets

![the message](imagenes/sin_municion.gif)

*Thirteen pistols are taken as picked up. The pirate picks up the fourteenth, with the keys.*

There are fourteen pistols on the ship. If you pick up the last one and there is any chest left to open, the game **ends on the spot**: TE QUEDASTE SIN MUNICION, "you ran out of ammunition". Never mind that the pistol has just given you thirty bullets. The game counts pistols, not bullets.

**The advice:** do not pick up the fourteenth until all nine chests are open.

## The bottles look the same

![drunk](imagenes/borracho.gif)

*He was made drunk. The only key pressed is P, which goes right.*

Of the fifteen bottles on the ship, eight fill up your strength and **seven get you drunk**: eleven seconds of walking wherever he feels like. Both carry **the same drawing**. There is no way to tell.

## The ending

![the ending](imagenes/el_final.gif)

*The nine chests are taken as open and the enemies as dead. The pirate walks to the map.*

![the treasure island](imagenes/isla_del_tesoro.png)

It says EL CODICIADO MAPA DEL TESORO ESTA PORFIN EN TU PODER, "the coveted treasure map is in your hands at last", with a spelling mistake. Press a key and another game starts.

## The English edition

It was published by Kixx, and it is **the same program**: only the texts and the lettering on the panel change. It keeps the bug with the pistols, and adds a mistake of its own: THE TREASURE MAP IN IN YOURS HANDS.

## Leftovers

- A copy of the routine that reads the tape (0xA5CF), no longer needed.
- A tidy way out of the game (0xB00C) that nothing reaches.
