# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `742e79901e6780ad4e79f1ab6156a01edcefe94f` |
| Bytes en los listados | 56.161 |
| Código | 11.438 bytes |
| Datos, todos con nombre | 44.723 bytes |
| Instrucciones | 5.915, comentadas 4.823: el 81,5 % |

Reensamblados, los siete listados dan **la cinta entera, byte a byte**.

A mano van los nombres de las rutinas, de las variables y de los datos. Casi todos los comentarios los escribe un programa nuestro a partir de esos nombres.

## Los listados

| | |
|---|---|
| `topo.asm` | la presentación de Topo Soft |
| `cargador.asm`, `ranuras.asm` | leen la cinta y buscan la RAM |
| `pantalla.asm` | la pantalla de carga |
| `bajo.asm` | las losetas del barco y las figuras |
| `medio.asm` | más figuras, el marcador y la isla del tesoro |
| `juego.asm` | el programa y los planos |

![la presentación](../imagenes/presentacion.gif)

## El barco, por losetas

Cada planta es una rejilla de losetas de 32 por 32 puntos, dieciocho a lo alto. Hay **62 losetas distintas**. En cada casilla van dos números: los colores y qué loseta es. Un bit dice si va boca abajo, y así las bordas de arriba y de abajo son la misma.

En cada vuelta el juego **monta la ventana entera** en la memoria, siete por siete losetas, pinta encima las figuras y la copia a la pantalla.

## Un programa que se retoca

- Para correr una figura los puntos que hagan falta, el programa **cambia un salto** y entra a mitad de una ristra de instrucciones.
- Al cambiar de planta, la imagen se abre como una ventana desde el pirata. Los límites se van escribiendo dentro de las propias comparaciones.

## El azar

Los dados salen de **leer la memoria fija del MSX**: cada tirada mezcla dos bytes de ella y salta a otro sitio.

| En `juego.asm` | |
|---|---|
| `una_vuelta` (0x9317) | una vuelta entera de la partida |
| `truco_de_las_vidas` (0x936A) | el truco de las vidas |
| `monta_la_ventana` (0x983D) | montar la ventana desde el plano |
| `manda_los_colores` (0x9BC5) | los colores que nadie manda |
| `abre_la_ventana` (0xA6AB) | la ventana que se abre al cambiar de planta |
| `numero_al_azar` (0xAECC) | los dados |
| `mueve_a_los_enemigos` (0xB228) | mover a los enemigos |
| `mira_si_da_en_un_cofre` (0xB4F4) | abrir un cofre de un tiro |
| `borracho` (0xB861) | la borrachera |
| `enciende_el_canion` (0xB8FC) | encender el cañón |
| `vuela_la_bala` (0xB93A) | el cañonazo |
| `saca_el_decimo_cofre` (0xB9EF) | el décimo cofre |
| `sin_municion` (0xBA3E) | la pistola catorce |


## Comprobado

- Las cuatro plantas, contra lo que pinta el juego.
- Abrir un cofre, el cañonazo, las escotillas, las trampas, la pistola catorce, el mapa y el truco.
- La rutina de los colores, ejecutada a mano.

**Sin comprobar:** no lo hemos probado en un MSX de verdad, ni con joystick. No hemos jugado una partida entera: a cada escena se llega poniendo al pirata en su sitio. La edición inglesa la hemos comparado, no jugado. Y nadie ha oído estos sonidos al lado de los originales.

## Rehacerlo

Pon tu cinta en la raíz como `blackbeard.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
