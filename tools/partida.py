#!/usr/bin/env python3
"""Puntos de partida para las escenas, los sonidos y las pruebas: la cinta cargada una vez y las fotos de la maquina que salen de ahi."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, PERGAMINO, VUELTA, Maquina  # noqa: E402

BASE = {}
G = None
GUILLERMO, ADSO, MALAQUIAS, ABAD, BERENGARIO, SEVERINO = (0x2577 + 15 * i for i in range(6))
DIA, HORA, OBSEQUIUM, PANTALLA = 0x22C1, 0x22C2, 0x22C0, 0x22FE


def _foto(n):
    global G
    if n not in BASE:
        G = g = Maquina().carga(hasta=PERGAMINO)
        BASE["pergamino"] = g.guarda()
        for _ in range(50):
            g.un_cuadro()
        g.pulsa("espacio")
        g.lee_cinta(INICIO)
        g.pulsa()
        BASE["cargado"] = g.guarda()
        for _ in range(300):
            g.un_cuadro()
        BASE["espera"] = g.guarda()
        g.hasta_pc(VUELTA)
        BASE["partida"] = g.guarda()
    return G.vuelve(BASE[n])


def pergamino():
    """El pergamino del principio, a punto de empezar."""
    return _foto("pergamino")


def partida():
    """Dia 1, hora nona, en la entrada: a punto de dar la primera vuelta."""
    return _foto("partida")


def pon(g, ficha, x, y, z, mira=0):
    """Coloca a un personaje: lo quita del suelo donde estaba, cambia su ficha y olvida su camino."""
    v = g.guarda()
    g.vuelve(v)
    f = [0, mira, x, y, z, 0]
    for i, b in enumerate(f):
        g.mem[ficha + i] = b
    if ficha != GUILLERMO:
        g.mem[g.w(ficha + 12)] = 0x10
        g.mem[ficha + 9] = g.mem[ficha + 11] = 0


def vueltas(g, n=1, *teclas):
    if teclas:
        g.pulsa(*teclas)
    for _ in range(n):
        g.mem[0x3363] = 0                                     # que la camara siga con Guillermo
        g.hasta_pc(VUELTA)
    g.pulsa()
