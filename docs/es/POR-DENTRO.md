# Por dentro

## Las cifras

| | |
|---|---|
| Volcado | sha1 `2742f34059ffafcc69d1e5be39046e312821618f` |
| Bytes en los listados | 94.854 |
| Código | 22.401 bytes |
| Datos, todos con nombre | 72.453 bytes |
| Instrucciones | 12.105, comentadas 12.105: el 100,0 % |

Reensamblados, los cinco listados dan **la cinta original byte a byte**.

## La cinta

Son 104 KB, pero nunca están todos en la memoria. Van entrando por turnos y se pisan:

1. `cargador.asm` busca dónde tiene memoria el ordenador.
2. `interprete.asm` lee una **lista de ocho órdenes** que dice qué cargar y adónde.
3. La pantalla de carga, que se pinta y se tira.
4. `pergamino.asm`, con su música.
5. `juego.asm`, 60 KB, desde la dirección 0x0100 hasta la 0xF0FF. **Tapa hasta la memoria del sistema.**
6. `final.asm`, el segundo pergamino, que solo se lee si se acaba la aventura.

## El lenguaje de los monjes

Lo que hace cada monje no está escrito en código máquina: está en **un segundo lenguaje**, distinto del de los decorados. Dentro del programa, una instrucción de un byte dice «lo que sigue es una expresión».

Por ejemplo, el abad, al despertarse (0x6108):

```
cierto si (guillermo.x < 96) Y ((hora == 1) O (dia == 1))
        si no es cierto, salta
abad.estado = 11                 ; te echa
```

En la cinta, la primera línea son 11 bytes. Las variables son un byte cada una, y los signos van detrás de los números, como en las calculadoras antiguas.

Tiene una rareza: **cierto es 0**. Así, la «Y» es la instrucción *or* del procesador, y la «O», la instrucción *and*.

Todas las expresiones están traducidas en `juego.asm`.

| En `juego.asm` | |
|---|---|
| `busca_camino` (0x04FA) | buscar el camino |
| `orden_siguiente` (0x15C0) | el lenguaje de los decorados |
| `vuelta` (0x1B3A) | la vuelta principal |
| `expresion` (0x34A9) | el lenguaje de los monjes |
| `tecla_de_programador` (0x38D9) | las teclas anuladas |
| `cuanto_has_resuelto` (0x397D) | el tanto por ciento |
| `busca_en_rejilla` (0x3BB4) | el camino, casilla a casilla |
| `reflejo` (0x4E3D) | el reflejo en el espejo |
| `l_camara` (0x57CD) | la lógica: a quién sigue la cámara |
| `l_malaquias` (0x589A) | la lógica de Malaquías |
| `l_berengario` (0x5A7B) | la de Berengario, Bernardo y Jorge |
| `l_severino` (0x5D03) | la de Severino, y Jorge al final |
| `l_adso` (0x5EDE) | la de Adso |
| `l_hora` (0x6036) | lo que pasa al cambiar la hora |
| `l_abad` (0x6108) | la del abad |

## Cómo buscan el camino

Los monjes van solos a cualquier sitio de la abadía, y lo calculan en el momento:

1. Primero, **por pantallas**: con un plano de qué pantalla da a cuál, y qué puertas puede abrir cada uno.
2. Después, **casilla a casilla** dentro de la pantalla, hasta el borde por el que hay que salir.

Las dos búsquedas son la misma: ir llenando desde un lado hasta tocar el otro. La lista de casillas por mirar es **la propia pila del procesador**.

El camino se guarda en órdenes de uno a cinco bits: un 1 es «sigue recto», que es lo más corriente. Es costoso, y por eso **solo un personaje busca camino en cada vuelta**.

## El tiempo

Unas horas duran lo que se tarda en hacer algo; otras tienen un límite, contado en grupos de 256 vueltas del juego:

| Día | noche | prima | tercia | sexta | nona | vísperas | completas |
|---|---|---|---|---|---|---|---|
| 1 | - | - | - | - | - | - | - |
| 2 | - | - | 5 | - | 5 | - | - |
| 3 | - | - | 5 | - | 5 | - | - |
| 4 | 15 | - | - | - | 5 | - | - |
| 5 | 15 | - | 5 | - | - | - | - |
| 6 | 15 | - | 5 | - | 5 | - | - |
| 7 | 15 | - | - | - | 2 | - | - |

*El guion es «hasta que pase algo»: que acabe la misa, que te acuestes, que llegue alguien.*

## Comprobado

- Las 92 pantallas dibujadas con los datos, contra las del juego: iguales punto a punto, menos el espejo.
- Los planos, recorridos desde la entrada: **se llega a las 92 pantallas**.
- Las escenas del espejo, el veneno, el final y la vuelta de las teclas, ejecutadas en nuestro emulador.

**Sin comprobar:** no lo hemos jugado de principio a fin ni en un MSX de verdad.

## Rehacerlo

Pon tu cinta en la raíz como `abadia.tsx` y ejecuta `make`. Con la BIOS de un MSX1 en la variable `MSX_BIOS`, `make imagenes`, `make gif`, `make sonidos` y `make test_juego` rehacen lo demás.
