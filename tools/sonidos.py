#!/usr/bin/env python3
"""La musica y los efectos: se ejecuta el motor de sonido del juego una vez por interrupcion, a 50 Hz, se apunta lo que escribe en el PSG
y se sintetiza. Las dos musicas de los pergaminos van con su propio motor, igual que el del juego, que alli toca una interrupcion si y otra no.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
# fichero: la rutina del juego que lo pide
SONIDOS = {"viene": 0x519E, "campana": 0x51A3, "llamada": 0x51A8, "espejo_son": 0x5194, "pasos": 0x5199, "puerta": 0x51AD, "puerta_otra": 0x51B2, "voz": 0x51B7, "coge": 0x51BC,
           "deja": 0x51C6, "celda_severino": 0x51C1}
CANALES, FIN, TOCA = 0x5278, 0x52CB, 0x52E3
P_CANALES, P_FIN, P_TOCA, P_EMPIEZA, P_CALLA = 0xA819, 0xA86C, 0xA89C, 0xA884, 0xAB9D


def _graba(g, toca, a, b, estados, tope, vuelta):
    g.z.iff = 0
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        e = bytes(g.mem[a:b])
        if e in vistos and vuelta:
            return out, vistos[e]
        vistos[e] = k
        g.llama(toca)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
        if not any(g.mem[x] & 1 for x in estados):
            return out, None
    raise RuntimeError("no acaba")


def graba(n):
    """([escrituras de cada interrupcion], por cual vuelve a empezar o None, interrupciones por segundo)"""
    if n.startswith("pergamino"):
        g = P.pergamino()
        with open(os.path.join(RAIZ, "work", ("final" if n.endswith("final") else "pergamino") + ".raw"), "rb") as f:
            d = f.read()
        g.mem[0x8000:0xC000] = d
        if n.endswith("final"):
            g.mem[0x8000:0x8400] = d[0x400:0x800]
        g.llama(P_CALLA)
        g.llama(P_EMPIEZA)
        return _graba(g, P_TOCA, P_CANALES, P_FIN, (0xA835, 0xA84D, 0xA865), 25 * 600, True) + (25,)
    g = P.partida()
    P.vueltas(g, 5)
    g.llama(0x55D8)
    for x in (0x5294, 0x52AC, 0x52C4):
        g.mem[x] = 0
    g.llama(SONIDOS[n])
    return _graba(g, TOCA, CANALES, FIN, (0x5294, 0x52AC, 0x52C4), 50 * 60, True) + (50,)


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)
    for n in ("pergamino", "pergamino_final") + tuple(SONIDOS):
        cu, v, hz = graba(n)
        if hz == 25:                                          # a 50 por segundo, para la sintesis
            cu, v = [x for c in cu for x in (c, [])], None if v is None else 2 * v
        todo, fundido = desarrolla(cu, v, hz=50, fundido=4.0)
        w = sintetiza(todo, hz=50, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=50)
        print("%-16s %6.2f s, vuelve a %s, %d bytes" % (n, len(cu) / 50, v, os.path.getsize(os.path.join(d, n + ".mp3"))), flush=True)


if __name__ == "__main__":
    main(sys.argv[1])
