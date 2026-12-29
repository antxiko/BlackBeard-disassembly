#!/usr/bin/env python3
"""Los GIF: el juego ejecutado (tools/maquina.py) y las imagenes que pinta el haz, a su ritmo (50 cuadros por segundo).

En algunas se escribe antes en la memoria para no esperar. TOCADO dice que.
Uso: escenas.py carpeta [escena ...]
"""
import os
import sys

import numpy as np

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import pantalla  # noqa: E402
import partida as P  # noqa: E402

TOCADO = {}
SALA = "se entra directamente en esa sala"


class Camara:
    def __init__(self, g, caja=(0, 0, 256, 192), cada=1):
        self.g, self.im, self.t, self.k, self.caja, self.cada = g, [], [], 0, caja, cada

    def cuadros(self, n, *pcs):
        for _ in range(n):
            r = self.g.un_cuadro(*pcs)
            if r is not None and r in pcs:
                return r
            if self.k % self.cada == 0:
                x, y, z, w = self.caja
                i = np.frombuffer(bytes(self.g.cuadro), np.uint8).reshape(192, 256)[y:w, x:z]
                if not self.im or (i != self.im[-1]).any():
                    self.im.append(i.copy())
                    self.t.append(self.k)
            self.k += 1
        return None

    def guarda(self, ruta, escala=2, cola=1.0):
        """El GIF cuenta en centesimas y un cuadro son dos."""
        t = [2 * k for k in self.t] + [2 * self.k + int(100 * cola)]
        ims = [pantalla.a_imagen(i, escala) for i in self.im]
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=[10 * (b - a) for a, b in zip(t, t[1:])], loop=0, disposal=1, optimize=False)
        print("%-24s %5d imagenes %6.1f s %6d KB" % (os.path.basename(ruta), len(ims), t[-1] / 100, os.path.getsize(ruta) // 1024), flush=True)


def graba(nombre, tocado=None):
    def d(f):
        ESCENAS[nombre] = f
        if tocado:
            TOCADO[nombre] = tocado
        return f
    return d


ESCENAS = {}


def anda(c, *pasos):
    """pasos: (teclas, cuadros)"""
    for t, n in pasos:
        c.g.pulsa(*t)
        c.cuadros(n)
    c.g.pulsa()


@graba("presentacion")
def presentacion(r):
    P.BASE.clear()
    g = P.Maquina()
    g.carga(0x9470)
    c = Camara(g, cada=2)
    c.cuadros(3000, 0xD6D8, 0xE1)
    c.guarda(r)


def anda_de_verdad(c, seg):
    guion = [("P",), ("P", "A"), ("A",), ("O",), ("Q",), ("P", "Q"), ("P",), ("A",), ("O", "A")]
    for k in range(int(seg * 50 / 10)):
        c.g.pulsa(*guion[k // 5 % len(guion)], *(("espacio",) if k % 5 == 4 else ()))
        c.cuadros(10)
    c.g.pulsa()


INMORTAL = "con el truco de las vidas puesto"
PUESTO = "se pone al pirata en ese sitio"


@graba("menu")
def menu(r):
    g = P.menu()
    c = Camara(g)
    c.cuadros(60)
    g.pulsa("3")
    c.cuadros(25)
    g.pulsa()
    c.cuadros(40)
    for t in ("H", "espacio", "W", "S", "A", "D"):
        g.pulsa(t)
        c.cuadros(12)
        g.pulsa()
        c.cuadros(45)
    c.guarda(r)


def zona(nombre, z, col, fila):
    @graba(nombre, PUESTO + ", " + INMORTAL)
    def f(r):
        g = P.partida()
        P.vueltas(g, 1)
        P.inmortal(g)
        P.situa(g, z, col, fila)
        P.vueltas(g, 2)
        c = Camara(g)
        anda_de_verdad(c, 12)
        c.guarda(r)


zona("cubierta", 0, 44, 16)
zona("camarote", 1, 30, 30)
zona("bodega", 2, 60, 36)
zona("abajo", 3, 40, 40)


def cofre(g, k, abajo=5):
    z, col, fila = g.mem[0x91B5 + 6 * k], g.mem[0x91B6 + 6 * k], g.mem[0x91B7 + 6 * k]
    P.situa(g, z, col, fila + abajo)


@graba("abre_un_cofre", PUESTO)
def abre(r):
    g = P.partida()
    P.vueltas(g, 1)
    g.mem[0x91B5 + 3] = 7                                     # que lleve una vida, para verla
    cofre(g, 0, 7)
    P.vueltas(g, 2)
    c = Camara(g)
    anda(c, ((), 20), (("Q",), 40), ((), 10), (("espacio",), 12), ((), 60), (("P",), 50), ((), 60))
    c.guarda(r)


@graba("canionazo", PUESTO + ", con la antorcha ya en la mano, " + INMORTAL)
def canion(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.inmortal(g)
    g.mem[0x8E58] = 0xFF
    P.situa(g, 0, 0x77, 0x1B)
    P.vueltas(g, 2)
    c = Camara(g)
    anda(c, ((), 20), (("Q",), 120), ((), 120))
    c.guarda(r)


@graba("borracho", "se le pone borracho; solo se pulsa la P")
def borracho(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.inmortal(g)
    P.situa(g, 0, 40, 56)
    P.vueltas(g, 2)
    g.mem[0x8E28] = 20
    c = Camara(g)
    anda(c, (("P",), 330))
    c.guarda(r)


@graba("trampa", PUESTO)
def trampa(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.situa(g, 0, 33, 27)
    P.vueltas(g, 2)
    c = Camara(g)
    g.pulsa("A")
    for _ in range(200):                                      # hasta pisarla
        c.cuadros(1)
        if (g.mem[P.Y] >> 3) + 4 * (g.mem[0x8E32] - 1) + g.mem[0x8E43] >= 33:
            break
    g.pulsa()
    c.cuadros(330)
    print("   zona", g.mem[P.ZONA])
    c.guarda(r)


@graba("escotilla", PUESTO + ", sobre la escotilla")
def escotilla(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.situa(g, 0, 52, 36)
    P.vueltas(g, 2)
    c = Camara(g)
    anda(c, ((), 30), (("espacio",), 15), ((), 200))
    print("   zona", g.mem[P.ZONA])
    c.guarda(r)


@graba("muere", PUESTO)
def muere(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.situa(g, 0, 60, 40)
    P.vueltas(g, 2)
    c = Camara(g)
    for _ in range(60):
        if c.cuadros(25, 0xB767) == 0xB767:
            break
    n = max(0, len(c.im) - 60)
    k0 = c.t[n]
    c.im, c.t, c.k = c.im[n:], [t - k0 for t in c.t[n:]], c.k - k0
    c.cuadros(200)
    c.guarda(r)


def coge(g, clase):
    """Pone al pirata un paso antes del primer objeto de esa clase"""
    a = 0x8EBB
    while g.mem[a] != clase:
        a += 6
    P.situa(g, g.mem[a + 5], g.mem[a + 1] - 3, g.mem[a + 2] - 1)
    return a


@graba("sin_municion", "se dan por cogidas trece pistolas; la catorce la coge el pirata, y con ella treinta balas")
def sin_municion(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.inmortal(g)
    coge(g, 1)
    g.mem[0x8E3E], g.mem[P.BALAS] = 13, 0x05
    P.vueltas(g, 2)
    c = Camara(g)
    g.pulsa("P")
    for _ in range(300):
        if c.cuadros(1, 0x9F4C) == 0x9F4C:
            break
    print("   pistolas %d, balas %02X" % (g.mem[0x8E3E], g.mem[P.BALAS]))
    g.pulsa()
    c.cuadros(150)
    c.guarda(r)


@graba("el_final", "se dan por abiertos los nueve cofres y por acabados los enemigos; el pirata anda hasta el mapa")
def final(r):
    g = P.partida()
    P.vueltas(g, 1)
    P.inmortal(g)
    g.mem[P.COFRES], g.mem[0x8E57], g.mem[0x8E37] = 9, 0xFF, 0
    P.situa(g, 3, 88, 62)
    P.vueltas(g, 2)
    c = Camara(g)
    c.cuadros(30)
    g.pulsa("P", "Q")
    for _ in range(300):
        if c.cuadros(1, 0xAFAB) == 0xAFAB:
            break
    else:
        raise RuntimeError("no llega al mapa: %d %d" % (g.mem[P.X], g.mem[P.Y]))
    g.pulsa()
    c.cuadros(900)
    c.guarda(r)


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    for e in sys.argv[2:] or ESCENAS:
        ESCENAS[e](os.path.join(sys.argv[1], e + ".gif"))
