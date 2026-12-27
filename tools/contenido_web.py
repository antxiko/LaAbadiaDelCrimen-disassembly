#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'La Abadía del Crimen'
EDITOR = 'Opera Soft'
ANIO = 1987
REPOSITORIO = 'https://github.com/antxiko/LaAbadiaDelCrimen-disassembly'
SHA1 = '2742f34059ffafcc69d1e5be39046e312821618f'
TAM = 94854
CODIGO = 22401
DATOS = 72453
RUTINAS = 1933
INSTRUCCIONES = 12105
COMENTARIOS = 12105


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>La Abad&iacute;a del Crimen</em> es un juego de Opera Soft de 1987 para MSX. Todos los derechos sobre el juego '
       'siguen siendo de sus titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del '
       'original no se distribuye.',
 'en': '<em>La Abad&iacute;a del Crimen</em> is a 1987 Opera Soft game for the MSX. All rights in the game remain with their '
       'holders. This is preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'La Abad&iacute;a del Crimen - desensamblado comentado',
        'claim': 'Siete d&iacute;as, cinco muertos y un libro que nadie debe leer. Aqu&iacute; est&aacute; <b>la abad&iacute;a '
                 'entera en plano, con la salida del laberinto</b>, y <b>qu&eacute; hace cada monje a cada hora</b>. Y lo que '
                 'escond&iacute;a la cinta: <b>un trozo del c&oacute;digo fuente original, las teclas con las que probaban el '
                 'juego y por qu&eacute; la m&uacute;sica suena m&aacute;s aguda de lo que se escribi&oacute;</b>.',
        'ficha': ['Opera Soft - <b>1987</b>',
                  'Autor: <b>Paco Men&eacute;ndez</b>; gr&aacute;ficos: <b>Juan Delc&aacute;n</b>',
                  '<b>92</b> pantallas y <b>3</b> plantas',
                  '<b>cinta</b>',
                  '<b>MSX</b>, 64 KB',
                  'Volcado <b>2742f340...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos de la cinta</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro. A muchas escenas se llega escribiendo en la memoria el d&iacute;a, '
                 'la hora y el sitio de cada uno.'},
 'en': {'titulo': 'La Abad&iacute;a del Crimen - commented disassembly',
        'claim': 'Seven days, five dead and a book nobody must read. Here is <b>the whole abbey on a plan, with the way through '
                 'the labyrinth</b>, and <b>what every monk does at every hour</b>. And what the tape was hiding: <b>a piece of '
                 'the original source code, the keys used to test the game and why the music sounds higher than it was '
                 'written</b>.',
        'ficha': ['Opera Soft - <b>1987</b>',
                  'Author: <b>Paco Men&eacute;ndez</b>; graphics: <b>Juan Delc&aacute;n</b>',
                  '<b>92</b> screens and <b>3</b> floors',
                  '<b>tape</b>',
                  '<b>MSX</b>, 64 KB',
                  'Dump <b>2742f340...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the tape's own "
                 'data</b> or from <b>running it</b> on an emulator of ours. Many scenes are reached by writing the day, the '
                 "hour and everyone's position into memory."}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'the keys, the obsequium, the hours and saving',
   'las teclas, el obsequium, las horas y c&oacute;mo se guarda'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   'the three floors, the doors and the way through the labyrinth',
   'las tres plantas, las puertas y la salida del laberinto'),
  ('THE-SCREENS.html', 'LAS-PANTALLAS.html', 'The screens', 'Las pantallas', 'all 92, one by one', 'las 92, una a una'),
  ('THE-MONKS.html',
   'LOS-MONJES.html',
   'The monks',
   'Los monjes',
   'where each one goes and what makes them angry',
   'ad&oacute;nde va cada uno y qu&eacute; les enfada'),
  ('THE-SEVEN-DAYS.html',
   'LOS-SIETE-DIAS.html',
   'The seven days',
   'Los siete d&iacute;as',
   'the crimes, the objects, the mirror and the ending',
   'los cr&iacute;menes, los objetos, el espejo y el final'),
  ('THE-PHRASES.html',
   'LAS-FRASES.html',
   'The phrases',
   'Las frases',
   'the 56 lines and the two parchments',
   'las 56 frases y los dos pergaminos'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'the music and eleven sounds in MP3',
   'las m&uacute;sicas y once sonidos en MP3')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   "the lost source code, the programmers' keys and the wrong notes",
   'el c&oacute;digo fuente perdido, las teclas de los programadores y las notas cambiadas')],
 [('THE-SCENERY.html',
   'LOS-DECORADOS.html',
   'The scenery language',
   'El lenguaje de los decorados',
   '28 orders and 82 materials to draw an abbey',
   '28 &oacute;rdenes y 82 materiales para dibujar una abad&iacute;a'),
  ('THE-COMPRESSION.html',
   'LA-COMPRESION.html',
   'The compression',
   'La compresi&oacute;n',
   'how a whole abbey fits in 64 KB',
   'c&oacute;mo cabe una abad&iacute;a entera en 64 KB'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   "the tape, the monks' language and how they find their way",
   'la cinta, el lenguaje de los monjes y c&oacute;mo buscan el camino')]]

VIEJAS = {}

LOGOTIPO = 'carga.png'
