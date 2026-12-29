# Secretos y fallos

## El barco estaba en color

[![la cubierta en color](../imagenes/cubierta_color_peq.png)](../imagenes/cubierta_color.png)

*La cubierta con los colores que lleva la cinta. Para el tono exacto hemos usado la tabla del propio juego, con el brillo puesto.*

El juego se ve **en blanco y negro**. Pero cada trozo del decorado guarda sus colores, y el plano dice cuáles cambiar para que un mismo barril salga verde o marrón.

Y hay más: el programa **calcula esos colores en cada vuelta** y los deja en la memoria. Lo único que no hace es mandarlos a la pantalla.

La rutina que los mandaría está dentro (0x9BC5) y **nadie la llama**. La hemos ejecutado a mano: está a medio hacer. Busca dos veces el mismo color y pinta la tinta igual que el papel, así que saldrían manchas. Por qué se dejó así, la cinta no lo dice.

## Vidas infinitas

Pulsa **U, X, Y y Z a la vez** durante la partida. El programa se cambia a sí mismo la instrucción que resta vidas, y ya no la resta más hasta que lo cargues de nuevo.

## Sin munición, con treinta balas

![el aviso](../imagenes/sin_municion.gif)

*Se dan por cogidas trece pistolas. La catorce la coge el pirata, con las teclas.*

Hay catorce pistolas en el barco. Si coges la última y te queda algún cofre por abrir, la partida **se acaba en el acto**: TE QUEDASTE SIN MUNICION. Da igual que la pistola te acabe de dar treinta balas. El juego cuenta pistolas, no balas.

**El consejo:** no cojas la catorce hasta haber abierto los nueve cofres.

## Las botellas son iguales

![borracho](../imagenes/borracho.gif)

*Se le ha puesto borracho. Solo se está pulsando la P, la de ir a la derecha.*

De las quince botellas del barco, ocho te llenan la fuerza y **siete te emborrachan**: once segundos andando hacia donde le parece. Las dos llevan **el mismo dibujo**. No hay forma de saberlo.

## El final

![el final](../imagenes/el_final.gif)

*Se dan por abiertos los nueve cofres y por muertos los enemigos. El pirata anda hasta el mapa.*

![la isla del tesoro](../imagenes/isla_del_tesoro.png)

Dice "ESTA PORFIN EN TU PODER", con *por fin* junto. Al pulsar una tecla empieza otra partida.

## La edición inglesa

La publicó Kixx, y es **el mismo programa**: solo cambian los textos y el letrero del marcador. Conserva el fallo de las pistolas, y estrena una errata: THE TREASURE MAP IN IN YOURS HANDS.

## Restos

- Una copia de la rutina de leer la cinta (0xA5CF) que ya no hace falta.
- Una salida ordenada del juego (0xB00C) a la que nada llega.
