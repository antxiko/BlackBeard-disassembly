#!/usr/bin/env python3
"""La musica y los efectos: se ejecuta el motor de sonido del juego (0x8008), se apunta lo que escribe en el PSG y se sintetiza a su ritmo: una vez por
interrupcion, 50 por segundo.

Uso: sonidos.py carpeta
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P  # noqa: E402

HZ = 50
MUSICA = [(0, 0x8BF5), (1, 0x8CEA), (2, 0x8D03)]
EFECTOS = {"disparo": 0, "suelo_que_cede": 1, "golpe": 2, "coge_una_vida": 3, "coge_algo": 4, "canionazo": 5, "pasarela_rota": 6, "abre_un_cofre": 7}
FICHAS, INI, FIN, TOCA, PON = 0x8951, 0x8944, 0x89F2, 0x8473, 0x8454


def musica(tope=50 * 900):
    """([escrituras de cada paso], por cual vuelve a empezar)"""
    g = P.menu()
    g.z.iff, g.z.sp = 0, 0xFDE8
    for v in range(3):
        g.llama(PON, a=v, de=0)
    for v, a in MUSICA:
        g.llama(PON, a=v, de=a)
    g.al_psg()
    out, vistos = [], {}
    for k in range(tope):
        # el tono del ruido va a la deriva: no cuenta para saber si se repite
        e = bytes(g.mem[INI + 2:INI + 8]) and bytes(g.mem[FICHAS:0x89DB]) + bytes(g.mem[0x89E9:FIN])
        if e in vistos:
            return out, vistos[e]
        vistos[e] = k
        g.llama(TOCA)
        out.append([(r, v) for _t, r, v in g.al_psg() if r < 14])
    raise RuntimeError("no se repite")


def efecto(n):
    g = P.partida()
    g.z.iff = 0
    g.al_psg()
    g.llama(0xA40C, hl=g.w(0xA444 + 2 * n))
    return [(r, v) for _t, r, v in g.al_psg() if r < 14]


def main(d):
    import numpy as np
    from psg_sintesis import MUESTREO, a_mp3, desarrolla, sintetiza
    os.makedirs(d, exist_ok=True)

    def pon(n, cu, v):
        todo, fundido = desarrolla(cu, v, hz=HZ, fundido=4.0)
        w = sintetiza(todo, hz=HZ, psg0={7: 0xB8})
        if len(w) < MUESTREO:
            w = np.concatenate([w, np.zeros(MUESTREO - len(w), np.int16)])
        a_mp3(w, os.path.join(d, n + ".mp3"), fundido, hz=HZ)
        print("%-18s %6.2f s, vuelve a %s, maximo %d" % (n, len(cu) / HZ, v, abs(w).max()))
    pon("musica", *musica())
    for n, k in EFECTOS.items():
        e = efecto(k)
        r = dict(e)
        per = (r.get(11, 0) | r.get(12, 0) << 8) * 256 / 1789772.5
        pon(n, [e] + [[]] * max(15, min(250, int(per * HZ * 1.2))), None)


if __name__ == "__main__":
    main(sys.argv[1])
