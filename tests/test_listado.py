"""Lo que dicen los listados, comprobado sin ejecutar el juego. Sin numpy ni PIL."""
import glob
import hashlib
import json
import os
import re
import shutil
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import expresiones  # noqa: E402
import formatos as F  # noqa: E402
import frases  # noqa: E402
import monta_cinta  # noqa: E402

ORG = {"cargador": 0xA000, "interprete": 0xF180, "pergamino": 0x8000, "juego": 0x0100, "final": 0x8000}


def lee(*p):
    with open(os.path.join(RAIZ, *p), encoding="utf-8") as f:
        return f.read()


def crudo(m):
    with open(os.path.join(RAIZ, "work", m + ".raw"), "rb") as f:
        return f.read()


class Cinta(unittest.TestCase):
    def test_la_cinta_se_monta(self):
        """Con los ocho trozos sale el sha256 de la original. make verify lo hace con lo reensamblado."""
        d = tempfile.mkdtemp(dir=os.path.join(RAIZ, "work"))
        try:
            for m in tuple(ORG) + ("cola", "pantalla", "cabeza"):
                with open(os.path.join(d, m + ".bin"), "wb") as f:
                    f.write(crudo(m))
            self.assertEqual(hashlib.sha256(monta_cinta.monta(d)).hexdigest(), monta_cinta.SHA)
        finally:
            shutil.rmtree(d)

    def test_el_fuente_original(self):
        """El trozo de codigo fuente esta en los dos pergaminos, y su lista de rutinas va en el orden de la tabla del interprete."""
        for m in ("pergamino", "final"):
            d = crudo(m)
            for t in (b"trasla  equ 4", b"copy    equ 5", b"jsr     equ 6", b"scr     equ 7", b"ldiram:", b"nobrit: db 1,4,6,13,12,7,11,14"):
                self.assertIn(t, d[0x39F8:], (m, t))
        self.assertEqual(list(crudo("interprete")[0xF20A - 0xF180:][:8]), [1, 4, 6, 13, 12, 7, 11, 14])

    def test_ms_dos(self):
        self.assertIn(b"Insufficient disk space$", crudo("pergamino"))


class Listados(unittest.TestCase):
    def test_todo_explicado(self):
        for m, org in ORG.items():
            n = len(crudo(m))
            hecho = bytearray(n)
            for k, a, b in json.loads(lee("work", m + ".trace.json"))["blocks"]:
                if k == "c":
                    hecho[a - org:b - org] = b"\1" * (b - a)
            for ln in lee("src", m + ".notes").splitlines():
                if ln.startswith("D "):
                    a, b = (int(x, 0) for x in ln.split()[1:3])
                    hecho[max(0, a - org):b - org] = b"\1" * (min(b, org + n) - max(a, org))
            self.assertEqual(hecho.count(0), 0, m)

    def test_todas_las_instrucciones_comentadas(self):
        for m in ORG:
            ins = [x for x in lee("src", m + ".asm").splitlines() if re.match(r"^\t(?!defb|defw|org).*;[0-9a-f]{4}", x)]
            self.assertEqual([x for x in ins if not re.search(r";[0-9a-f]{4}\s+;", x)], [], m)

    def test_los_comentarios_dicen_algo(self):
        """Ninguno se queda en "vuelve", "lo aparta" o "avanza en la tabla": dice que, de donde o para que."""
        import contexto
        for m in ORG:
            t = [ln.split(" ", 2)[2] for ln in lee("src", m + ".notes").splitlines() if ln.startswith("C ")]
            self.assertEqual([x for x in t if contexto.generico(x) or x == contexto.PONE], [], m)

    def test_ninguna_rutina_llamada_sin_nombre(self):
        for m in ORG:
            self.assertEqual(re.findall(r"call L_[0-9A-F]{4}", lee("src", m + ".asm")), [], m)

    def test_segunda_linea(self):
        for m in ORG:
            self.assertRegex(lee("src", m + ".asm").splitlines()[1], r"^; LA ABADIA DEL CRIMEN - MSX \(Opera Soft\) - ")

    def test_nada_de_mas(self):
        self.assertEqual({os.path.basename(x)[:-4] for x in glob.glob(os.path.join(RAIZ, "src", "*.asm"))}, set(ORG))

    def test_nada_de_otros_juegos(self):
        malos = ["living" + "stone", "cosa " + "nostra", "cosmic" + " sheriff", "turbo" + " girl", "mega" + "nova", "phan" + "tis", "hun" + "dra", "nona" + "med", "con" + "sola"]
        for f in glob.glob(os.path.join(RAIZ, "src", "*")) + glob.glob(os.path.join(RAIZ, "tools", "*.*")) + [os.path.join(RAIZ, "Makefile")]:
            if os.path.isfile(f) and "contenido_web" not in f and not f.endswith("z80msx.dll"):
                with open(f, encoding="utf-8", errors="replace") as h:
                    t = h.read().lower()
                for x in malos:
                    self.assertNotRegex(t, r"\b%s\b" % re.escape(x), os.path.basename(f))


class Datos(unittest.TestCase):
    def test_pantallas(self):
        n = [x for x in range(0x74) if x not in F.VACIAS]
        t = [F.programa(x)[1] for x in n]
        self.assertEqual((len(n), sum(t), min(t), max(t)), (92, 8465, 47, 167))
        self.assertEqual(len({m for x in n for m, *_ in F.piezas(x)}), 82)
        for x in n:
            F.pantalla(x)

    def test_frases(self):
        self.assertEqual(len(frases.crudas()[0]), 56)
        self.assertEqual(sum(len(expresiones.frase(i)) for i in range(56)), 3260)

    def test_claves_del_espejo(self):
        c = [bytes(b & 0x7F for b in F.M[0x510A + 3 * i:0x510D + 3 * i]) for i in range(3)]
        self.assertEqual(c, [b"IXX", b"XIX", b"XXI"])

    def test_notas_del_amstrad(self):
        """Con el reloj de 1 MHz, la primera nota es un do (16,35 Hz); en el MSX, 10,08 semitonos mas."""
        import math
        n = F.w(0x52CB)
        self.assertAlmostEqual(1e6 / 16 / n, 16.35, 2)
        self.assertAlmostEqual(12 * math.log2(1.7897725), 10.08, 2)

    def test_tecla_anulada(self):
        """0x38D9: xor a y ret."""
        self.assertEqual(F.M[0x38D9:0x38DB], b"\xAF\xC9")


if __name__ == "__main__":
    unittest.main()
