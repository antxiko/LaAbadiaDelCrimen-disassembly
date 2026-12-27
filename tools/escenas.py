#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

Para llegar a cada escena se escribe en la memoria el dia, la hora y el sitio de cada uno; TOCADO dice que en cada una.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402
from maquina import VUELTA  # noqa: E402

PASO = [(1, 0), (0, -1), (-1, 0), (0, 1)]                    # lo que avanza segun hacia donde mira


class Camara:
    def __init__(self, g, cada=1):
        self.g, self.im, self.t, self.k, self.cada = g, [], [], 0, cada

    def foto(self):
        if self.k % self.cada == 0:
            i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)
            if not self.im or (i != self.im[-1]).any():
                self.im.append(i.copy())
                self.t.append(self.k)
        self.k += 1

    def cuadros(self, n):
        for _ in range(n):
            self.g.un_cuadro()
            self.foto()

    def vueltas(self, n=1, *teclas, quieto=True, hasta=None):
        """n vueltas del juego con esas teclas. quieto: que la camara no se vaya con otro. hasta: para antes si se cumple."""
        self.g.pulsa(*teclas)
        for _ in range(n):
            if quieto:
                self.g.mem[0x3363] = 0
            for _ in range(200):                              # al acabar la partida ya no vuelve
                if self.g.un_cuadro(VUELTA) == VUELTA:
                    break
                self.foto()
            else:
                break
            if hasta and hasta(self.g):
                break
        self.g.pulsa()
        return self

    def corta(self):
        """Lo de antes no cuenta."""
        self.im, self.t, self.k = [], [], 0
        return self

    def recorre(self, ruta):
        """Sigue un camino de casillas."""
        for a, b in tramos(ruta):
            d = PASO.index((np.sign(b[0] - a[0]), np.sign(b[1] - a[1])))
            self.mira(d)
            q = (lambda g: (x(g) - b[0]) * PASO[d][0] >= 0) if PASO[d][0] else (lambda g: (y(g) - b[1]) * PASO[d][1] >= 0)
            self.vueltas(3 * (abs(b[0] - a[0]) + abs(b[1] - a[1])) + 6, "arriba", hasta=q)

    def mira(self, d):
        """Guillermo se gira hasta mirar hacia d."""
        while (self.g.mem[0x2578] - d) & 3:
            self.vueltas(1, "izquierda" if (d - self.g.mem[0x2578]) & 3 != 3 else "derecha")
            self.vueltas(1)

    def anda(self, d, hasta, tope=400):
        """Anda hacia d hasta que se cumpla."""
        self.mira(d)
        self.vueltas(tope, "arriba", hasta=hasta)

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[min(60000, 10 * (b - a)) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        return len(ims), self.k / 50


def tramos(ruta):
    """Las rectas del camino."""
    r = [ruta[0]]
    for p, q, s in zip(ruta, ruta[1:], ruta[2:]):
        if (q[0] - p[0], q[1] - p[1]) != (s[0] - q[0], s[1] - q[1]):
            r.append(q)
    r.append(ruta[-1])
    return list(zip(r, r[1:]))


def x(g):
    return g.mem[0x2579]


def y(g):
    return g.mem[0x257A]


def callado(g):
    return not g.mem[0x22E2]


def dice(n):
    """Se cumple cuando empieza la frase n."""
    from frases import crudas
    f = crudas()[0][n]
    return lambda g: g.mem[0x22E2] and bytes(g.mem[g.w(0x22DF) - 1:g.w(0x22DF) + len(f) - 1]) == bytes(f)


def lampara(g):
    g.mem[0x2571] = 0x80
    g.mem[0x2334] |= 0x80
    g.mem[0x335B] = 1


def al_dia(g, d, h):
    """Cambia el dia y la hora con la rutina del propio juego (0x4FA4), y hace lo que pasa al empezar esa hora."""
    g.mem[P.DIA], g.mem[P.HORA] = d, h
    g.llama(0x4FA4)
    g.mem[0x3365] = 9
    P.vueltas(g, 2)


def e_pergamino():
    g = P.pergamino()
    c = Camara(g, 5)
    c.cuadros(50 * 45)
    return c


def e_llegada():
    g = P.partida()
    P.vueltas(g, 3)
    c = Camara(g, 2)
    c.anda(1, lambda g: g.mem[0x22E2])
    c.vueltas(120, hasta=callado)
    return c


def e_visita():
    """La camara se va con el abad si Guillermo se queda quieto."""
    g = P.partida()
    P.vueltas(g, 3)
    c = Camara(g, 2)
    c.anda(1, lambda g: g.mem[0x22E2])
    P.vueltas(g, 200)
    c = Camara(g, 2)
    c.vueltas(230, quieto=False)
    return c


def reune(g, sitio, donde):
    """Los monjes, cada uno en su sitio; sitio: el numero de cada tabla, abad incluido."""
    for ficha, tabla, n in ((P.ADSO, 0x33E4, donde[0]), (P.MALAQUIAS, 0x337B, donde[1]), (P.ABAD, 0x3399, donde[2]), (P.BERENGARIO, 0x33BA, donde[3]), (P.SEVERINO, 0x33D2, donde[4])):
        if n is not None:
            a = tabla + 3 * n
            P.pon(g, ficha, g.mem[a], g.mem[a + 1], g.mem[a + 2] & 0x3F, g.mem[a + 2] >> 6)


def e_misa():
    g = P.partida()
    P.vueltas(g, 3)
    al_dia(g, 2, 1)
    reune(g, None, (0, 0, 0, 0, 0))
    P.pon(g, P.GUILLERMO, 0x84, 0x4B, 2, 1)
    c = Camara(g, 2).vueltas(4).corta()
    c.vueltas(400, hasta=lambda g: g.mem[0x336A])
    c.vueltas(300, hasta=callado)
    return c


def e_comida():
    g = P.partida()
    P.vueltas(g, 3)
    al_dia(g, 2, 3)
    reune(g, None, (1, None, 1, 1, 1))
    P.pon(g, P.GUILLERMO, 0x38, 0x39, 2, 1)
    c = Camara(g, 2).vueltas(4).corta()
    c.vueltas(300, hasta=lambda g: g.mem[0x336A])
    c.vueltas(300, hasta=callado)
    return c


def en_el_espejo(clave):
    g = P.partida()
    P.vueltas(g, 3)
    lampara(g)
    P.pon(g, P.GUILLERMO, 0x26, 0x6D, 0x18, 2)
    P.pon(g, P.ADSO, 0x29, 0x6B, 0x18, 2)
    P.vueltas(g, 4)
    g.mem[0x22FD] = clave
    c = Camara(g, 2)
    c.vueltas(15)
    c.anda(2, lambda g: x(g) <= 0x22)
    c.vueltas(20)
    c.vueltas(2, "Q", "R")
    return c


def e_espejo():
    c = en_el_espejo(1)
    c.vueltas(30)
    c.anda(2, lambda g: x(g) <= 0x1B, 40)
    c.vueltas(10)
    return c


def e_espejo_mal():
    c = en_el_espejo(2)
    c.vueltas(110)
    return c


def con_jorge(guantes):
    g = P.partida()
    P.vueltas(g, 3)
    g.mem[0x3373] = 1                                         # Severino murio el quinto dia
    P.pon(g, P.SEVERINO, 0, 0, 0)
    al_dia(g, 6, 0)
    lampara(g)
    g.mem[0x2330] = 0x30 | (0x40 if guantes else 0)
    g.mem[0x2553] = g.mem[0x2558] = 0x80
    if guantes:
        g.mem[0x254E] = 0x80
    g.llama(0x3804)                                          # el libro lo tiene Jorge desde el tercer dia
    g.llama(0x2868)                                          # el espejo, abierto
    P.pon(g, P.GUILLERMO, 0x1B, 0x65, 0x1A, 2)
    P.pon(g, P.ADSO, 0x1E, 0x65, 0x1A, 2)
    P.vueltas(g, 2)
    return Camara(g, 2)


def a_por_el_libro(c):
    """Jorge lo deja en la mesa, en 0x12, 0x67. Se coge desde el otro lado."""
    c.vueltas(300, hasta=lambda g: g.mem[0x33D0] == 12)
    c.anda(2, lambda g: x(g) <= 0x19, 20)
    c.anda(3, lambda g: y(g) >= 0x69, 20)
    c.anda(2, lambda g: x(g) <= 0x12, 30)
    c.mira(1)


def e_jorge():
    c = con_jorge(True)
    a_por_el_libro(c)
    c.vueltas(900, hasta=lambda g: g.mem[0x33D0] == 16)
    c.vueltas(20)
    return c


def e_veneno():
    c = con_jorge(False)
    a_por_el_libro(c)
    c.vueltas(900, hasta=lambda g: g.mem[0x3367])
    c.vueltas(60)
    return c


def e_final():
    """Jorge se ha ido con el libro a oscuras; Guillermo lo alcanza en el laberinto."""
    c = con_jorge(True)
    a_por_el_libro(c)
    c.vueltas(1200, hasta=lambda g: g.mem[0x33D0] == 16)
    g = c.g
    P.pon(g, P.SEVERINO, 0x19, 0x2B, 0x1A, 0)
    P.pon(g, P.GUILLERMO, 0x15, 0x2B, 0x1A, 0)
    P.pon(g, P.ADSO, 0x12, 0x2B, 0x1A, 0)
    g.mem[0x3355] = 0
    c.vueltas(3)
    c.corta()
    c.vueltas(400, hasta=lambda g: g.mem[0x3367])
    for _ in range(3000):                                     # hasta que va a leer la cinta
        if g.un_cuadro(0x484A) == 0x484A:
            break
        c.foto()
    return c


def camino_de_la_huida(g):
    """De donde se coge el libro hasta Jorge: en la pantalla 0x67 y por debajo de la altura 30, que es lo que mira 0x5DBC."""
    from planos import Z, camino, pantalla as cual
    return camino(2, (x(g), y(g)), lambda a, b: cual(2, a, b) == 0x67 and 0x16 + Z[2][b, a] < 30)


def persigue(c, ruta):
    """Sigue el camino solo con las teclas; si no avanza, aparta a Adso con la flecha abajo. Devuelve [(giro, pasos)]."""
    g, r = c.g, []
    for a, b in tramos(ruta):
        d = PASO.index((np.sign(b[0] - a[0]), np.sign(b[1] - a[1])))
        r.append(((d - g.mem[0x2578]) & 3, abs(b[0] - a[0]) + abs(b[1] - a[1])))
        parado = 0
        while not g.mem[0x3367]:
            p = x(g), y(g)
            if (p[0] - b[0]) * PASO[d][0] >= 0 and (p[1] - b[1]) * PASO[d][1] >= 0 and not g.mem[0x2577] & 1:
                break
            if (g.mem[0x2578] - d) & 3:
                c.mira(d)
                continue
            c.vueltas(1, "arriba")
            parado = parado + 1 if (x(g), y(g)) == p and not g.mem[0x2577] & 1 else 0
            if parado == 3:
                c.vueltas(1, "abajo")
                c.vueltas(2)
                parado = 0
    return r


def e_huida():
    """La persecucion entera, del Finis Africae a donde se esconde Jorge, solo con las teclas."""
    c = con_jorge(True)
    a_por_el_libro(c)
    c.vueltas(1200, hasta=lambda g: g.mem[0x33D0] == 16)
    c.corta()
    c.giros = persigue(c, camino_de_la_huida(c.g))
    c.vueltas(400, hasta=lambda g: g.mem[0x3367])
    c.vueltas(25)
    return c


def e_pergamino_final():
    """El juego lee de la cinta el pergamino del final."""
    c = e_final()
    g = c.g
    g.lee_cinta(0xA203)
    c = Camara(g, 5)
    c.cuadros(50 * 45)
    return c


def e_malaquias():
    g = P.partida()
    P.vueltas(g, 3)
    al_dia(g, 5, 5)
    reune(g, None, (0, 0, 0, None, None))
    g.mem[0x3379] = 7
    P.pon(g, P.GUILLERMO, 0x84, 0x4B, 2, 1)
    c = Camara(g, 2).vueltas(4).corta()
    c.vueltas(500, hasta=lambda g: g.mem[0x3372] == 2)
    c.vueltas(10)
    return c


def e_dormir():
    g = P.partida()
    P.vueltas(g, 3)
    al_dia(g, 2, 0)
    P.pon(g, P.GUILLERMO, 0xA5, 0x18, 2, 1)
    P.pon(g, P.ADSO, 0xA5, 0x1C, 2, 1)
    P.vueltas(g, 3)
    g.mem[0x33E2] = 6
    c = Camara(g, 2)
    c.vueltas(120)
    c.vueltas(4, "S")
    c.vueltas(60)
    return c


def e_celda_del_abad():
    g = P.partida()
    P.vueltas(g, 3)
    al_dia(g, 2, 2)
    P.pon(g, P.GUILLERMO, 0x58, 0x38, 2, 2)
    P.pon(g, P.ABAD, 0x54, 0x37, 2, 0)
    P.pon(g, P.ADSO, 0x5A, 0x38, 2, 2)
    c = Camara(g, 2).vueltas(4).corta()
    c.vueltas(140)
    return c


def e_biblioteca():
    """Desde la escalera, el camino mas corto hacia el espejo, con la lampara."""
    from planos import Z, camino
    g = P.partida()
    P.vueltas(g, 3)
    lampara(g)
    ini = (0x5D, 0x21)
    P.pon(g, P.GUILLERMO, *ini, 0x16 + int(Z[2][ini[1], ini[0]]), 2)
    P.pon(g, P.ADSO, 0x5F, 0x21, 0x16 + int(Z[2][0x21, 0x5F]), 2)
    P.vueltas(g, 6)
    c = Camara(g, 2)
    c.recorre(camino(2, ini, lambda x, y: (x, y) == (0x44, 0x3C) or x < 0x40))
    return c


def e_a_oscuras():
    g = P.partida()
    P.vueltas(g, 3)
    P.pon(g, P.GUILLERMO, 0x4B, 0x28, 0x1A, 2)
    P.pon(g, P.ADSO, 0x4D, 0x28, 0x1A, 2)
    c = Camara(g, 2).vueltas(4).corta()
    c.vueltas(150)
    return c


def e_hora():
    g = P.partida()
    P.vueltas(g, 10)
    c = Camara(g)
    c.vueltas(6)
    g.mem[0x336A] = 1
    g.mem[P.HORA] = 1
    c.vueltas(20)
    return c


def e_pantalla():
    """Una pantalla nueva: el decorado se ensenia en espiral."""
    g = P.partida()
    P.vueltas(g, 10)
    c = Camara(g)
    P.pon(g, P.GUILLERMO, 0xA8, 0x58, 2, 0)
    P.pon(g, P.ADSO, 0xA6, 0x56, 2, 0)
    c.vueltas(12)
    return c


TOCADO = {"pergamino": "nada", "llegada": "nada", "visita": "nada", "misa": "dia, hora y sitio de todos", "comida": "dia, hora y sitio de todos",
          "espejo": "sitio, lampara y clave", "espejo_mal": "sitio, lampara y clave", "jorge": "dia, hora, sitio, objetos y espejo abierto",
          "veneno": "dia, hora, sitio, objetos y espejo abierto", "final": "dia, hora, sitio, objetos y espejo abierto", "huida": "lo mismo, menos el camino, que va con las teclas", "pergamino_final": "lo mismo", "malaquias": "dia, hora y sitio de todos", "dormir": "dia, hora y sitio",
          "celda_del_abad": "dia, hora y sitio", "biblioteca": "sitio y lampara", "a_oscuras": "sitio", "hora": "la hora", "pantalla": "sitio"}
ESCENAS = {k: globals()["e_" + k] for k in TOCADO}


def main(d, *cuales):
    os.makedirs(d, exist_ok=True)
    for n in cuales or ESCENAS:
        try:
            c = ESCENAS[n]()
        except RuntimeError as e:
            print("%-16s FALLA %s" % (n, e))
            continue
        r = os.path.join(d, n + ".gif")
        k, s = c.guarda(r)
        print("%-16s %4d imagenes %6.1f s %8d bytes" % (n, k, s, os.path.getsize(r)), flush=True)


if __name__ == "__main__":
    main(*sys.argv[1:])
