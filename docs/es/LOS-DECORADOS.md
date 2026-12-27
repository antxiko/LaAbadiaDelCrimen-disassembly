# El lenguaje de los decorados

En la cinta no hay ni una pantalla dibujada. Cada una es **un programa**: una lista de piezas que se ponen una detrás de otra.

![una pantalla que se construye](../imagenes/construye.gif)

*La iglesia: 21 piezas, en el orden en que las pone el juego.*

Hay dos niveles. La **pantalla** dice qué materiales lleva, dónde y de qué tamaño. Y cada **material** es a su vez un programa que sabe dibujarse.

## La pantalla: una lista de piezas

Tres bytes por pieza, o cuatro:

| Byte | |
|---|---|
| 1 | El material, por dos. El bit que sobra dice si hay cuarto byte |
| 2 | 5 bits para la X y 3 para el **ancho** |
| 3 | 5 bits para la Y y 3 para el **largo** |
| 4 | La altura, si hace falta: con ella se calcula la profundidad, para que los personajes pasen por delante o por detrás |

Un `FF` acaba la lista.

### Una pantalla entera

La **2E**, la más corta: 47 bytes.

![la pantalla 2E](../imagenes/p_2e.png)

| Bytes | Material | X | Y | Ancho | Largo | Altura |
|---|---|---|---|---|---|---|
| `1A 95 FD` | 0D, suelo | 21 | 29 | 4 | 7 | - |
| `1A E8 79` | 0D, suelo | 8 | 25 | 7 | 3 | - |
| `1E 30 51` | 0F, suelo | 16 | 17 | 1 | 2 | - |
| `0D B7 14 02` | 06, columnata, al otro lado | 23 | 20 | 5 | 0 | 2 |
| `91 47 F3 02` | 48, muro | 7 | 19 | 2 | 7 | 2 |
| `8F 47 EF 0A` | 47, muro | 7 | 15 | 2 | 7 | 10 |
| `0D 97 AD 14` | 06, columnata, al otro lado | 23 | 13 | 4 | 5 | 20 |
| `0A 48 6B` | 05, columnata | 8 | 11 | 2 | 3 | - |
| `80 D0 2E` | 40, muro con esquina | 16 | 14 | 6 | 1 | - |
| `27 25 3B 02` | 13, arcos | 5 | 27 | 1 | 1 | 2 |
| `29 58 3F 02` | 14, arcos, al otro lado | 24 | 31 | 2 | 1 | 2 |
| `8E 06 DC` | 47, muro | 6 | 28 | 0 | 6 | - |
| `18 4A 19` | 0C, escalones | 10 | 25 | 2 | 0 | - |

*Se cuenta en losetas de 16 x 8 puntos. Lo que se ve va de la 8 a la 23 en X y de la 8 a la 27 en Y: las piezas pueden empezar fuera.*

## Los materiales

![los materiales](../imagenes/materiales.png)

*Los 82 que usa el juego, cada uno como sale la primera vez con ese tamaño. El 01 es el muro y el 0F, el suelo que más se repite.*

Un material son **doce losetas y un programa**. El ancho y el largo no son puntos: son las veces que repite cada cosa. Con un mismo programa salen muros, columnatas y suelos de cualquier medida.

## Las órdenes

| Orden | Rutina | Qué hace |
|---|---|---|
| `FF` | 0x15D4 | Fin |
| `FE` | 0x1633 | Repite tantas veces como el ancho |
| `FD` | 0x1640 | Repite tantas veces como el largo |
| `FC` | 0x1671 | Guarda la posición |
| `FB` | 0x1675 | Vuelve a la posición guardada |
| `FA` | 0x1679 | Fin de la repetición |
| `F9` | 0x1689 | Pinta losetas hacia arriba |
| `F8` | 0x1697 | Pinta losetas hacia la derecha |
| `F7` | 0x16E3 | Guarda una expresión en una variable |
| `F6` | 0x15F1 | Baja una |
| `F5` | 0x15F4 | Una a la derecha |
| `F4` | 0x15F7 | Sube una |
| `F3` | 0x15FA | Una a la izquierda |
| `F2` | 0x15FD | Suma una expresión a Y |
| `F1` | 0x1608 | Suma una expresión a X |
| `F0` | 0x1619 | Ancho más uno |
| `EF` | 0x1613 | Largo más uno |
| `EE` | 0x1625 | Ancho menos uno |
| `ED` | 0x161F | Largo menos uno |
| `EC` | 0x1756 | Llama a otro material y vuelve |
| `EB` | 0x1690 | Pinta losetas hacia la izquierda |
| `EA` | 0x1743 | Salta a otro sitio |
| `E9` | 0x172F | Del revés: todo lo que sigue, en espejo |
| `E8` | 0x172F | Lo mismo que E9 |
| `E7` | 0x172F | Lo mismo que E9 |
| `E6` | 0x172F | Lo mismo que E9 |
| `E5` | 0x172F | Lo mismo que E9 |
| `E4` | 0x174C | Llama a otro material, pero con las losetas de este |

Los programas tienen **17 variables**, que se nombran con un byte:

| | |
|---|---|
| `61` a `6C` | Las doce losetas |
| `6D` y `6E` | El ancho y el largo |
| `6F` | La altura |
| `70` y `71` | La profundidad, en cada dirección |

En una expresión, un byte menor que `60` es un número, `82 n` es el número n y `84` cambia el signo de lo que se lleva sumado. Después de cada loseta puede ir `80`, que la pinta y sigue, `81`, que la pinta sin moverse, o la cuenta de veces.

## Un material, línea a línea

El muro (01) ocupa 23 bytes:

| Bytes | |
|---|---|
| `F7 71 01 6E 6E 84 71` | Profundidad Y = profundidad Y - (1 + largo + largo) |
| `EF` | Largo más uno |
| `FD` | Repite tantas veces como el largo: |
| `FC` | guarda la posición |
| `F9 61` | pinta la loseta 1 y sube |
| `FE F9 62 FA` | tantas veces como el ancho: loseta 2 y sube |
| `F9 63` | loseta 3 y sube |
| `FB F5 F4` | vuelve abajo, una a la derecha y una arriba |
| `FA` | fin de la repetición |
| `FF` | fin |

**El muro del otro lado (02) son cuatro bytes**: `E9 EA 11 0F`. «Del revés, y sigue en el muro». Lo que se dibuja hacia la derecha sale hacia la izquierda, y las dos profundidades se cambian.

## Dos capas por loseta

En cada sitio caben dos losetas, una detrás y otra delante, **cada una con su profundidad**. Al poner una tercera, la de delante pasa atrás. Cuando un personaje se mueve, el juego vuelve a pintar solo esa zona, y entre el suelo y el muro mete la figura donde le toca.

![una pantalla nueva](../imagenes/pantalla.gif)

*Una vez montada, la pantalla se enseña de golpe, abriéndose desde el centro.*

## Comprobado

Hemos escrito el intérprete aparte, en Python (`tools/formatos.py`), y dibujado con él las 92 pantallas. Frente a lo que pinta el juego hay **0 puntos distintos** en 91. En la 72 hay 500: son los del espejo, que el juego cierra al empezar cambiando un byte de su programa.
