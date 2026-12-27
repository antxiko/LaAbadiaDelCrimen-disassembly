#!/usr/bin/env python3
"""La cinta (un TSX), en las dos direcciones.

  prepara   de la cinta a los binarios que se desensamblan, cada uno en la direccion donde se ejecuta:
              cargador.raw    0xA000-0xA087 del BIN "abadia": busca la RAM
              interprete.raw  0xF180-0xF37D: lee la lista de ordenes de la carga (en el BIN, 0xA088)
              cola.raw        0xA286-0xA400: lo que sobra del BIN
              pantalla.raw    0x8000-0x9FFF: la pantalla de carga
              pergamino.raw   0x8000-0xBFFF: el pergamino del principio
              cabeza.raw      0x4000-0x40FF: lo primero del bloque 2, que no se copia
              juego.raw       0x0100-0xF0FF: el juego, de los bloques 2 y 3
              final.raw       0x8000-0xBFFF: el pergamino del final
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "fdf156556a95066c4ea3be41ba76db4298539aa50d994821eca4895cfc905397"
CABECERA = b"\xD0" * 10 + b"abadia"
NUMEROS = {6: 0, 8: 1, 10: 2, 12: 3, 14: 0x23}              # los bloques de un byte, delante de cada uno


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 16)}


def trozos():
    b = bloques()
    assert b[4] == CABECERA and all(b[k] == bytes([v]) for k, v in NUMEROS.items())
    c = b[5][6:]
    assert struct.unpack("<HHH", b[5][:6]) == (0xA000, 0xA400, 0xA000)
    return {"cargador": c[:0x88], "interprete": c[0x88:0x286], "cola": c[0x286:], "pantalla": b[7], "pergamino": b[9],
            "cabeza": b[11][:0x100], "juego": b[11][0x100:] + b[13], "final": b[15]}


def monta(c):
    d = {n: lee(c, n + ".bin") for n in ("cargador", "interprete", "cola", "pantalla", "pergamino", "cabeza", "juego", "final")}
    datos = {"block%02d.raw" % k: bytes([v]) for k, v in NUMEROS.items()}
    datos.update({"block04.raw": CABECERA, "block05.raw": struct.pack("<HHH", 0xA000, 0xA400, 0xA000) + d["cargador"] + d["interprete"] + d["cola"],
                  "block07.raw": d["pantalla"], "block09.raw": d["pergamino"], "block11.raw": d["cabeza"] + d["juego"][:0x7F00], "block13.raw": d["juego"][0x7F00:],
                  "block15.raw": d["final"]})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for b in man["blocks"]:
        head = bytes.fromhex(b["head"])
        pay = datos[b["data"]] if b.get("data") else b""
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        for n, x in trozos().items():
            with open(os.path.join(W, n + ".raw"), "wb") as f:
                f.write(x)
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
