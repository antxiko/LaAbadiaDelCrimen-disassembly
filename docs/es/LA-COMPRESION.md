# La compresión

El juego usa 64 KB de memoria: programa, gráficos, 92 pantallas, tres plantas de suelo, 56 frases y seis personajes que piensan. No hay un compresor general. **Cada cosa se guarda con el truco que mejor le va.**

| | Guardado | Desplegado | |
|---|---|---|---|
| Las 92 pantallas | 8.465 bytes, más 2.321 de materiales | 471.040 bytes | 44 veces menos |
| El suelo de las tres plantas | 2.283 bytes | 24.064 casillas | 10 veces menos |
| Las 56 frases | 2.181 bytes | 3.260 letras | un tercio menos |
| Los siete monjes | 1.425 bytes | 9.520 bytes | 7 veces menos |

*«Desplegado» es lo que ocuparían las pantallas como dibujos de 5.120 bytes, el suelo a un byte por casilla y cada monje con todas sus figuras.*

## Las pantallas: programas

Una pantalla ocupa **92 bytes de media**; la más corta, 47, y la más larga, 167. Solo dice qué materiales lleva. Se cuenta entero en [EL LENGUAJE DE LOS DECORADOS](LOS-DECORADOS.html).

Antes de pintarla se despliega en 1.920 bytes: 20 filas de 16 sitios, con dos losetas y sus profundidades en cada uno. **Todo sale de 256 losetas de 32 bytes**.

## El suelo: bloques

Por debajo de cada pantalla hay otro mapa que no se ve: **la altura de cada casilla**. Con él saben los monjes por dónde andar. Guardado casilla a casilla no cabría, así que son 542 bloques:

| | |
|---|---|
| Byte 1 | 4 bits de altura, 3 de forma y 1 que dice si el tamaño va en un byte o en dos |
| Bytes 2 y 3 | X e Y |
| Byte 4, y a veces 5 | Ancho y alto, menos uno |

Un bloque liso rellena un rectángulo. Los otros cuatro son **rampas**: suben o bajan un escalón por casilla.

Las rampas esconden un truco. La tabla de 0x2E2B no guarda números, guarda **instrucciones del procesador**: «suma uno», «resta uno» o «nada». El juego las escribe dentro de su propio bucle y así no tiene que preguntar en cada casilla.

Se despliega solo un cuadro de 24 x 24 casillas alrededor de la pantalla.

## Las frases: un diccionario

Cada frase es una lista de palabras, a **un byte por palabra**. Las palabras están una sola vez en un diccionario de 239, y la última letra de cada una lleva un bit de más: así no hace falta decir dónde acaba.

- `F9` pega un final a la palabra de antes.
- De `FA` a `FE` son los signos de puntuación.
- La eñe es la W, cambiada en la letra.

| | |
|---|---|
| Diccionario | 1.257 bytes |
| Las 56 frases | 924 bytes |

## Los monjes: cuerpos compartidos

Los siete monjes comparten **un solo hábito**: ocho dibujos de medio cuerpo, 725 bytes. De cada uno se guardan dos caras, de frente y de perfil, de 50 bytes. El juego pega la cara encima del hábito mientras pinta.

Los que miran al otro lado no están guardados. Al empezar **se calcula una tabla con cada byte del revés**, y con ella se da la vuelta a los dibujos.

## Lo que no está comprimido

Las losetas, las letras y los dibujos de Guillermo y Adso van tal cual. Tampoco hay compresión en la cinta: las cifras de este juego salen de **no guardar nada dos veces**.
