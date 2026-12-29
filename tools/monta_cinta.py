#!/usr/bin/env python3
"""La cinta (TSX), en las dos direcciones.

  prepara   de los bloques a los binarios que se desensamblan, cada uno en la direccion donde carga y se ejecuta:
              topo.raw      0x9470  la presentacion de Topo Soft
              cargador.raw  0xD6D8  lee los cuatro bloques y salta al juego
              ranuras.raw   0xC350  busca la RAM; una parte se copia a 0xAFC8
              pantalla.raw  0x9C40  la pantalla de carga y lo que la pinta
              bajo.raw      0x2328
              medio.raw     0x55F0
              juego.raw     0x8400  el programa, con entrada en 0x92AC
  monta     de lo ensamblado (work/monta/*.bin) y src/cinta.json a la cinta entera, y mira que su sha256 es el de la original
"""
import hashlib
import json
import os
import struct
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
W = os.path.join(RAIZ, "work")
SHA = "f926443f84d95f0d4923c998227fd231c84a4791a2f30de23fad0df1c97bcb37"
NOMBRES = {4: b"\xEA" * 10 + b"TOPO  ", 6: b"\xD0" * 10 + b"LOGOTO", 8: b"\xEA" * 10 + b"BLACK ", 10: b"\xD0" * 10 + b"LOAD  ", 12: b"\xD0" * 10 + b"TEST  "}
BINS = {7: ("topo", struct.pack("<HHH", 0x9470, 0xA50D, 0x9470)), 11: ("cargador", struct.pack("<HHH", 0xD6D8, 0xD81C, 0xD6D8)), 13: ("ranuras", struct.pack("<HHH", 0xC350, 0xC44C, 0xC350))}
BASIC = {5: "autoejecutable.bas", 9: "carga.bas"}
BLOQUES = {14: "pantalla", 15: "bajo", 16: "medio", 17: "juego"}


def lee(*r):
    with open(os.path.join(*r), "rb") as f:
        return f.read()


def bloques():
    """{numero de bloque del TSX: datos}, los que llevan"""
    return {n: lee(W, "cinta", "block%02d.raw" % n) for n in range(4, 18)}


def cierra(marca, d):
    """Un bloque como los del Spectrum: la marca, los datos y el XOR de todo."""
    x = marca
    for v in d:
        x ^= v
    return bytes([marca]) + d + bytes([x])


def prepara():
    b, sale = bloques(), {}
    for n, x in NOMBRES.items():
        assert b[n] == x, n
    for n, (m, cab) in BINS.items():
        assert b[n][:6] == cab, m
        sale[m] = b[n][6:]
    for n, m in BLOQUES.items():
        assert b[n] == cierra(0xFF, b[n][1:-1]), n
        sale[m] = b[n][1:-1]
    for m, d in sale.items():
        with open(os.path.join(W, m + ".raw"), "wb") as f:
            f.write(d)


def monta(d):
    def r(m):
        return lee(d, m + ".bin")
    datos = dict(NOMBRES)
    datos.update({n: cab + r(m) for n, (m, cab) in BINS.items()})
    for n, f in BASIC.items():
        with open(os.path.join(RAIZ, "src", f), encoding="ascii") as h:
            datos[n] = (h.read().rstrip("\n").replace("\n", "\r\n").encode("ascii") + b"\r\n").ljust(256, b"\x1A")
    datos.update({n: cierra(0xFF, r(m)) for n, m in BLOQUES.items()})
    with open(os.path.join(RAIZ, "src", "cinta.json"), encoding="utf-8") as f:
        man = json.load(f)
    out = bytearray(b"ZXTape!\x1a" + bytes(man["version"]))
    for n, b in enumerate(man["blocks"]):
        head, pay = bytes.fromhex(b["head"]), datos.get(n, b"")
        out.append(b["id"])
        if b["id"] == 0x4B:
            out += struct.pack("<I", len(head) + len(pay))
        elif b["id"] == 0x10:
            head += struct.pack("<H", len(pay))
        out += head + pay
    return bytes(out)


def main():
    if sys.argv[1] == "prepara":
        prepara()
        return 0
    t = monta(sys.argv[2])
    h = hashlib.sha256(t).hexdigest()
    print("  la cinta: %d bytes  %s  %s" % (len(t), h, "IDENTICA a la original" if h == SHA else "DISTINTA"))
    return h != SHA


if __name__ == "__main__":
    sys.exit(main())
