#!/usr/bin/env python3
import sys

sys.stdin.reconfigure(errors="replace")

cle_courante = None
total = 0

for ligne in sys.stdin:
    cle, valeur = ligne.rstrip("\n").split("\t", 1)
    if cle != cle_courante:
        if cle_courante is not None:
            print(f"{cle_courante}\t{total}")
        cle_courante = cle
        total = 0
    total += int(valeur)

if cle_courante is not None:
    print(f"{cle_courante}\t{total}")
