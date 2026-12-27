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
        """Andando desde la entrada, con las reglas del juego: escalones de frente y sitio para las cuatro casillas del cuerpo."""
        p = planos.anda_todo()
        self.assertEqual({planos.pantalla(*k) for k in p}, set(LLENAS))
        self.assertIn((2, 0x18, 0x65), p)


    def test_el_laberinto_con_las_teclas(self):
        """La linea blanca del plano, desde debajo de la escalera D, en el scriptorium, hasta el Finis Africae, andada solo con las teclas.

        El espejo esta cerrado: se llega ante el, se dice la clave con Q y R y se sigue. En cada sitio, la altura de Guillermo es la del plano.
        tools/anda_biblioteca.py lo saca al reves: pregunta al juego en cada sitio y el camino mas corto tambien son 477 casillas."""
        g = P.partida()
        P.vueltas(g, 3)
        E.al_dia(g, 6, 0)
        E.lampara(g)
        g.mem[0x22FD] = 1                                     # la clave es IXX: el escalon de abajo
        r = planos.ruta(planos.anda_todo(), (2, 0x18, 0x65))
        r = r[r.index((1, 0x4B, 0x25)):]
        for ficha, x, y in ((P.GUILLERMO, 0x4B, 0x25), (P.ADSO, 0x4B, 0x23)):
            P.pon(g, ficha, x, y, 0x0B + int(planos.Z[1][y, x]))
        P.vueltas(g, 4)
        c = E.Camara(g, 10 ** 9)
        sitios = []
        antes = c.vueltas

        def vueltas(*a, **k):
            antes(*a, **k)
            sitios.append((g.mem[0x2579], g.mem[0x257A], g.mem[0x257B]))
        c.vueltas = vueltas
        q = [(x, y) for _f, x, y in r]
        q = [a for a, b in zip(q, [None] + q) if a != b]
        self.assertEqual(len(q) - 1, 477)
        k = q.index((0x22, 0x6D))
        E.persigue(c, q[:k + 1])
        self.assertEqual((g.mem[0x2579], g.mem[0x257A], g.mem[0x22CD]), (0x22, 0x6D, 1))
        c.vueltas(10, "arriba")
        self.assertEqual(g.mem[0x2579], 0x22)                 # cerrado no se pasa
        c.vueltas(3, "Q", "R")
        self.assertEqual((g.mem[0x22CD], g.mem[0x3367]), (0, 0))
        E.persigue(c, q[k:])
        self.assertEqual((g.mem[0x2579], g.mem[0x257A], g.mem[P.PANTALLA]), (0x18, 0x65, 0x73))
        for x, y, z in sitios:
            f = planos.nivel(z)
            self.assertLessEqual(abs(planos.BASE[f] + int(planos.Z[f][y, x]) - z), 1, (hex(x), hex(y)))
        self.assertLess(g.mem[0x3357] | g.mem[0x3358] << 8, 768)

    def test_la_linea_no_pisa_los_muros(self):
        """Por donde pasa la linea, las cuatro casillas del cuerpo se diferencian en un escalon como mucho."""
        for f, x, y in planos.ruta(planos.anda_todo(), (2, 0x18, 0x65)):
            c = planos.Z[f][y - 1:y + 1, x - 1:x + 1]
            self.assertLessEqual(int(c.max() - c.min()), 1, (f, hex(x), hex(y)))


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

    def test_la_persecucion(self):
        """El camino de la web, andado solo con las teclas, acaba en el cien por cien. Giro 1, izquierda; 3, derecha."""
        c = E.e_huida()
        self.assertEqual((c.g.mem[0x3367], c.g.mem[0x3377], c.g.mem[0x22FE]), (1, 0, 0x67))
        self.assertEqual(c.giros, [(3, 7), (1, 4), (3, 12), (3, 2), (1, 2), (3, 8), (1, 8), (1, 10), (1, 8), (3, 4), (1, 2), (3, 4), (1, 2), (3, 46), (1, 9)])

    def test_sin_guantes(self):
        c = E.con_jorge(False)
        E.a_por_el_libro(c)
        c.vueltas(900, hasta=lambda g: g.mem[0x3367])
        self.assertEqual(c.g.mem[0x3367], 1)
        self.assertNotEqual(c.g.mem[0x3377], 0)


if __name__ == "__main__":
    unittest.main()
