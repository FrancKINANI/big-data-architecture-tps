# TP04 — MongoDB dans Docker

Environnement prêt pour le TP04 : image officielle **MongoDB 8.0**
(`mongo:8.0`) + **Python 3** pour `tsv_vers_json.py`. `mongod`, `mongosh` et
`mongoimport` sont fournis par l'image.

## Démarrage

Depuis la racine du dépôt :

```bash
make tp04-up       # construit l'image et démarre MongoDB
make tp04-ping     # doit afficher { ok: 1 }
make tp04-shell    # shell dans le conteneur, dossier /travail
```

Le dossier du dépôt est monté dans `/travail`, et `~` pointe vers `/travail`
dans le conteneur. Le dossier de ce TP est donc `~/tps/tp04-mongodb`.

## Différences avec les commandes du PDF

| PDF | Ici |
|---|---|
| `mkdir -p ~/tp04_mongodb` | déjà créé : `~/tps/tp04-mongodb` |
| `sudo systemctl start mongod` | inutile, MongoDB démarre avec le conteneur |
| `mongosh "mongodb://127.0.0.1:27017"` | identique, depuis `make tp04-shell` |
| `mongoimport ... / chemin local` | identique, depuis `make tp04-shell` |

`~/tps/tp04-mongodb/trafic.tsv` et `~/tps/tp04-mongodb/tsv_vers_json.py` sont
déjà présents (ce sont les fichiers de départ donnés dans le PDF).

## Déroulé du TP

Dans `make tp04-shell` :

```bash
cd ~/tps/tp04-mongodb

# Exercice 1
python3 --version
mongosh --version
mongoimport --version
mongosh "mongodb://127.0.0.1:27017" --quiet \
  --eval 'db.runCommand({ ping: 1 })'

# Exercice 4
LC_ALL=C python3 tsv_vers_json.py trafic.tsv trafic.jsonl
head -n 1 trafic.jsonl
wc -l trafic.jsonl

mongoimport --uri mongodb://127.0.0.1:27017/ismagi_tp04 \
  --collection trafic_exercice --file trafic.jsonl \
  --mode upsert --stopOnError

mongosh "mongodb://127.0.0.1:27017/ismagi_tp04"
```

Puis les exercices 5 à 8 dans `mongosh` (requêtes, `explain`, agrégation), comme
dans le PDF. L'exercice 9 (sortie Hadoop du TP02) se fait dans l'environnement
Hadoop (`make hadoop-shell`).

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `reponses_tp04.txt` | réponses du TP04 (livrable) |
| `reponses_tp04_1.txt` | copie intermédiaire conservée |
| `tsv_vers_json.py` | conversion TSV → JSONL |
| `trafic.tsv`, `trafic.jsonl` | données d'exercice (6 lignes) |
| `trafic_hdfs.tsv`, `trafic_hdfs.jsonl` | résultat HDFS du TP02 |
| `tp04.zip` | archive de rendu déjà générée |

## Commandes utiles

```bash
make tp04-status   # état du conteneur
make tp04-logs     # journaux MongoDB
make tp04-down     # arrête (les données restent dans .data/mongo)
make tp04-reset    # supprime le conteneur ET les données MongoDB
make tp04-rendu    # recrée rendu_tp04.zip à la racine
```

Les données MongoDB sont conservées dans `.data/mongo/` entre les démarrages.
