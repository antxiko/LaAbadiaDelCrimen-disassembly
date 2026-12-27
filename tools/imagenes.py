#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py y tools/planos.py): las 92 pantallas, el mapa de cada planta,
los personajes, los objetos, los materiales de los decorados y la pantalla de carga.

Uso: imagenes.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import planos  # noqa: E402
from vdp import PALETA  # noqa: E402
from PIL import Image, ImageDraw  # noqa: E402

P = [tuple(c) for c in PALETA]
DIA = [F.M[0x35F8 + i] >> 4 for i in range(3)]               # el color de cada planta, de dia
NOCHE = [F.M[0x35FB + i] >> 4 for i in range(3)]
NEGRO = P[1]
M = F.M


def planta(n):
    return 2 if n >= 0x64 else 1 if 0x3F <= n <= 0x4E else 0


def de_puntos(v, color):
    im = Image.new("RGB", (256, len(v)), NEGRO)
    im.putdata([P[color] if x else NEGRO for li in v for x in li])
    return im


def pantalla(n, color=None):
    return de_puntos(F.puntos(F.pantalla(n).b), DIA[planta(n)] if color is None else color)


def figura(a, an, al):
    """Filas de puntos: 0 transparente, 1 claro, 2 negro. Cada byte, cuatro puntos: los cuatro bits altos y los cuatro bajos."""
    r = []
    for y in range(al):
        li = []
        for b in M[a + an * y:a + an * y + an]:
            for k in range(3, -1, -1):
                h, l = b >> 4 + k & 1, b >> k & 1
                li.append(0 if not h | l else 2 if h & l else 1)
        r.append(li)
    return r


def pinta(im, g, x, y, color=11):
    px = im.load()
    for j, li in enumerate(g):
        for i, c in enumerate(li):
            if c and 0 <= x + i < im.width and 0 <= y + j < im.height:
                px[x + i, y + j] = P[color] if c == 1 else NEGRO


def tira(figs, s=3):
    an, al = max(len(g[0]) for g in figs), max(len(g) for g in figs)
    im = Image.new("RGB", ((an + 6) * len(figs), al + 6), (70, 70, 110))
    for i, g in enumerate(figs):
        pinta(im, g, (an + 6) * i + 3, 3 + al - len(g))
    return im.resize((im.width * s, im.height * s), Image.NEAREST)


CARAS = {"malaquias": 0, "abad": 1, "berengario": 2, "severino": 3}
OTRAS = {"bernardo": 0xC093, "jorge": 0xC0F7, "encapuchado": 0xC15B}


def monje(cara):
    """De frente y de perfil: diez lineas de cara y el habito que toca."""
    r = []
    for i in (1, 0, 3, 5, 4, 7):                              # la altura, de 0x2720; el habito, de 0x4012
        r.append(figura(cara + 50 * (i > 3), 5, 10) + figura(F.w(0x4012 + 2 * i), 5, M[0x2723 + 4 * i] - 10))
    return r


def objetos():
    """Los dibujos de los objetos, en el orden de sus fichas."""
    r = []
    for i in range(9):
        a = 0x2358 + 20 * (13 + i)
        r.append(figura(F.w(a + 7), M[a + 5], M[a + 6]))
    return r


def carga():
    """La pantalla de carga: el dibujo y los colores van como en el Spectrum."""
    with open(os.path.join(F.RAIZ, "work", "pantalla.raw"), "rb") as f:
        d = f.read()
    with open(os.path.join(F.RAIZ, "work", "interprete.raw"), "rb") as f:
        col = f.read()[0xF20A - 0xF180:][:16]
    im = Image.new("RGB", (256, 192))
    px = im.load()
    for f in range(24):
        for c in range(32):
            at = d[0x1800 + 32 * f + c]
            t = col[8:] if at & 0x80 else col[:8]            # el bit que mira es el 7, no el del brillo
            for y in range(8):
                b = d[(f >> 3) * 0x800 + y * 256 + (f & 7) * 32 + c]
                for x in range(8):
                    px[c * 8 + x, f * 8 + y] = P[(t[at & 7] if b << x & 0x80 else t[at >> 3 & 7]) or 1]
    return im


def mapa(f):
    """Todas las pantallas de una planta, a su tamanio y en su sitio."""
    celdas = {(x, y): planos.pantalla(f, x * 16, y * 16) for x in range(16) for y in range(16)}
    v = planos.recorre()[0][f]
    celdas = {k: n for k, n in celdas.items() if n and v[k[1] * 16:k[1] * 16 + 16, k[0] * 16:k[0] * 16 + 16].any()}
    x0, y0 = min(x for x, _ in celdas), min(y for _, y in celdas)
    W, H = 260, 178
    im = Image.new("RGB", ((max(x for x, _ in celdas) - x0 + 1) * W, (max(y for _, y in celdas) - y0 + 1) * H), (24, 22, 28))
    d, fn = ImageDraw.Draw(im), planos.fuente(13)
    for (x, y), n in celdas.items():
        p, q = (x - x0) * W + 2, (y - y0) * H + 16
        im.paste(pantalla(n), (p, q))
        d.text((p, q - 15), "%02X" % n, (235, 225, 200), font=fn)
    return im, sorted(set(celdas.values()))


def materiales():
    """Cada material, solo, como sale la primera vez que se usa."""
    r = {}
    for n in range(0x74):
        if n in F.VACIAS:
            continue
        for m, x, y, a, b, z in F.piezas(n):
            if m in r and r[m][1] >= a * b:
                continue
            f = F.Fondo()
            f.material(m, 16, 18, a, b, z)
            im = de_puntos(F.puntos(f.b), 11)
            c = im.convert("L").point(lambda v: 255 if v else 0).getbbox()
            if c:
                r[m] = (im.crop(c), a * b)
    return {m: v[0] for m, v in sorted(r.items())}


def hoja_materiales():
    v, fn = materiales(), planos.fuente(12)
    W, por = 150, 6
    filas, k = [], list(v)
    alt = [max(min(v[m].height, 150) for m in k[i:i + por]) + 22 for i in range(0, len(k), por)]
    im = Image.new("RGB", (W * por, sum(alt)), (24, 22, 28))
    d, y = ImageDraw.Draw(im), 0
    for i in range(0, len(k), por):
        for j, m in enumerate(k[i:i + por]):
            t = v[m]
            if t.width > W - 8 or t.height > 150:
                t = t.crop((0, 0, min(t.width, W - 8), min(t.height, 150)))
            im.paste(t, (j * W + 4, y + 18))
            d.text((j * W + 4, y + 1), "%02X" % m, (235, 225, 200), font=fn)
        y += alt[i // por]
    return im, len(filas) or len(k)


def construye(n, ruta):
    """El GIF de una pantalla que se monta pieza a pieza."""
    f, ims = F.Fondo(), []
    for m, x, y, a, b, z in F.piezas(n):
        f.material(m, x, y, a, b, z)
        ims.append(de_puntos(F.puntos(f.b), DIA[planta(n)]).resize((512, 320), Image.NEAREST).quantize(4))
    ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[350] * (len(ims) - 1) + [3000], loop=0)
    return len(ims)


def main(c):
    os.makedirs(os.path.join(c, "pantallas"), exist_ok=True)

    def g(n, im, col=64):
        im.quantize(col, dither=Image.Dither.NONE).save(os.path.join(c, n + ".png"), optimize=True)
    for n in range(0x74):
        if n not in F.VACIAS:
            g("pantallas/p_%02x" % n, pantalla(n), 4)
    for f, n in enumerate(("baja", "media", "alta")):
        im, _ = mapa(f)
        g("mapa_" + n, im, 16)
        g("mapa_%s_peq" % n, im.resize((im.width * 1000 // max(im.width, 1000), im.height * 1000 // max(im.width, 1000)), Image.LANCZOS), 32)
    planos_a(c)
    d = [F.M[0x26E0 + 4 * i:0x26E4 + 4 * i] for i in range(16)]
    g("fig_guillermo", tira([figura(x[0] | x[1] << 8, x[2], x[3]) for x in (d[1], d[0], d[3], d[5], d[4], d[7])]))
    g("fig_adso", tira([figura(x[0] | x[1] << 8, x[2], x[3]) for x in (d[8], d[9], d[11], d[12], d[13], d[15])]))
    for n, i in CARAS.items():
        g("fig_" + n, tira(monje(F.w(0x25D8 + 2 * i))))
    for n, a in OTRAS.items():
        g("fig_" + n, tira(monje(a)))
    for i, o in enumerate(objetos()):
        if i == 7:                                            # la cuarta llave no existe: su ficha esta de mas
            continue
        g("obj_%d" % i, tira([o], 4))
    g("carga", carga().resize((512, 384), Image.NEAREST))
    im, n = hoja_materiales()
    g("materiales", im, 16)
    print("materiales:", n, " construye:", construye(0x22, os.path.join(c, "construye.gif")))


def plano_de_la_huida(c):
    """La biblioteca, con el camino de la persecucion final."""
    v, pasos, _p = planos.recorre()
    r = [(2, x, y) for x, y in planos.camino(2, (0x12, 0x69), lambda a, b: planos.pantalla(2, a, b) == 0x67 and 0x16 + planos.Z[2][b, a] < 30)]
    for i in ("es", "en"):
        im = planos.dibuja(2, v, pasos, r, i, 20).resize((1000, 1000), Image.LANCZOS)
        im.quantize(96, dither=Image.Dither.NONE).save(os.path.join(c, "plano_huida%s.png" % ("" if i == "es" else "_en")), optimize=True)


def planos_a(c):
    plano_de_la_huida(c)
    v, pasos, _p = planos.recorre()
    camino = planos.ruta(planos.anda_todo(), (2, 0x18, 0x65))
    for idioma in ("es", "en"):
        for f, n in enumerate(("baja", "media", "alta")):
            im = planos.dibuja(f, v, pasos, camino, idioma, (12, 20, 20)[f])
            im.quantize(64, dither=Image.Dither.NONE).save(os.path.join(c, "plano_%s_%s.png" % (n, idioma)), optimize=True)
            t = im.resize((1000, im.height * 1000 // im.width), Image.LANCZOS)
            t.quantize(96, dither=Image.Dither.NONE).save(os.path.join(c, "plano_%s_%s_peq.png" % (n, idioma)), optimize=True)


if __name__ == "__main__":
    main(sys.argv[1])
