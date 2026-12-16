import json
import sys
from datetime import datetime
from pathlib import Path

source, sortie = map(Path, sys.argv[1:])
documents = {}
for numero, ligne in enumerate(source.read_text().splitlines(), 1):
    try:
        date_nasa, valeur = ligne.split("\t")
        jour = datetime.strptime(date_nasa, "%d/%b/%Y").date().isoformat()
        requetes = int(valeur)
        if requetes < 0 or jour in documents:
            raise ValueError("jour répété ou compteur négatif")
    except ValueError as erreur:
        raise SystemExit(f"Ligne {numero} : {erreur}") from erreur
    documents[jour] = {"_id": jour, "jour": jour, "requetes": requetes}

if not documents:
    raise SystemExit("Le fichier source est vide.")
contenu = "".join(json.dumps(d) + "\n" for d in documents.values())
sortie.write_text(contenu, encoding="utf-8")
print(f"{len(documents)} documents générés")
print(f"Total : {sum(d['requetes'] for d in documents.values())}")
