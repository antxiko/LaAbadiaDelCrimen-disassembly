#!/usr/bin/env python3
"""El lenguaje de los decorados, y los demas formatos del juego, leidos de work/juego.raw.

Una pantalla es una lista de piezas. Cada pieza dice un material, un sitio y dos tamanios; el material es un programa que pone losetas de
16 x 8 puntos en un fondo de 16 x 20, con dos capas por casilla y la profundidad de cada una.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
with open(os.path.join(RAIZ, "work", "juego.raw"), "rb") as _f:
    M = bytes(0x100) + _f.read()
PANTALLAS, MATERIALES, LOSETAS = 0xCF00, 0x0B09, 0x9100
VACIAS = {0, 0x3A, 0x3B} | set(range(0x4F, 0x64))


def w(a):
    return M[a] | M[a + 1] << 8


def programa(n):
    """(direccion, largo) del programa de la pantalla n; el primer byte es el largo."""
    a = PANTALLAS
    for _ in range(n):
        a += M[a]
    return a, M[a]


def piezas(n):
    """[(material, x, y, ancho, largo, altura o None)]"""
    a, r = programa(n)[0] + 1, []
    while M[a] != 0xFF:
        b, c, d = M[a:a + 3]
        a += 3
        z = None
        if b & 1:
            z = M[a]
            a += 1
        r.append((b >> 1, c & 31, d & 31, c >> 5, d >> 5, z))
    return r


class Fondo:
    """Las 20 x 16 casillas: por cada una, la loseta de atras y la de delante, con su profundidad."""

    def __init__(self, aviso=None):
        self.b, self.aviso, self.puestas = bytearray(1920), aviso, 0
        self.v = [0] * 17                                     # las variables 0x61 a 0x71
        self.espejo, self.nivel, self.ordenes = False, 0, 0

    # -- losetas
    def pon(self, t, x, y):
        self.puestas += 1
        if not (8 <= y < 28 and 8 <= x < 24):
            return
        a, b = ((y - 8) * 16 + x - 8) * 6, self.b
        dx, dy = b[a + 3], b[a + 4]
        nx, ny = self.v[15], self.v[16]
        b[a + 2] = b[a + 5]
        b[a + 3], b[a + 4], b[a + 5] = nx, ny, t
        if nx < dx and ny < dy:
            dx, dy = nx, ny
        b[a], b[a + 1] = dx, dy
        if self.aviso:
            self.aviso(self)

    # -- datos
    def _dato(self, p):
        """(valor, indice de la variable o None, p)"""
        c = M[p]
        p += 1
        if c == 0x82:
            return M[p], None, p + 1
        if c < 0x60:
            return c, None, p
        if c >= 0x70 and self.espejo:
            c ^= 1
        i = c - 0x61
        return (self.v[i] if 0 <= i < 17 else 0), i, p

    def _suma(self, c, p):
        while M[p] < 0xC8:
            if M[p] == 0x84:
                c, p = -c & 255, p + 1
            else:
                n, _i, p = self._dato(p)
                c = c + n & 255
        return c, p

    def _pinta(self, p, x, y, dx, dy):
        while True:
            t, _i, p = self._dato(p)
            m = M[p]
            if m >= 0xC8:
                self.pon(t, x, y)
                return p, x + dx, y + dy
            p += 1
            if m == 0x80:
                self.pon(t, x, y)
                x, y = x + dx, y + dy
            elif m == 0x81:
                self.pon(t, x, y)
            else:
                n, _i, p = self._dato(p)
                for _ in range(n):
                    self.pon(t, x, y)
                    x, y = x + dx, y + dy
                if M[p] >= 0xC8:
                    return p, x, y
                p += 1

    def material(self, n, x, y, ancho, largo, z):
        a = w(MATERIALES + 2 * n)
        self.v[12], self.v[13], self.v[14], self.v[15], self.v[16] = ancho, largo, 0xFF if z is None else z, 0, 0
        self.espejo = False
        self._entra(a, x, y)

    def _entra(self, a, x, y, losetas=True):
        if losetas:
            self.v[:12] = M[w(a):w(a) + 12]
        z = self.v[14]
        if z != 0xFF:
            d = (z >> 1) + y & 255
            self.v[15], self.v[16] = d + x - 15 & 255, 16 + d - x & 255
        self._corre(a + 2, x, y)

    def _corre(self, p, x, y):
        pila = []
        while True:
            c = M[p]
            p += 1
            self.ordenes += 1
            d = -1 if self.espejo else 1
            if c == 0xFF:
                return
            if c == 0xF6:
                y += 1
            elif c == 0xF5:
                x += d
            elif c == 0xF4:
                y -= 1
            elif c == 0xF3:
                x -= d
            elif c in (0xF2, 0xF1):
                n, _i, p = self._dato(p)
                n, p = self._suma(n, p)
                n = n - 256 if n > 127 else n
                x, y = (x, y + n) if c == 0xF2 else (x + n, y)
            elif c in (0xF0, 0xEE):
                self.v[12] = self.v[12] + (1 if c == 0xF0 else -1) & 255
            elif c in (0xEF, 0xED):
                self.v[13] = self.v[13] + (1 if c == 0xEF else -1) & 255
            elif c in (0xFE, 0xFD):
                n = self.v[12 if c == 0xFE else 13]
                if n:
                    pila.append([p, n])
                else:
                    k = 1
                    while k:
                        q = M[p]
                        p += 1
                        if q == 0x82:
                            p += 1
                        elif q in (0xFE, 0xFD, 0xE8, 0xE7):
                            k += 1
                        elif q == 0xFA:
                            k -= 1
            elif c == 0xFA:
                pila[-1][1] -= 1
                if pila[-1][1]:
                    p = pila[-1][0]
                else:
                    pila.pop()
            elif c == 0xFC:
                pila.append((x, y))
            elif c == 0xFB:
                x, y = pila.pop()
            elif c == 0xF9:
                p, x, y = self._pinta(p, x, y, 0, -1)
            elif c == 0xEB:
                p, x, y = self._pinta(p, x, y, -1, 0)
            elif c == 0xF8:
                p, x, y = self._pinta(p, x, y, d, 0)
            elif c == 0xF7:
                con = M[p] >= 0x70
                viejo, i, p = self._dato(p)
                n, _i, p = self._dato(p)
                n, p = self._suma(n, p)
                if not con or viejo:
                    self.v[i] = 0 if con and n >= 0x64 else n
            elif c == 0xEA:
                p = w(p)
            elif 0xE5 <= c <= 0xE9:
                self.espejo = True
            elif c in (0xEC, 0xE4):
                a, g, e = w(p), self.v[12:], self.espejo
                p += 2
                self._entra(a, x, y, c == 0xEC)
                self.v[12:], self.espejo = g, e
            else:
                raise ValueError("orden %02X en %04X" % (c, p - 1))


def pantalla(n, aviso=None):
    f = Fondo(aviso)
    for m, x, y, a, l, z in piezas(n):
        f.material(m, x, y, a, l, z)
    return f


def par(a, b, alta):
    """Dos bytes con dos bits por punto, como la pantalla del Amstrad CPC en modo 1: (mascara, dibujo) de ocho puntos, como lo calcula 0x3034.

    De los cuatro colores se usan tres: negro, claro y transparente. En la segunda mitad de las losetas el claro y el transparente van cambiados."""
    d, e = a & 0xF0 | b >> 4, (a & 15) << 4 | b & 15
    m, c = (e ^ d) & e, (e ^ d) & d
    return (c, m) if alta else (m, c)


def loseta(t):
    """Las ocho lineas de la loseta: (mascara, dibujo) de 16 puntos."""
    a, r = LOSETAS + 32 * t, []
    for i in range(8):
        p, q = par(M[a + 4 * i], M[a + 4 * i + 1], t > 127), par(M[a + 4 * i + 2], M[a + 4 * i + 3], t > 127)
        r.append((p[0] << 8 | q[0], p[1] << 8 | q[1]))
    return r


def puntos(b):
    """Las 160 lineas de 256 puntos (enteros de 256 bits a listas de 0 y 1) del fondo b."""
    out = []
    for f in range(20):
        lin = [[0] * 16 for _ in range(8)]
        for c in range(16):
            a = (f * 16 + c) * 6
            for t in (b[a + 2], b[a + 5]):
                if t:
                    for i, (m, d) in enumerate(loseta(t)):
                        lin[i][c] = lin[i][c] & m | d
        for li in lin:
            out.append([v >> 15 - k & 1 for v in li for k in range(16)])
    return out


if __name__ == "__main__":
    tot = [programa(n)[1] for n in range(0x74) if n not in VACIAS]
    print(len(tot), "pantallas,", sum(tot), "bytes, de", min(tot), "a", max(tot), "; piezas:", sum(len(piezas(n)) for n in range(0x74) if n not in VACIAS))
