#!/usr/bin/env python3
"""Las frases del juego (0x8500), descomprimidas con su diccionario (0x8A00) igual que lo hace 0x314D.

Cada byte es una palabra del diccionario. 0xF9 delante: va pegada a la anterior, sin espacio. 0xFA a 0xFE: un signo de la tabla 0x2E1E.
0xFF: fin de la frase. En el diccionario, la ultima letra de cada palabra lleva el bit 7.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
FRASES, DICCIONARIO, SIGNOS, VOCES = 0x8500, 0x8A00, 0x2E1E, 0x5146
# los signos no son ASCII: salen de mirar su dibujo en la letra
LETRA = {0x57: "\u00d1", 0x40: "\u00bf", 0x3F: "?", 0x3B: ";", 0x3D: ".", 0x3C: ","}   # la W esta dibujada como una N con tilde


PALABRAS_BUENAS = 0xEF                                       # detras hay bytes que ninguna frase pide


def palabras():
    r, a, p = [], DICCIONARIO, ""
    while len(r) < PALABRAS_BUENAS:
        p += LETRA.get(M[a] & 0x7F, chr(M[a] & 0x7F))
        if M[a] & 0x80:
            r.append(p)
            p = ""
        a += 1
    return r, a


CUANTAS = 56


def crudas():
    r, a = [], FRASES
    for _ in range(CUANTAS):
        b = a
        while M[b] != 0xFF:
            b += 1
        r.append(M[a:b])
        a = b + 1
    return r, a


PALABRAS, FIN_DICCIONARIO = palabras()


def frase(f):
    t, i = "", 0
    while i < len(f):
        c = f[i]
        i += 1
        if c >= 0xFA:
            t += LETRA.get(M[SIGNOS + c - 0xFA] & 0x7F, "[%02X]" % M[SIGNOS + c - 0xFA])
        elif c == 0xF9:
            t += PALABRAS[f[i]]
            i += 1
        else:
            t += " " + PALABRAS[c]
    return t.strip().replace("\u00bf ", "\u00bf").replace(" \u00bf ", " \u00bf")


if __name__ == "__main__":
    import sys
    sys.stdout.reconfigure(encoding="utf-8")
    f, fin = crudas()
    for n, x in enumerate(f):
        print("%02X %s %s" % (n, chr(M[VOCES + n]), frase(x)))
    t = sum(len(frase(x)) + 1 for x in f)
    print("%d frases, %d bytes; diccionario: %d palabras, %d bytes; escritas serian %d letras" % (len(f), fin - FRASES, len(PALABRAS), FIN_DICCIONARIO - DICCIONARIO, t))
