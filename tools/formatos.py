"""Los formatos del juego, leidos de los binarios de work/: losetas, planos y figuras."""
import os

try:
    import numpy as np
except ImportError:                                           # los tests del listado solo leen tablas
    np = None

W = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "work")
M = bytearray(65536)                                          # la memoria, como queda al cargar
for _m, _o in (("bajo", 0x2328), ("medio", 0x55F0), ("juego", 0x8400)):
    with open(os.path.join(W, _m + ".raw"), "rb") as _f:
        _d = _f.read()
    M[_o:_o + len(_d)] = _d
LOSETAS, ALTO = 0x2328, 18
ANCHOS = tuple(M[0x8E63:0x8E67])


def w(a):
    return M[a] | M[a + 1] << 8


PLANOS = tuple(w(0x8E5B + 2 * k) for k in range(4))


def plano(z):
    """[[(color, loseta)] * ancho] * 18; el bit 7 de la loseta, del reves de arriba abajo"""
    a, n = PLANOS[z], ANCHOS[z]
    return [[(M[a + 2 * (f * n + c)], M[a + 2 * (f * n + c) + 1]) for c in range(n)] for f in range(ALTO)]


def loseta(k, c=0):
    """(puntos 32 x 32, atributos 4 x 4 del Spectrum, con los dos colores que cambia el plano)"""
    a = LOSETAS + 144 * (k & 127)
    p = np.unpackbits(np.frombuffer(bytes(M[a:a + 128]), np.uint8).reshape(32, 4), axis=1)
    q = np.array([[atributo(M[a + 128 + 4 * f + x], c) for x in range(4)] for f in range(4)], np.uint8)
    return (p[::-1], q[::-1]) if k & 128 else (p, q)


def atributo(a, c):
    """Como 0x9D19: el papel azul y el negro se cambian por los colores que da el plano"""
    if a & 0x38 >= 0x10:
        return a
    return a & 0xC7 | ((c >> 1 if a & 8 else c << 3) & 0x38)
