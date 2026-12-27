#!/usr/bin/env python3
"""Hace src/<modulo>.notes con lo escrito a mano (src/<modulo>.mano) y los nombres de las variables (src/variables.txt).

Lo escrito a mano manda. Lo demas se comenta solo: la llamada, con lo que hace la rutina; el acceso a una variable, con su nombre; lo que va
con IX o IY, con el campo de la ficha; las expresiones de rst 8 y rst 0x10, traducidas; las frases; los puertos y la BIOS; y los operandos
que el propio juego cambia sobre la marcha. Lo que en otro modulo es la misma instruccion en el mismo sitio hereda su comentario.
Uso: anota.py              escribe las notas
     anota.py --faltan     ademas cuenta las que quedan sin comentar
     anota.py MOD A-B      ensenia lo que falta en ese tramo
"""
import json
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
from z80trace import Tracer  # noqa: E402
import expresiones as EX  # noqa: E402
from contexto import Contexto, generico  # noqa: E402

S, W = os.path.join(RAIZ, "src"), os.path.join(RAIZ, "work")
ORG = {"cargador": 0xA000, "interprete": 0xF180, "juego": 0x0100, "pergamino": 0x8000, "final": 0x8000}
COPIA = {"pergamino": "juego", "interprete": "juego"}
PERSONA = {0: "paso", 1: "hacia donde mira", 2: "X", 3: "Y", 4: "altura", 5: "si va por una escalera, y como", 6: "si su dibujo esta del reves", 7: "ajuste del dibujo en X",
           8: "ajuste del dibujo en Y", 9: "ordenes ya sacadas del byte", 0xA: "byte de ordenes en curso", 0xB: "por que byte de ordenes va", 0xC: "sus ordenes",
           0xD: "sus ordenes, byte alto", 0xE: "la marca que deja en el suelo"}
SPRITE = {0: "estado del dibujo", 1: "columna", 2: "linea", 3: "columna de antes", 4: "linea de antes", 5: "ancho", 6: "alto", 7: "su dibujo", 8: "su dibujo, byte alto",
          9: "ancho de antes", 0xA: "alto de antes", 0xB: "si es un monje, y su cara", 0xC: "columna del rectangulo", 0xD: "linea del rectangulo", 0xE: "ancho del rectangulo",
          0xF: "alto del rectangulo", 0x10: "su hueco en la zona de montaje", 0x11: "su hueco, byte alto", 0x12: "profundidad en X", 0x13: "profundidad en Y"}
SUELO = {0: "la celda del suelo", -1: "la celda de al lado en X", -0x18: "la celda de al lado en Y", -0x19: "la celda en diagonal", 0x17: "la celda de enfrente en Y"}
LUGAR = {-1: "a donde va", -2: "su estado", -3: "a donde ha llegado", 0: "X del sitio", 1: "Y del sitio", 2: "altura del sitio, y hacia donde mirar"}
CARGA = {-1: "la profundidad", 0: "bits de los objetos, byte bajo", 1: "la ficha del personaje", 2: "la ficha, byte alto", 3: "lo que lleva", 4: "lo que puede coger, byte bajo",
         5: "lo que puede coger", 6: "espera antes de volver a coger o dejar"}
COSA = {0: "estado: bit 7, lo lleva alguien", 1: "giro del dibujo y permisos", 2: "X", 3: "Y", 4: "altura"}
CANAL = {0: "por donde va la partitura", 1: "la partitura, byte alto", 2: "lo que queda de nota", 3: "periodo", 4: "periodo, byte alto", 5: "envolvente de tono",
         6: "envolvente de tono, byte alto", 7: "volumen", 8: "tramo de la de tono", 9: "por donde va la de tono", 0xA: "envolvente de volumen", 0xB: "envolvente de volumen, byte alto",
         0xC: "por donde va la de volumen", 0xD: "tramo de la de volumen", 0xE: "estado del canal", 0xF: "ritmo de la de tono", 0x10: "ritmo de la de volumen",
         0x11: "espera de la de tono", 0x12: "espera de la de volumen", 0x13: "cuanto cambia el periodo", 0x14: "cuanto cambia el volumen", -1: "su mascara en el mezclador",
         -2: "su registro de volumen", -3: "su registro de periodo"}
PIEZA = {0: "la orden", 1: "X y largo", 2: "Y y ancho"}
LOSA = {0: "profundidad en X", 1: "profundidad en Y", 2: "la loseta", 5: "la loseta de delante"}
BLOQUE = {0: "altura y forma del bloque", 1: "X del bloque", 2: "Y del bloque", 3: "tamano del bloque", 4: "alto del bloque"}
CAMPOS = [(0x02AC, 0x04FA, "ix", LUGAR), (0x04FA, 0x05FE, "ix", LUGAR), (0x066D, 0x06DB, "ix", LUGAR), (0x082E, 0x0859, "ix", SUELO), (0x0883, 0x0B09, "ix", SPRITE),
          (0x0883, 0x0B09, "iy", COSA), (0x07B8, 0x07E5, "iy", COSA), (0x0F74, 0x115E, "ix", PIEZA), (0x15BA, 0x17DA, "ix", {}), (0x1DEA, 0x1E4C, "ix", SPRITE),
          (0x1E4C, 0x1E7A, "ix", SUELO), (0x1E7A, 0x2108, "ix", SPRITE), (0x19A9, 0x1A06, "ix", SPRITE), (0x1BB1, 0x1C5F, "ix", SPRITE), (0x28C0, 0x2987, "ix", PERSONA),
          (0x2C54, 0x2CC8, "iy", PERSONA), (0x2BEF, 0x2C54, "ix", PERSONA), (0x2CC8, 0x2D31, "ix", COSA), (0x2CC8, 0x2D31, "iy", CARGA), (0x2DF4, 0x2E19, "ix", PERSONA),
          (0x2EA5, 0x2F7F, "ix", BLOQUE), (0x3568, 0x3574, "ix", LUGAR), (0x3B37, 0x3D89, "ix", SUELO), (0x3F70, 0x400F, "ix", {0: "la pantalla del plano"}),
          (0x40C1, 0x445D, "ix", SPRITE), (0x4172, 0x432D, "iy", SPRITE), (0x453C, 0x45EE, "ix", LOSA), (0x465C, 0x46CF, "ix", LOSA), (0x4B1F, 0x4C5D, "ix", CARGA),
          (0x4B1F, 0x4C5D, "iy", COSA), (0x4BB3, 0x4C3A, "ix", SPRITE), (0x4C5D, 0x4D0A, "ix", SPRITE), (0x4D36, 0x4DEC, "ix", CARGA), (0x4D70, 0x4DAB, "ix", SUELO),
          (0x4DEC, 0x4E18, "iy", COSA), (0x4DEC, 0x4E18, "ix", SPRITE), (0x4E18, 0x4E3D, "ix", CARGA), (0x4E3D, 0x4F62, "ix", SPRITE), (0x51CB, 0x51F7, "ix", CANAL),
          (0x526A, 0x55D8, "ix", CANAL), (0x2787, 0x2823, "iy", {}), (0x3E1D, 0x3E73, "ix", {}), (0x363E, 0x36F4, "ix", {}), (0x2150, 0x216A, "ix", {}), (0x2D67, 0x2DBC, "ix", {}),
          (0x3034, 0x3073, "ix", {}), (0x3574, 0x35BA, "ix", {}), (0x4A76, 0x4A89, "ix", {})]
BIOS = {0x0C: "lee un byte de otra ranura", 0x14: "escribe un byte en otra ranura", 0x5F: "cambia de pantalla", 0x62: "cambia los colores", 0xD5: "la palanca del mando",
        0xD8: "el disparo del mando", 0xE1: "arranca la cinta y busca la cabecera", 0xE4: "lee un byte de la cinta", 0xE7: "para la cinta", 0xEA: "arranca la cinta y graba la cabecera",
        0xED: "graba un byte en la cinta", 0xF0: "acaba de grabar", 0xF3: "enciende o apaga el motor de la cinta", 0x141: "lee una fila del teclado"}
PUERTO = {0x98: "a la VRAM", 0x99: "al VDP", 0xA0: "elige el registro del PSG", 0xA1: "su valor", 0xA8: "las ranuras de las cuatro paginas", 0xFE: "que RAM se ve en 0x8000"}


def corta(t):
    t = re.split(r"[.:;(]", t)[0].strip()
    return t[0].lower() + t[1:] if t[1:2].islower() else t


class Modulo:
    def __init__(self, m):
        self.m, self.org = m, ORG[m]
        with open(os.path.join(W, m + ".raw"), "rb") as f:
            self.raw = f.read()
        with open(os.path.join(W, m + ".trace.json"), encoding="utf-8") as f:
            self.tr = json.load(f)
        self.t, self.ins = Tracer(self.raw, self.org), []
        for k, a, b in self.tr["blocks"]:
            while k == "c" and a < b:
                self.ins.append(a)
                a += self.t.ilen(a)
        self.k = {a: i for i, a in enumerate(self.ins)}
        self.ent = set(self.tr["entries"])

    def b(self, a, i=0):
        a += i - self.org
        return self.raw[a] if 0 <= a < len(self.raw) else 0

    def w(self, a, i=0):
        return self.b(a, i) | self.b(a, i + 1) << 8

    def tramo(self, a):
        """Las instrucciones seguidas desde a hasta la siguiente entrada o doce, como las ensenia work/v.py."""
        i, out = self.k[a], []
        while i < len(self.ins) and (not out or self.ins[i] not in self.ent and self.ins[i] == out[-1] + self.t.ilen(out[-1])):
            out.append(self.ins[i])
            i += 1
        return out


def lee(n):
    with open(os.path.join(S, n), encoding="utf-8") as f:
        return [x.rstrip("\n") for x in f if x.strip() and not x.startswith("#")]


def reparte(lineas, mod, nombre):
    com, resto = {}, []
    for ln in lineas:
        if ln[0] in "C=":
            _c, a, t = ln.split(" ", 2)
            a = int(a, 16)
            if a not in mod.k:
                raise SystemExit("%s: %04X no es el principio de una instruccion: %s" % (nombre, a, t))
            for i, c in enumerate(t.split("|") if ln[0] == "=" else [t]):
                if c.strip():
                    com[mod.ins[mod.k[a] + i]] = c.strip()
        else:
            resto.append(ln)
    return resto, com


def propios(mod):
    """Direcciones que caen dentro de una instruccion y que el programa escribe: el operando que se cambia sobre la marcha."""
    d, dentro = {}, {}
    for a in mod.ins:
        for i in range(mod.t.ilen(a)):
            dentro[a + i] = a
    for a in mod.ins:
        op, op2 = mod.b(a), mod.b(a, 1)
        w = mod.w(a, 1) if op in (0x32, 0x22) else mod.w(a, 2) if op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73) or op in (0xDD, 0xFD) and op2 == 0x22 else None
        if w in dentro:
            d.setdefault(w, dentro[w])
    return d


FLAG = {0: "si no", 1: "si si", 2: "si no llega", 3: "si pasa", 4: "", 5: "", 6: "si es positivo", 7: "si es negativo"}


def automatico(mod, rut, va, datos):
    out, prop = {}, propios(mod)
    suyo = {}
    for x, a in prop.items():
        suyo.setdefault(a, x)

    for i, a in enumerate(mod.ins):
        op, n, c = mod.b(a), mod.t.ilen(a), None
        op2 = mod.b(a, 1) if n > 1 else 0
        w = mod.w(a, 1) if n == 3 and op not in (0xDD, 0xFD) else (mod.w(a, 2) if n == 4 and (op == 0xED or op2 in (0x21, 0x22, 0x2A)) else None)
        if w is not None and w < 0x100 and op in (0x01, 0x11, 0x21) and mod.m == "juego":
            w = None                                          # es un numero, no una direccion
        seq = bytes(mod.raw[a - mod.org:a - mod.org + 8])
        if mod.m == "juego":
            c = EX.comenta(a)
        if c:
            pass
        elif op in (0xC3, 0xCD) or (op & 0xC7) in (0xC2, 0xC4):
            c = BIOS.get(w) if w < 0x200 and w in BIOS else rut.get(w)
            if c and (op & 0xC7) == 0xC2:
                c = "%s: %s" % (["no", "si", "no", "si"][op >> 3 & 3] if op < 0xE0 else "salta", c)
        elif op in (0x18, 0x20, 0x28, 0x30, 0x38):
            c = rut.get(a + 2 + (op2 ^ 0x80) - 0x80)
            if c and op != 0x18:
                c = "%s: %s" % ({0x20: "no", 0x28: "si", 0x30: "no", 0x38: "si"}[op], c)
        elif w is not None:
            guarda = op in (0x32, 0x22) or (op == 0xED and op2 in (0x43, 0x53, 0x63, 0x73)) or op2 == 0x22 and op in (0xDD, 0xFD)
            if w in va:
                c = ("guarda " if guarda else "") + va[w]
            elif guarda and w in prop:
                c = "lo escribe dentro de la instruccion de 0x%04X" % prop[w]
            elif a in suyo:
                c = "el numero lo pone el programa sobre la marcha"
            elif w in datos and (op != 0x01):
                c = datos[w]
            elif w in rut and op != 0x01:
                c = "la rutina: " + rut[w]
        elif op in (0xDD, 0xFD) and n >= 3:
            r, d = "ix" if op == 0xDD else "iy", mod.b(a, 2)
            d -= 256 * (d > 127)
            t = next((t for x, y, q, t in CAMPOS if x <= a < y and q == r), PERSONA if r == "iy" else SPRITE) if mod.m == "juego" else {}
            c = t.get(d)
            if op2 == 0xCB and c:
                q = mod.b(a, 3)
                bit, que = q >> 3 & 7, q >> 6
                c = {1: "mira el bit %d: %s", 2: "quita el bit %d: %s", 3: "pone el bit %d: %s"}.get(que, "%d %s") % (bit, c)
        elif op in (0xD3, 0xDB):
            c = PUERTO.get(op2)
        elif n == 2 and a in suyo:
            c = "el numero lo pone el programa sobre la marcha"
        # giros que se repiten por todo el juego
        elif seq[:5] == b"\x85\x6f\x8c\x95\x67":
            c = "HL + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "HL + A"
        elif seq[:5] == b"\x83\x5f\x8a\x93\x57":
            c = "DE + A"
            for q in range(1, 5):
                out[mod.ins[i + q]] = "DE + A"
        elif seq[:2] in (b"\x78\xb1", b"\x7a\xb3", b"\x7c\xb5", b"\x7b\xb2"):
            c = out[mod.ins[i + 1]] = "a cero?"
        elif op == 0xD9:
            c = "los otros registros"
        elif op == 0x08:
            c = "los otros A y banderas"
        elif op == 0xC9:
            c = "vuelve"
        elif op == 0xF3:
            c = "sin interrupciones"
        elif op == 0xFB:
            c = "con interrupciones"
        elif op in (0xC5, 0xD5, 0xE5, 0xF5) or op in (0xDD, 0xFD) and op2 == 0xE5:
            c = "lo aparta"
        elif op in (0xC1, 0xD1, 0xE1, 0xF1) or op in (0xDD, 0xFD) and op2 == 0xE1:
            c = "lo recupera"
        elif op == 0xAF:
            c = "cero"
        elif op == 0xA7:
            c = "es cero?"
        elif op == 0xE3 and seq[1] == 0xE3 or op == 0xE3 and out.get(mod.ins[i - 1]) == "espera al VDP":
            c = "espera al VDP"
        elif op == 0x10:
            c = "y asi hasta acabar"
        elif seq[:2] == b"\xed\xb0":
            c = "lo copia"
        elif seq[:2] == b"\xdd\x23" or seq[:2] == b"\xfd\x23":
            c = "el siguiente"
        elif op == 0x23:
            c = "avanza en la tabla"
        elif op in (0x5E, 0x4E, 0x66) and mod.b(a, 1) == 0x23 and mod.b(a, 2) in (0x56, 0x46):
            c = "de la tabla, byte bajo"
        elif op in (0x56, 0x46) and mod.b(a, -1) == 0x23 and mod.b(a, -2) in (0x5E, 0x4E):
            c = "de la tabla, byte alto"
        elif seq[:2] in (b"\xdd\x09", b"\xdd\x19", b"\xfd\x09", b"\xfd\x19"):
            c = "la ficha siguiente"
        elif op in (0x0B, 0x1B) and seq[1:3] in (b"\x78\xb1", b"\x7a\xb3", b"\x7b\xb2"):
            c = "uno menos"
        elif (op & 0xC7) == 0xC0:
            c = "si no es, vuelve" if op == 0xC0 else "si es, vuelve" if op == 0xC8 else "si no llega, vuelve" if op == 0xD8 else "si pasa, vuelve"
        elif op == 0x37:
            c = "acarreo: asi avisa a quien llama"
        elif op == 0x3F:
            c = "al reves"
        elif op == 0xEB:
            c = "cambia DE por HL"
        elif op in (0x87, 0x0F, 0x07, 0x29) or op == 0xCB and op2 in (0x3C, 0x3D, 0x39, 0x3F, 0x23, 0x25):
            k, x, d = 1, a + n, bytes(mod.raw[a - mod.org:a - mod.org + n])
            while bytes(mod.raw[x - mod.org:x - mod.org + n]) == d:
                k, x = k + 1, x + n
            v = a
            while bytes(mod.raw[v - n - mod.org:v - mod.org]) == d and v - n in mod.k:
                k, v = k + 1, v - n
            c = "%s %d" % ("x" if op in (0x87, 0x29) or op2 in (0x23, 0x25) and op == 0xCB else "entre", 2 ** k)
            if op == 0x07:
                c = "los bits altos, abajo"
            if op == 0x0F and k == 2:
                c = "los bits bajos, arriba"
        elif op in (0x06, 0x0E, 0x16) and a not in suyo:
            x, p = a + n, 0
            while p < 60 and x in mod.k and op == 0x06:
                if mod.b(x) == 0x10 and x + 2 + mod.b(x, 1) - 256 >= a:
                    c = "%d vueltas" % op2
                    break
                p, x = p + 1, x + mod.t.ilen(x)
        elif op == 0xFE and op2 == 0xFF:
            c = "0xFF: se acaba la lista"
        elif op == 0x12:
            c = "lo escribe en DE"
        elif op == 0x77:
            c = "lo escribe en HL"
        elif op == 0x7E:
            c = "lo lee de HL"
        elif op == 0x1A:
            c = "lo lee de DE"
        elif op == 0x13:
            c = "avanza el destino"
        if c and a not in out:
            out[a] = c
    return out


def etiquetas(mod, lineas):
    con = {int(x.split()[1], 16): x.split()[2] for x in lineas if x[0] == "L"}
    usados, out, base, n = set(con.values()), [], None, 0
    for a in mod.ins:
        if a in con:
            base, n = con[a], 0
        elif a in mod.ent and base:
            n += 1
            while "%s_%d" % (base, n) in usados:
                n += 1
            out.append("L 0x%04x %s_%d" % (a, base, n))
            usados.add("%s_%d" % (base, n))
    return out


def rutinas(mod, L):
    r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
    out, base = {a: t or n for a, (n, t) in r.items()}, None
    for a in mod.ins:
        if a in r:
            base = r[a][0]
        elif a in mod.ent and base:
            out[a] = "sigue en " + base
    return out


def hereda(mod, otro, todo):
    """Comentarios de otro modulo para los tramos de ocho instrucciones o mas que son iguales, aunque esten en otra direccion."""
    def forma(m, a):
        op, n = m.b(a), m.t.ilen(a)
        return (op, n) if n == 3 and op not in (0xDD, 0xFD) else tuple(m.raw[a - m.org:a - m.org + n])
    A, B = [forma(otro, a) for a in otro.ins], [forma(mod, a) for a in mod.ins]
    idx, out = {}, {}
    for i in range(len(A) - 8):
        idx.setdefault(tuple(A[i:i + 8]), i)
    i = 0
    while i < len(B) - 8:
        j = idx.get(tuple(B[i:i + 8]))
        if j is None:
            i += 1
            continue
        while i < len(B) and j < len(A) and A[j] == B[i]:
            if otro.ins[j] in todo:
                out[mod.ins[i]] = todo[otro.ins[j]]
            i, j = i + 1, j + 1
    return out


def endereza(mod, todo, com):
    """Tras un bit que se pregunta, el salto con Z es el "no" y el salto con NZ es el "si"."""
    for i, a in enumerate(mod.ins[:-1]):
        op, op2 = mod.b(a), mod.b(a, 1)
        x = op2 if op == 0xCB else mod.b(a, 3) if op in (0xDD, 0xFD) and op2 == 0xCB else 0
        if x >> 6 != 1 or not todo.get(a, "").endswith("?"):
            continue
        for b in mod.ins[i + 1:i + 3]:
            o = mod.b(b)
            if o not in (0x20, 0x28, 0xC2, 0xCA, 0xC0, 0xC8, 0xC4, 0xCC):
                break
            bien = "no" if o in (0x28, 0xCA, 0xC8, 0xCC) else "si"
            t = todo.get(b, "")
            if b not in com and re.match(r"(si|no): ", t):
                todo[b] = bien + t[2:]


def procesa():
    va, hecho = {int(x[:4], 16): x[5:] for x in lee("variables.txt")}, {}
    for m in ORG:
        mod = Modulo(m)
        fuente = "pergamino.mano" if m == "final" else m + ".mano"
        L, com = reparte(lee(fuente), mod, m) if os.path.exists(os.path.join(S, fuente)) else ([], {})
        if m == "final" and os.path.exists(os.path.join(S, "final.mano")):
            L = [x for x in L if x[0] != "D"] + lee("final.mano")
        dat = {int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"}
        todo = automatico(mod, rutinas(mod, L), va if m == "juego" else {}, dat)
        hecho[m] = [mod, L, com, todo]
    for m, de in COPIA.items():
        t = dict(hecho[de][3])
        t.update(hecho[de][2])
        h = hereda(hecho[m][0], hecho[de][0], t)
        h.update({x: c for x, c in hecho[m][3].items() if x not in h or not generico(c)})
        hecho[m][3] = h
    hecho["final"][3] = {**{a: c for a, c in hecho["pergamino"][3].items() if a in hecho["final"][0].k}, **hecho["final"][3]}
    for m in hecho:
        mod, L, com, todo = hecho[m]
        todo.update(com)
        r = {int(p[1], 16): (p[2], corta(p[3]) if len(p) > 3 else "") for p in (x.split(" ", 3) for x in L) if p[0] == "L"}
        fijos = {a: d for a, (_n, d) in r.items()}
        fijos.update({int(p[1], 16): corta(p[4]) for p in (x.split(" ", 4) for x in L) if p[0] == "D"})
        if m == "juego":
            fijos.update(va)
        for _ in range(2):                                    # la segunda vuelta aprovecha lo que ha dicho la primera
            todo.update(Contexto(mod, {a: n for a, (n, _d) in r.items()}, {a: d for a, (_n, d) in r.items()}, todo, com, fijos).pasa())
    hecho["final"][3].update({a: c for a, c in hecho["pergamino"][3].items() if a in hecho["final"][0].k})   # es el mismo codigo
    for mod, _L, com, todo in hecho.values():
        endereza(mod, todo, com)
    return hecho


def sueltos(mod, L):
    """Los datos que van detras de rst 8, de rst 0x10 y de las llamadas de la logica: la expresion, el numero o la tabla."""
    if mod.m != "juego":
        return []
    ya = [(int(p[1], 16), int(p[2], 16)) for p in (x.split() for x in L if x[0] == "D")]
    out, p = [], mod.org
    for a in mod.ins + [0x66DD]:
        if a > 0x66DD:
            break
        if a > p and not any(x <= p < y for x, y in ya):
            op = mod.b(p, -1)
            que = "la variable y la expresion" if op == 0xD7 else "la expresion" if op == 0xCF else "lo que lee la llamada de antes"
            out.append("D 0x%04X 0x%04X dato_%04x %s" % (p, a, p, que))
        p = max(p, a + mod.t.ilen(a)) if a < 0x66DD else p
    return out


def main():
    h = procesa()
    if len(sys.argv) == 3:
        mod, L, com, todo = h[sys.argv[1]]
        a, b = (int(x, 16) for x in sys.argv[2].split("-"))
        print([hex(x) for x in mod.ins if a <= x < b and x not in todo])
        return
    for m, (mod, L, com, todo) in h.items():
        if "--faltan" in sys.argv:
            print(m, len(mod.ins), "instrucciones,", len(todo), "comentadas, %.1f %%" % (100 * len(todo) / max(1, len(mod.ins))))
        L = L + sueltos(mod, L) + ["C 0x%04x %s" % x for x in sorted(todo.items())] + etiquetas(mod, L)
        with open(os.path.join(S, m + ".notes"), "w", encoding="utf-8", newline="\n") as f:
            f.write("# Generado por tools/anota.py a partir de src/%s.mano. No se edita.\n" % m + "\n".join(L) + "\n")


if __name__ == "__main__":
    main()
