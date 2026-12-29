"""El juego en el emulador: el menu, una partida y cualquier sitio del barco."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from maquina import INICIO, Maquina  # noqa: E402

VUELTA = 0x9317
X, Y, MIRA, BALAS, VIDAS, ARMA, ZONA, COFRES, FUERZA = 0x8E23, 0x8E24, 0x8E20, 0x8E29, 0x8E26, 0x8E27, 0x8E41, 0x8E3D, 0x8E25
BASE = {}


def cuadros(g, n):
    for _ in range(n):
        g.un_cuadro()


def toca(g, *t, n=12, luego=10):
    g.pulsa(*t)
    cuadros(g, n)
    g.pulsa()
    cuadros(g, luego)


def _pon(k):
    g = BASE["g"].vuelve(BASE[k])
    g.pulsa()
    return g


def menu():
    if "menu" not in BASE:
        g = Maquina().carga(INICIO)
        BASE["g"] = g
        cuadros(g, 60)
        toca(g, "espacio", n=20, luego=60)                    # la pantalla de carga espera una tecla
        BASE["menu"] = g.guarda()
    return _pon("menu")


def partida():
    if "partida" not in BASE:
        g = menu()
        g.pulsa("0")
        for _ in range(3000):
            if g.un_cuadro(VUELTA) == VUELTA:
                break
        else:
            raise RuntimeError("no empieza: %04X" % g.pc)
        BASE["partida"] = g.guarda()
    return _pon("partida")


def vueltas(g, n):
    for _ in range(n):
        for _k in range(200):
            if g.un_cuadro(VUELTA) == VUELTA:
                break
        else:
            raise RuntimeError("se ha parado: %04X" % g.pc)


def situa(g, zona, col, fila, x=0x50, y=0x50):
    """El pirata en esa casilla (de ocho puntos) del plano, sin enemigos ni balas alrededor"""
    n, p = g.mem[0x8E63 + zona], g.w(0x8E5B + 2 * zona)
    c, f = max(1, min(n - 5, (col - x // 8) // 4 + 1)), max(1, min(13, (fila - y // 8) // 4 + 1))
    g.mem[ZONA], g.mem[0x8E44], g.mem[0x8E31], g.mem[0x8E32] = zona, n, c, f
    g.pon(0x8E42, [0, 0])
    g.pon(0x8E2F, [0, 0])
    g.mem[X], g.mem[Y] = (col - (c - 1) * 4) * 8, (fila - (f - 1) * 4) * 8
    a = p + 2 * ((f - 1) * n + c - 1)
    g.pon(0x8E45, [a & 255, a >> 8, 0xE8, 3, 0x68, 0x1C])
    g.pon(0x900C, bytes(63))
    g.pon(0x8E67, bytes(84))


def inmortal(g):
    """El truco del propio juego: no resta vidas"""
    g.mem[0x960A] = 0xB7
