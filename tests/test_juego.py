"""El juego ejecutado (tools/maquina.py): lo que dice la web, comprobado. Necesita numpy, PIL y la BIOS de un MSX1."""
import os
import sys
import unittest
from collections import Counter

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import escenas as E  # noqa: E402
import formatos as F  # noqa: E402
import imagenes as I  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402


def empieza():
    g = P.partida()
    P.vueltas(g, 1)
    return g


def pulsa(g, n, *t):
    g.pulsa(*t)
    P.vueltas(g, n)
    g.pulsa()


class Barco(unittest.TestCase):
    def test_los_planos_contra_la_vram(self):
        """La ventana, sin contar figuras, es un trozo del plano dibujado desde la cinta."""
        for z, (c, f) in enumerate(((60, 44), (30, 30), (60, 36), (40, 40))):
            g = empieza()
            P.inmortal(g)
            P.situa(g, z, c, f)
            P.vueltas(g, 3)
            v = pantalla.indices(g.vram, g.vr)[:, :192]
            p = I.plano(z, 0)
            x, y = 32 * g.mem[0x8E31] - 32 + 8 * g.mem[0x8E42], 32 * g.mem[0x8E32] - 32 + 8 * g.mem[0x8E43]
            d = min(int((v != p[y + b:y + b + 192, x + a:x + a + 192]).sum()) for a in (0, 8, 16, 24, 32) for b in (0, 8, 16, 24, 32) if p[y + b:y + b + 192, x + a:x + a + 192].shape == v.shape)
            self.assertLess(d, 2600, z)

    def test_lo_que_hay_repartido(self):
        g = P.partida()
        n, a = Counter(), 0x8EBB
        while g.mem[a]:
            n[g.mem[a]] += 1
            a += 6
        self.assertEqual(dict(n), {1: 14, 2: 10, 4: 8, 5: 7})
        self.assertEqual(sorted(g.mem[0x9207 + k] & 127 for k in range(9)), [6, 7, 7, 7, 7, 8, 8, 8, 8])


class Reglas(unittest.TestCase):
    def test_un_cofre_se_abre_de_un_tiro(self):
        g = empieza()
        E.cofre(g, 0)
        P.vueltas(g, 2)
        pulsa(g, 1, "espacio")
        P.vueltas(g, 8)
        self.assertEqual((g.mem[P.COFRES], g.mem[P.BALAS]), (1, 0x29))

    def test_el_canionazo(self):
        """Con la antorcha, detras del canion: se rompe la pasarela y dejan de reponerse los enemigos."""
        g = empieza()
        P.inmortal(g)
        g.mem[0x8E58] = 0xFF
        P.situa(g, 0, 0x77, 0x15)
        P.vueltas(g, 1)
        self.assertEqual((g.mem[0x8E57], g.mem[0xC1CB]), (0, 0x2F))
        pulsa(g, 12, "Q")
        P.vueltas(g, 120)
        self.assertEqual((g.mem[0x8E57], g.mem[0xC1CB]), (0xFF, 0x35))
        n = g.mem[0x8E37]
        P.vueltas(g, 60)
        self.assertLess(n, 200)
        self.assertLessEqual(g.mem[0x8E37], n)

    def test_las_escotillas_y_las_trampas(self):
        g = empieza()
        P.situa(g, 0, 52, 36)
        P.vueltas(g, 2)
        pulsa(g, 2, "espacio")
        P.vueltas(g, 3)
        self.assertEqual(g.mem[P.ZONA], 2)
        g = empieza()
        P.situa(g, 0, 33, 33)
        P.vueltas(g, 40)
        self.assertEqual(g.mem[P.ZONA], 2)

    def test_la_pistola_catorce(self):
        """Con cofres por abrir, coger la ultima pistola acaba la partida, aunque da treinta balas."""
        g = empieza()
        P.inmortal(g)
        E.coge(g, 1)
        g.mem[0x8E3E], g.mem[P.BALAS] = 13, 0x05
        P.vueltas(g, 1)
        g.pulsa("P")
        for _ in range(300):
            if g.un_cuadro(0x9F4C) == 0x9F4C:
                break
        self.assertEqual((g.pc, g.mem[0x8E3E], g.mem[P.BALAS]), (0x9F4C, 14, 0x30))

    def test_el_mapa_es_el_final(self):
        g = empieza()
        P.inmortal(g)
        g.mem[P.COFRES], g.mem[0x8E57], g.mem[0x8E37] = 9, 0xFF, 0
        P.situa(g, 3, 88, 62)
        P.vueltas(g, 2)
        self.assertEqual(g.mem[P.COFRES], 10)
        g.pulsa("P", "Q")
        for _ in range(300):
            if g.un_cuadro(0xAFAB) == 0xAFAB:
                break
        self.assertEqual(g.pc, 0xAFAB)

    def test_el_truco(self):
        g = empieza()
        self.assertEqual(g.mem[0x960A], 0x3D)
        pulsa(g, 2, "U", "X", "Y", "Z")
        self.assertEqual(g.mem[0x960A], 0xB7)


class Color(unittest.TestCase):
    def test_la_rutina_esta_a_medias(self):
        """Ejecutada a mano, pinta cada casilla de un solo color: la tinta y el papel, iguales."""
        g = empieza()
        g.z.iff = 0
        g.llama(0x9BC5)
        c = [g.vram[0x2000 + k] for k in range(0x80 * 8)]
        self.assertTrue(all(x >> 4 == x & 15 for x in c[:192 * 4]))


if __name__ == "__main__":
    unittest.main()
