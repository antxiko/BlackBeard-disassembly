#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Black Beard'
EDITOR = 'Topo Soft'
ANIO = 1988
REPOSITORIO = 'https://github.com/antxiko/BlackBeard-disassembly'
SHA1 = '742e79901e6780ad4e79f1ab6156a01edcefe94f'
TAM = 56161
CODIGO = 11438
DATOS = 44723
RUTINAS = 654
INSTRUCCIONES = 5915
COMENTARIOS = 4823


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Black Beard</em> es un juego de Topo Soft de 1988 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Black Beard</em> is a 1988 Topo Soft game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Black Beard - desensamblado comentado',
        'claim': 'Un barco pirata en <b>blanco y negro</b> que lleva <b>todos sus colores dentro</b> y nunca los ense&ntilde;a. '
                 'Con las cuatro plantas enteras, <b>vidas infinitas</b> con cuatro teclas y <b>una pistola que te hace '
                 'perder</b>.',
        'ficha': ['Topo Soft - <b>1988</b>',
                  '<b>un</b> jugador',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>742e7990...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Black Beard - commented disassembly',
        'claim': 'A pirate ship in <b>black and white</b> that carries <b>all its colours inside</b> and never shows them. With '
                 'all four decks whole, <b>infinite lives</b> with four keys, and <b>a pistol that makes you lose</b>.',
        'ficha': ['Topo Soft - <b>1988</b>', '<b>one</b> player', '<b>tape</b>', '<b>MSX</b>, 64 KB', 'Dump <b>742e7990...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'keys, chests and how to finish it',
   'teclas, cofres y c&oacute;mo se acaba'),
  ('THE-SHIP.html',
   'EL-BARCO.html',
   'The ship',
   'El barco',
   'the four decks, also in colour',
   'las cuatro plantas, tambi&eacute;n en color'),
  ('THE-CHARACTERS.html',
   'LOS-PERSONAJES.html',
   'The characters',
   'Los personajes',
   'you and the boarders',
   't&uacute; y los que te abordan'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'one tune and eight effects',
   'una m&uacute;sica y ocho efectos'),
  ('THE-TEXTS.html', 'LOS-TEXTOS.html', 'The texts', 'Los textos', 'everything it says, translated', 'todo lo que dice')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden colour and the fatal pistol',
   'el color escondido y la pistola fatal')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'how it is made', 'c&oacute;mo est&aacute; hecho')]]

VIEJAS = {}

LOGOTIPO = 'pantalla_carga.png'
