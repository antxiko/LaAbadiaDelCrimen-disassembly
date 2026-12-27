#!/usr/bin/env python3
"""Los planos de la abadia, desde las tablas de alturas del juego (0x7900, 0x7E00 y 0x8000).

Cada bloque lleva altura, forma (plano o rampa), sitio y tamanio. Se despliegan en una rejilla de 256 x 256 por planta y desde la entrada se
marca por donde se puede andar: entre dos casillas vecinas no puede haber mas de un escalon. Al llegar a la altura de otra planta se pasa a ella.
Uso: planos.py carpeta
"""
import os
import sys
from collections import deque

import numpy as np
from PIL import Image, ImageDraw, ImageFont

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
TABLAS, BASE, PLANO = (0x7900, 0x7E00, 0x8000), (0, 0x0B, 0x16), (0x17DA, 0x186A, 0x1872)
PASO = {0x3C: 1, 0x3D: -1, 0: 0}                                     # inc a, dec a, nop: lo que el juego escribe en 0x2E4D y 0x2E52
ENTRADA = (0, 0x88, 0xA8)


def bloques(f):
    a = TABLAS[f]
    while M[a] != 0xFF:
        d = M[a]
        w, h = (M[a + 3] + 1, M[a + 4] + 1) if d & 8 else ((M[a + 3] >> 4) + 1, (M[a + 3] & 15) + 1)
        yield d >> 4, d & 7, M[a + 1], M[a + 2], w, h
        a += 5 if d & 8 else 4


def alturas(f):
    z = np.zeros((256, 256), int)
    for alt, forma, x, y, w, h in bloques(f):
        dx, dy = (0, 0) if forma == 5 else [PASO[M[0x2E2B + 2 * forma + q]] for q in (0, 1)]
        for j in range(min(h, 256 - y)):
            for i in range(min(w, 256 - x)):
                z[y + j, x + i] = alt + dx * i + dy * j
    return z


Z = [alturas(f) for f in range(3)]


def pantalla(f, x, y):
    c, r = x >> 4, y >> 4
    if (f and not (c < 8 and r < 7)) or r > 10 or r < 1:
        return 0
    n = M[PLANO[f] + r * 16 + c]
    return 0 if n in (0x3A, 0x3B) else n


def nivel(h):
    return 0 if h < 0x0D else 1 if h < 0x18 else 2


def recorre(ini=ENTRADA):
    """(por donde se puede andar en cada planta, cambios de planta, de donde se llega a cada casilla)"""
    v, pasos, padre, q = [np.zeros((256, 256), bool) for _ in range(3)], [], {ini: None}, deque([ini])
    v[ini[0]][ini[2], ini[1]] = 1

    def mete(n, p):
        if not v[n[0]][n[2], n[1]]:
            v[n[0]][n[2], n[1]] = 1
            padre[n] = p
            q.append(n)
    while q:
        p = q.popleft()
        f, x, y = p
        h = BASE[f] + Z[f][y, x]
        g = nivel(h)
        if g != f and abs(BASE[g] + Z[g][y, x] - h) <= 1:
            pasos.append((f, g, x, y))
            mete((g, x, y), p)
            continue
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            i, j = x + a, y + b
            if 0 <= i < 256 and 0 <= j < 256 and pantalla(f, i, j) and abs(Z[f][j, i] - Z[f][y, x]) <= 1:
                mete((f, i, j), p)
    return v, pasos, padre


def ruta(padre, fin):
    r = []
    while fin is not None:
        r.append(fin)
        fin = padre[fin]
    return r[::-1]


def camino(f, ini, fin):
    """Por casillas, para un cuerpo de 2 x 2, dentro de una planta. fin: una funcion que dice si ya vale.

    Como en el juego (0x1F14): las dos casillas de delante tienen que estar a la misma altura, asi que los escalones solo se toman de frente."""
    z = Z[f]

    def cabe(x, y, eje):
        """eje 0: se mueve en X; eje 1: en Y."""
        if not (pantalla(f, x, y) and pantalla(f, x - 1, y - 1)):
            return False
        a, b, c, d = (int(z[y - j, x - i]) for j, i in ((0, 0), (1, 0), (0, 1), (1, 1)))
        return (a == b and c == d and abs(a - c) <= 1) if eje == 0 else (a == c and b == d and abs(a - b) <= 1)
    padre, q = {ini: None}, deque([ini])
    while q:
        p = q.popleft()
        if fin(*p):
            r = []
            while p is not None:
                r.append(p)
                p = padre[p]
            return r[::-1]
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            n, eje = (p[0] + a, p[1] + b), 0 if a else 1
            if n not in padre and cabe(*n, eje) and cabe(*p, eje) and abs(z[n[1], n[0]] - z[p[1], p[0]]) <= 1:
                padre[n] = p
                q.append(n)
    return None


def cabe(f, x, y, eje):
    """Si el cuerpo de 2 x 2 puede estar ahi moviendose en X (eje 0) o en Y (eje 1)."""
    if not (pantalla(f, x, y) and pantalla(f, x - 1, y - 1)):
        return False
    z = Z[f]
    a, b, c, d = (int(z[y - j, x - i]) for j, i in ((0, 0), (1, 0), (0, 1), (1, 1)))
    return (a == b and c == d and abs(a - c) <= 1) if eje == 0 else (a == c and b == d and abs(a - b) <= 1)


def anda_todo(ini=ENTRADA):
    """Desde la entrada, con el cuerpo entero y por las tres plantas: de donde se llega a cada sitio."""
    padre, q = {ini: None}, deque([ini])
    while q:
        p = q.popleft()
        f, x, y = p
        h = BASE[f] + int(Z[f][y, x])
        g = nivel(h)
        if g != f and abs(BASE[g] + int(Z[g][y, x]) - h) <= 1:
            n = (g, x, y)
            if n not in padre:
                padre[n] = p
                q.append(n)
            continue
        for a, b in ((1, 0), (-1, 0), (0, 1), (0, -1)):
            n, eje = (f, x + a, y + b), 0 if a else 1
            if n not in padre and cabe(*n, eje) and cabe(*p, eje) and abs(int(Z[f][y + b, x + a]) - int(Z[f][y, x])) <= 1:
                padre[n] = p
                q.append(n)
    return padre


PAL = [(58, 76, 112), (60, 104, 150), (62, 138, 170), (72, 166, 160), (98, 184, 132), (146, 196, 104), (194, 204, 92), (232, 200, 84), (240, 174, 80),
       (236, 142, 84), (226, 110, 96), (204, 86, 116), (168, 76, 136), (132, 72, 148), (104, 70, 150), (84, 66, 140)]
FONDO, MURO, MURO2, TINTA = (24, 22, 28), (70, 62, 58), (92, 82, 74), (12, 10, 14)
SITIOS = [[(0x88, 0xA1, "Entrada", "Entrance"), (0x89, 0x46, "Iglesia", "Church"), (0x89, 0x38, "Altar", "Altar"), (0x3A, 0x34, "Refectorio", "Refectory"),
           (0x58, 0x2C, "Cocina", "Kitchen"), (0x54, 0x39, "Celda del\nabad", "Abbot's\ncell"), (0xC0, 0x24, "Celdas de los\nmonjes", "Monks'\ncells"),
           (0xA6, 0x15, "Celda de\nGuillermo", "William's\ncell"), (0x69, 0x54, "Celda de\nSeverino", "Severinus's\ncell"), (0xAE, 0x5E, "Claustro", "Cloister")],
          [(0x35, 0x34, "Mesa de\nMalaquías", "Malachi's\ndesk"), (0x38, 0x48, "Scriptorium", "Scriptorium"), (0x36, 0x5E, "Mesa de Venancio", "Venantius's desk")],
          [(0x19, 0x67, "Finis Africae", "Finis Africae"), (0x25, 0x69, "Espejo", "Mirror"), (0x1B, 0x25, "Gafas\n(quinto día)", "Spectacles\n(day 5)")]]
ESCALERA = "ABCDEFGH"


def fuente(n):
    for r in ("C:/Windows/Fonts/georgiab.ttf", "DejaVuSerif-Bold.ttf"):
        try:
            return ImageFont.truetype(r, n)
        except OSError:
            pass
    return ImageFont.load_default()


def grupos(pasos):
    """Las escaleras entre plantas: casillas de paso que estan juntas."""
    g = []
    for f, h, x, y in sorted(pasos):
        p = (min(f, h), max(f, h))
        for k in g:
            if k[0] == p and any(abs(x - a) + abs(y - b) <= 5 for a, b in k[1]):
                k[1].append((x, y))
                break
        else:
            g.append((p, [(x, y)]))
    return [(p, sum(a for a, _ in c) / len(c) + .5, sum(b for _, b in c) / len(c) + .5) for p, c in g]


def dibuja(f, v, pasos, camino, idioma, c):
    z, v = Z[f], v[f]
    ys, xs = np.nonzero(v)
    x0, x1, y0, y1 = xs.min() & 0xF0, (xs.max() | 15) + 1, ys.min() & 0xF0, (ys.max() | 15) + 1
    im = Image.new("RGB", ((x1 - x0) * c, (y1 - y0) * c), FONDO)
    d = ImageDraw.Draw(im)

    def p(x, y):
        return (x - x0) * c, (y - y0) * c
    for y in range(y0, y1):
        for x in range(x0, x1):
            a, b = p(x, y)
            if v[y, x]:
                d.rectangle((a, b, a + c - 1, b + c - 1), fill=PAL[z[y, x] & 15])
            elif pantalla(f, x, y):
                d.rectangle((a, b, a + c - 1, b + c - 1), fill=MURO)
                d.line((a, b + c - 1, a + c - 1, b), fill=MURO2)
    g = max(2, c // 5)
    for y in range(y0, y1):
        for x in range(x0, x1):
            if not pantalla(f, x, y):
                continue
            a, b = p(x, y)
            for i, j, li in ((x + 1, y, (a + c - 1, b, a + c - 1, b + c)), (x, y + 1, (a, b + c - 1, a + c, b + c - 1))):
                if i >= x1 or j >= y1 or not (v[y, x] or v[j, i]):
                    continue
                e = abs(z[y, x] - z[j, i])
                if v[y, x] != v[j, i] or e > 1:
                    d.line(li, fill=TINTA, width=g + 1)
                elif e == 1:
                    d.line(li, fill=(20, 18, 24), width=1)
    # el numero de cada pantalla
    fn = fuente(24 if f == 0 else c + 2)
    for y in range(y0, y1, 16):
        for x in range(x0, x1, 16):
            n = pantalla(f, x, y)
            if n and v[y:y + 16, x:x + 16].any():
                a, b = p(x, y)
                d.rectangle((a, b, a + 16 * c, b + 16 * c), outline=(150, 142, 130), width=1)
                d.text((a + 3, b + 1), "%02X" % n, (215, 205, 180), font=fn, stroke_width=2, stroke_fill=TINTA)
    # la ruta
    tramo = []
    for q in list(camino) + [None]:
        if q and q[0] == f:
            a, b = p(q[1], q[2])
            tramo.append((a, b))                              # el centro del cuerpo: ocupa tambien la casilla de antes, en X y en Y
        elif len(tramo) > 1:
            d.line(tramo, fill=TINTA, width=c // 2 + 2, joint="curve")
            d.line(tramo, fill=(255, 255, 255), width=max(2, c // 4), joint="curve")
            tramo = []
        else:
            tramo = []
    # puertas
    if f == 0:
        for i in range(7):
            r = M[0x2525 + 5 * i:0x252A + 5 * i]
            a, b = p(r[2], r[3])
            d.rectangle((a - 9, b - 9, a + c + 8, b + c + 8), fill=(150, 30, 30), outline=(255, 230, 160), width=2)
            d.text((a + c // 2, b + c // 2), str(i + 1), (255, 255, 255), font=fuente(25), anchor="mm")
    # escaleras a otra planta
    for i, (pl, x, y) in enumerate(grupos(pasos)):
        if f in pl:
            a, b = p(x, y)
            r = int(c * (1.9 if f == 0 else 1.3))
            d.ellipse((a - r, b - r, a + r, b + r), fill=(250, 240, 205), outline=TINTA, width=3)
            d.text((a, b), ESCALERA[i], TINTA, font=fuente(int(c * (2.8 if f == 0 else 1.8))), anchor="mm")
    fs = fuente(34 if f == 0 else int(c * 1.7))
    for x, y, es, en in SITIOS[f]:
        a, b = p(x, y)
        d.multiline_text((a, b), es if idioma == "es" else en, (255, 250, 230), font=fs, anchor="mm", align="center", stroke_width=max(2, c // 5), stroke_fill=TINTA)
    return im


def main():
    s = sys.argv[1]
    os.makedirs(s, exist_ok=True)
    v, pasos, _p = recorre()
    camino = ruta(anda_todo(), (2, 0x18, 0x65))
    for idioma in ("es", "en"):
        for f, n in enumerate(("baja", "media", "alta")):
            dibuja(f, v, pasos, camino, idioma, (12, 20, 20)[f]).save(os.path.join(s, "plano_%s_%s.png" % (n, idioma)), optimize=True)
    print("casillas que se pisan:", [int(x.sum()) for x in v], "escaleras:", [(p, round(x), round(y)) for p, x, y in grupos(pasos)], "ruta:", len(camino))


if __name__ == "__main__":
    main()
