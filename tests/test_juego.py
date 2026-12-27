"""El juego, ejecutado en nuestro emulador (tools/maquina.py). Hace falta la BIOS de un MSX1 (MSX_BIOS), numpy y PIL."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import numpy as np  # noqa: E402
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import partida as P  # noqa: E402
import planos  # noqa: E402

LLENAS = [n for n in range(0x74) if n not in F.VACIAS]


class Pantallas(unittest.TestCase):
    def test_iguales_a_las_del_juego(self):
        """Las 92: el fondo y los puntos. La 0x72 cambia en 500 puntos, los del espejo."""
        for n in LLENAS:
            g = P.partida()
            g.llama(0x225A, a=n)
            g.mem[0x0B08] = 0
            g.llama(0x0F74)
            i = np.array(g.indices())[:160]
            f = F.pantalla(n)
            self.assertEqual(int(((i == i.max()) != (np.array(F.puntos(f.b)) == 1)).sum()), 500 if n == 0x72 else 0, hex(n))

    def test_se_llega_a_todas(self):
        v = planos.recorre()[0]
        vistas = {planos.pantalla(f, x, y) for f in range(3) for y, x in zip(*np.nonzero(v[f]))}
        self.assertEqual(vistas, set(LLENAS))


class Secretos(unittest.TestCase):
    def test_la_d_pasa_de_hora_con_un_byte(self):
        for byte, hora in ((0xAF, 4), (0xC9, 5)):
            g = P.partida()
            P.vueltas(g, 5)
            g.mem[0x38D9] = byte
            P.vueltas(g, 2, "D")
            P.vueltas(g, 3)
            self.assertEqual(g.mem[P.HORA], hora)

    def test_guardar_en_memoria(self):
        g = P.partida()
        P.vueltas(g, 5)
        P.vueltas(g, 2, "CTRL", "F1")
        antes = bytes(g.mem[0x2579:0x257C])
        P.vueltas(g, 40, "arriba")
        self.assertNotEqual(bytes(g.mem[0x2579:0x257C]), antes)
        P.vueltas(g, 1, "SHIFT", "F1")
        P.vueltas(g, 3)
        self.assertEqual(bytes(g.mem[0x2579:0x257C]), antes)

    def test_el_libro_el_primer_dia(self):
        g = P.partida()
        P.vueltas(g, 3)
        P.pon(g, P.GUILLERMO, 0x34, 0x5A, 0x0F, 3)
        P.pon(g, P.ADSO, 0x31, 0x5A, 0x0F, 3)
        P.vueltas(g, 34, "arriba")
        self.assertTrue(g.mem[0x2330] & 0x80)
        self.assertEqual(g.mem[P.DIA], 1)


class Espejo(unittest.TestCase):
    def test_los_tres_escalones(self):
        """Cada numero, en los tres escalones: solo uno abre."""
        for clave in (1, 2, 3):
            for k, y in enumerate((0x6D, 0x69, 0x65), 1):
                g = P.partida()
                P.vueltas(g, 3)
                E.lampara(g)
                P.pon(g, P.GUILLERMO, 0x22, y, 0x1A, 2)
                P.pon(g, P.ADSO, 0x29, 0x6B, 0x18, 2)
                P.vueltas(g, 4)
                g.mem[0x22FD] = clave
                P.vueltas(g, 2, "Q", "R")
                self.assertEqual((g.mem[0x22CD], g.mem[0x3367]), (0, 0 if k == clave else 1), (clave, k))


class Final(unittest.TestCase):
    def test_con_guantes(self):
        """Jorge se come el libro: cien por cien."""
        c = E.e_final()
        g = c.g
        self.assertEqual((g.mem[0x3377], g.mem[0x3367]), (0, 1))
        self.assertIn(b"100", bytes(g.mem[0x3A3E:0x3A51]))

    def test_sin_guantes(self):
        c = E.con_jorge(False)
        E.a_por_el_libro(c)
        c.vueltas(900, hasta=lambda g: g.mem[0x3367])
        self.assertEqual(c.g.mem[0x3367], 1)
        self.assertNotEqual(c.g.mem[0x3377], 0)


if __name__ == "__main__":
    unittest.main()
