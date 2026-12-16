# Travaux pratiques

Un dossier par TP, nommé `tpXX-sujet-court`. Chaque dossier contient son
`README.md`, ses scripts et, quand il existe, son livrable
`reponses_tpXX.txt`.

| TP | Sujet | Environnement | Dossier | Livrable |
|---|---|---|---|---|
| TP01 | Analyse NASA avec HDFS, MapReduce et YARN | `make hadoop-*` | [`tp01-hadoop/`](tp01-hadoop/) | — |
| TP02 | Analyse des journaux NASA avec Hadoop Streaming | `make hadoop-*` | [`tp02-hadoop-streaming/`](tp02-hadoop-streaming/) | scripts mapper/reducer |
| TP03 | Blocs et réplication HDFS | `make hadoop-*` | [`tp03-hdfs/`](tp03-hdfs/) | — |
| TP04 | Interroger le trafic NASA avec MongoDB | `make tp04-*` | [`tp04-mongodb/`](tp04-mongodb/) | `reponses_tp04.txt` |
| TP05 | Redis et choix d'un modèle NoSQL | `make tp05-*` | [`tp05-redis/`](tp05-redis/) | `reponses_tp05.txt` |

Les énoncés PDF sont dans [`sujets/`](sujets/).

## Conventions pour les prochains TP

- Créer `tps/tpXX-sujet-court/` avec un `README.md` (objectif, démarrage,
  contenu du dossier).
- Placer l'énoncé dans `tps/sujets/`.
- Nommer le livrable `reponses_tpXX.txt`.
- Si un nouvel environnement est nécessaire, créer
  `environnements/tpXX-sujet/` avec son `docker-compose.yml`, son `Dockerfile`
  et ses cibles `make tpXX-*` dans le `Makefile` racine.
- Ne jamais versionner les données locales ni les états de bases : ils sont
  dans `.data/` (déjà ignoré par Git).
