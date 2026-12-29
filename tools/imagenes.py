#!/usr/bin/env python3
"""Las imagenes de la web, dibujadas desde los datos de la cinta (tools/formatos.py), y unas pocas del juego ejecutado (tools/partida.py).

Uso: imagenes.py carpeta
"""
import os
import sys

import numpy as np
from PIL import Image

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import formatos as F  # noqa: E402
import pantalla  # noqa: E402
import partida as P  # noqa: E402

COLOR = tuple(F.M[0x9C4F:0x9C5F])                             # los del MSX para cada uno del Spectrum, con brillo desde el 8
NOMBRES = "cubierta", "camarote", "bodega", "abajo"


def dibuja(i, s=1):
    return pantalla.a_imagen(np.asarray(i, np.uint8), s).convert("RGB")


def plano(z, color):
    """El plano entero de una zona. En blanco y negro, como lo ensenia el juego; en color, con lo que lleva la cinta"""
    t = np.array(COLOR, np.uint8)
    o = []
    for f in F.plano(z):
        g = []
        for c, k in f:
            p, q = F.loseta(k, c)
            q = q.repeat(8, 0).repeat(8, 1)
            b = np.where(q & 0x38 >= 0, 8, 0)                 # los de brillo: es lo que mejor se ve
            g.append(np.where(p, t[(q & 7) | b], t[(q >> 3 & 7) | b]) if color else np.where(p, 1, 15))
        o.append(np.hstack(g))
    return np.vstack(o)


def tira(figs, s=4, hueco=6, fondo=15):
    al = max(f.shape[0] for f in figs)
    o = np.full((al + 8, sum(f.shape[1] + hueco for f in figs) + hueco), fondo, np.uint8)
    x = hueco
    for f in figs:
        d = o[4 + al - f.shape[0]:4 + al, x:x + f.shape[1]]
        d[f != 255] = f[f != 255]
        x += f.shape[1] + hueco
    return dibuja(o, s)


def figura(a, w, h):
    """Con mascara: en cada linea, w bytes de mascara y w de dibujo. 1 negro, 15 blanco, 255 transparente"""
    d = np.frombuffer(bytes(F.M[a:a + 2 * w * h]), np.uint8).reshape(h, 2 * w)
    m, p = np.unpackbits(d[:, :w], axis=1), np.unpackbits(d[:, w:], axis=1)
    return np.where(p, 1, np.where(m, 255, 15)).astype(np.uint8)


def de_una_tabla(t):
    """Los doce dibujos de una tabla de cuatro direcciones y tres mascaras, sin repetir"""
    o = []
    for q in (F.w(t), F.w(t + 2), F.w(t + 6)):
        o += [F.w(q + 2 * k) for k in range(4) if F.w(q + 2 * k) not in o]
    return o


def isla_del_tesoro():
    b = np.unpackbits(np.frombuffer(bytes(F.M[0x64F0:0x7CF0]), np.uint8).reshape(-1, 1), axis=1)
    c = np.frombuffer(bytes(F.M[0x7CF0:0x7FF0]), np.uint8).repeat(8)
    v = np.where(b, (c >> 4)[:, None], (c & 15)[:, None])
    return np.where(v == 0, 1, v).reshape(3, 32, 8, 8, 8).transpose(0, 2, 3, 1, 4).reshape(192, 256)


def foto(g):
    return np.frombuffer(bytes(g.cuadro), np.uint8).reshape(192, 256).copy()


def main(d):
    os.makedirs(d, exist_ok=True)

    def pon(n, im):
        im.save(os.path.join(d, n + ".png"), optimize=True)
        print("%-24s %s" % (n, im.size), flush=True)
    from maquina import INICIO, Maquina
    P.BASE.clear()
    g = Maquina().carga(INICIO)
    P.cuadros(g, 3)
    pon("pantalla_carga", dibuja(foto(g), 2))
    for z, n in enumerate(NOMBRES):
        for c, t in ((0, "blanco"), (1, "color")):
            im = dibuja(plano(z, c))
            pon("%s_%s" % (n, t), im)
            pon("%s_%s_peq" % (n, t), im.resize((im.width * 7 // 10, im.height * 7 // 10), Image.LANCZOS))
    pon("isla_del_tesoro", dibuja(isla_del_tesoro(), 2))
    pon("pirata", tira([figura(a, 3, 24) for a in de_una_tabla(0x93AE)], fondo=7))
    pon("pirata_cae", tira([figura(F.w(0x967F + 2 * k), 3, 24) for k in range(8)], fondo=7))
    pon("enemigo_1", tira([figura(a, 3, 24) for a in de_una_tabla(0xB410)], fondo=7))
    pon("enemigo_2", tira([figura(a, 3, 24) for a in de_una_tabla(0xB430)], fondo=7))
    ob = [(F.w(0xA687 + 4 * k), F.M[0xA689 + 4 * k], F.M[0xA68A + 4 * k]) for k in range(9)]
    pon("objetos", tira([figura(*ob[k]) for k in (0, 1, 2, 3, 5, 6, 7, 8)], fondo=7))
    ba = [(F.w(0xABDE + 4 * k), F.M[0xABE0 + 4 * k], F.M[0xABE1 + 4 * k]) for k in range(12)]
    pon("armas_que_giran", tira([figura(*x) for x in ba], fondo=7))
    ca = [(F.w(0x922C + 4 * k), F.M[0x922F + 4 * k], F.M[0x922E + 4 * k]) for k in range(7)]
    pon("bala_de_canion", tira([figura(*x) for x in ca], fondo=7))


if __name__ == "__main__":
    main(sys.argv[1])
