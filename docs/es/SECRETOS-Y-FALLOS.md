# Secretos y fallos

## El código fuente que se quedó en la cinta

En un hueco del pergamino, donde ya no hay letras ni trazos, sigue **un trozo del programa tal como lo escribieron**, con sus comentarios. Es parte del cargador (0xB9F8 de `pergamino.asm`). Empieza a mitad de una frase:

```
trasla  equ 4   ;ldir:  dw desde,hasta,longitud
copy    equ 5   ;copia una pantalla modo spectrum a msx: dw direccion def.
jsr     equ 6   ;salto a subrutina: dw direccion de salto
scr     equ 7   ;screen mode:   db modo (debe estar paginada la rom)
return  equ 8   ;sale del cargador

tabsal: dw busram,ponram,ponrom,cargar,ldiram,ldivr,subrut,screen
```

Coincide orden por orden con el programa que hay en la cinta, así que en `interprete.asm` hemos usado **sus nombres**. *(Faltan algunas letras, comidas por ceros; las hemos repuesto.)*

Al lado hay más restos: los mensajes del **MS-DOS** del ordenador en el que trabajaban, y el final de una partitura escrita con palabras: `octava 1, sol 64, octava 2, do 64, fin`.

## Las teclas de los programadores

Para probar el juego tenían teclas propias, y **siguen dentro**. Todas pasan por una rutina de dos instrucciones, en 0x38D9, que contesta siempre que no se ha pulsado nada.

Con un solo byte vuelven: hay que escribir **0xC9 en 0x38D9**. Hemos comprobado que entonces **la D pasa de hora**.

Hay además **diez huecos para guardar la partida** y un **grabador**: apuntaba las teclas de una partida entera y la volvía a jugar solo. En nuestra prueba no han funcionado: al recuperar una partida de un hueco, el juego se cuelga.

## La música, en el tono del Amstrad

La tabla de notas empieza en 3822. Con el reloj de 1 MHz del Amstrad CPC, eso es un do. En el MSX, que va a 1,79 MHz, **da otra nota, diez semitonos más arriba**. Pasa con todas, así que la melodía se reconoce, pero suena aguda.

Existe una versión de la cinta corregida por aficionados. Cambia esas doce notas y baja la octava de algunos pasajes.

## El libro está a la vista

**El libro envenenado está en la mesa de Venancio desde el primer día**, al lado del pergamino, y se puede coger. Lo hemos hecho. Eso sí: sin guantes, llevarlo encima mata.

## Un juego con tres ordenadores dentro

- Las losetas están guardadas **como las pantallas del Amstrad CPC**, a dos bits por punto. Al empezar, el juego las convierte.
- La rutina de los pergaminos **calcula direcciones de la pantalla del Amstrad** y pasa cada una a la del MSX, punto a punto.
- Los colores de la pantalla de carga y del marcador son **los del Spectrum**, con una tabla para traducirlos.
- Queda hasta una instrucción que prepara el puerto de memoria del **Spectrum de 128 KB**, y no lo usa.

## Una falta de ortografía

El tercer día, el abad teme «que **se halla** cometido otro crimen».

## Lo que hay y nadie usa

- Dos rutinas para colocar objetos que nadie llama: el pergamino en la celda del abad y la primera llave.
- El número del espejo se sortea entre cuatro, y si sale el 0 se cambia por el 1. Por eso **IXX sale el doble de veces** que los otros.
