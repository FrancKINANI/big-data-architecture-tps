#!/usr/bin/env python3
import re
import sys

sys.stdin.reconfigure(errors="replace")

motif = re.compile(
    r'\[([0-9]{2}/[A-Za-z]{3}/[0-9]{4}):'
    r'([01][0-9]|2[0-3]):'
)

for ligne in sys.stdin:
    resultat = motif.search(ligne)
    if resultat:
        cle = resultat.group(1)
        print(f"{cle}\t1")
