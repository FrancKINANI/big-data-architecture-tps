# Big Data et bases de données NoSQL — TP et cours

Dépôt des travaux pratiques et du cours complet : journaux HTTP de la NASA,
HDFS, MapReduce, YARN, Hadoop Streaming, MongoDB et cache Redis. Chaque TP est
isolé dans son dossier, avec son énoncé, ses scripts, son environnement Docker
et son livrable.

## TP réalisés

| TP | Sujet | Dossier | Environnement | Livrable |
|---|---|---|---|---|
| TP01 | Analyse NASA avec HDFS, MapReduce et YARN | [`tps/tp01-hadoop/`](tps/tp01-hadoop/) | `make hadoop-*` | — |
| TP02 | Analyse des journaux NASA avec Hadoop Streaming | [`tps/tp02-hadoop-streaming/`](tps/tp02-hadoop-streaming/) | `make hadoop-*` | scripts mapper/reducer |
| TP03 | Blocs et réplication HDFS | [`tps/tp03-hdfs/`](tps/tp03-hdfs/) | `make hadoop-*` | — |
| TP04 | Interroger le trafic NASA avec MongoDB | [`tps/tp04-mongodb/`](tps/tp04-mongodb/) | `make tp04-*` | [`reponses_tp04.txt`](tps/tp04-mongodb/reponses_tp04.txt) |
| TP05 | Redis et choix d'un modèle NoSQL | [`tps/tp05-redis/`](tps/tp05-redis/) | `make tp05-*` | [`reponses_tp05.txt`](tps/tp05-redis/reponses_tp05.txt) |

- Index détaillé et conventions pour les prochains TP : [`tps/README.md`](tps/README.md).
- Énoncés PDF : [`tps/sujets/`](tps/sujets/).
- Environnements Docker et dépannage : [`environnements/README.md`](environnements/README.md).

## Démarrage rapide

Tout se pilote depuis la racine du dépôt, sans rien installer :

```bash
make help          # liste toutes les commandes
make hadoop-up     # TP01–TP03 : HDFS/YARN (http://localhost:9870, :8088)
make hadoop-shell  # shell Hadoop (~ = racine du dépôt)
make tp04-up       # TP04 : MongoDB sur 127.0.0.1:27017
make tp04-shell    # shell MongoDB (~ = racine du dépôt)
make tp05-up       # TP05 : Redis sur 127.0.0.1:6379
make tp05-cli      # client redis-cli
```

Chaque environnement a ses cibles `*-up`, `*-shell`, `*-status`, `*-logs`,
`*-down`, `*-reset`. Les données persistent dans `.data/` (ignoré par Git).

## Organisation du dépôt

```
README.md                 ce sommaire
Makefile                  commandes communes (make help)
tps/                      un dossier par TP
  README.md               index des TP et conventions
  sujets/                 énoncés PDF
  tp01-hadoop/            TP01 : HDFS, MapReduce, YARN
  tp02-hadoop-streaming/  TP02 : scripts Hadoop Streaming
  tp03-hdfs/              TP03 : blocs et réplication HDFS
  tp04-mongodb/           TP04 : scripts, données d'exercice, réponses
  tp05-redis/             TP05 : script d'exécution, réponses
environnements/           Docker par environnement
  README.md               documentation des environnements
  hadoop/                 compose + Dockerfile + conf Hadoop
  tp04-mongodb/           compose + Dockerfile MongoDB
  tp05-redis/             compose Redis
cours/                    le cours découpé en chapitres
schemas/                  les schémas PNG et SVG
screenshots/              captures de séance
tp_nasa/                  données NASA locales (non versionnées)
```

## Cours

Cours complet en deux parties.

- **Partie 1 (chapitres 01–13)** : les concepts, à travers Hadoop, tels qu'ils
  ont été pratiqués dans les TP. C'est la base : blocs, réplication, shuffle,
  clé/valeur, tolérance aux pannes.
- **Partie 2 (chapitres 14–22)** : ce qui se fait réellement en production
  aujourd'hui — Spark, Parquet et stockage objet, lakehouse (Iceberg/Delta),
  entrepôts cloud, Airflow/dbt, Kafka et Flink, architecture et gouvernance.

Chaque chapitre est autonome mais suit l'ordre du parcours.

[![Pipeline Hadoop : NASA, HDFS, MapReduce, YARN et MongoDB](schemas/pipeline-hadoop.png)](schemas/pipeline-hadoop.svg)

### Partie 1 — Concepts et pratique avec Hadoop

| # | Chapitre | Contenu | TP |
|---|---|---|---|
| 01 | [Introduction : le fil rouge](cours/01-introduction.md) | chaîne complète, rôles de HDFS, MapReduce, YARN et MongoDB | tous |
| 02 | [Big Data et environnement](cours/02-big-data-environnement.md) | caractéristiques du Big Data, distribution, Docker, commandes `make` | tous |
| 03 | [HDFS : stockage distribué](cours/03-hdfs.md) | blocs, réplication, commandes, TP01 et TP03 | TP01, TP03 |
| 04 | [HDFS : composants internes](cours/04-hdfs-composants.md) | NameNode, DataNode, SecondaryNameNode, fsimage/edits, pipeline, HA, fédération | TP01, TP03 |
| 05 | [MapReduce : le calcul distribué](cours/05-mapreduce.md) | modèle clé/valeur, WordCount, shuffle, compteurs, sorties | TP01 |
| 06 | [MapReduce : composants internes](cours/06-mapreduce-composants.md) | InputFormat, splits, Combiner, Partitioner, shuffle détaillé, tolérance aux pannes | TP01, TP02 |
| 07 | [YARN : l'orchestration](cours/07-yarn.md) | ResourceManager, NodeManager, ApplicationMaster, conteneurs, schedulers, HA | TP01 |
| 08 | [Hadoop Streaming](cours/08-hadoop-streaming.md) | Mapper/Reducer Python, contrat stdin/stdout, cinq analyses du TP02 | TP02 |
| 09 | [MongoDB et NoSQL](cours/09-mongodb.md) | documents, JSONL, import, CRUD, index, agrégation | TP04 |
| 10 | [La chaîne complète TP02 → TP04](cours/10-chaine-complete.md) | `getmerge`, conversion Python, import, validation croisée | TP02, TP04 |
| 11 | [Synthèse et mémo](cours/11-synthese-memo.md) | qui fait quoi, commandes essentielles | tous |
| 12 | [Glossaire](cours/12-glossaire.md) | définitions Hadoop, HDFS, MapReduce, YARN, MongoDB | tous |
| 13 | [Questions de révision](cours/13-questions-revision.md) | questions corrigées et points à retenir | tous |

### Partie 2 — Les solutions modernes

| # | Chapitre | Contenu |
|---|---|---|
| 14 | [De Hadoop à la stack moderne](cours/14-de-hadoop-au-modern.md) | ce qui a changé, cinq douleurs de Hadoop, **tableau de correspondance** outil par outil |
| 15 | [Spark : le successeur de MapReduce](cours/15-spark.md) | driver/executors, DAG, lazy, shuffle, AQE, le TP02 en PySpark |
| 16 | [Stockage objet et formats colonnes](cours/16-stockage-et-parquet.md) | S3, Parquet, partitionnement — **mesures réelles** sur le jeu NASA (205 Mo → 5,6 Mo, 22 ms) |
| 17 | [Lakehouse : Iceberg, Delta, Hudi](cours/17-lakehouse.md) | ACID sur un lac, snapshots, `MERGE`, time travel, `OPTIMIZE` |
| 18 | [Entrepôts cloud et moteurs](cours/18-entrepots-cloud.md) | BigQuery, Snowflake, Databricks, Trino, DuckDB ; facturation au scan vs au calcul ; ELT |
| 19 | [Orchestration et qualité](cours/19-orchestration.md) | Airflow, Dagster, dbt, idempotence, tests de données |
| 20 | [Streaming : Kafka, Spark, Flink](cours/20-streaming.md) | partitions et offsets, watermark, exactly-once, CDC |
| 21 | [Architecture de production](cours/21-architecture-production.md) | couches, gouvernance, RGPD, FinOps, SLO, migration d'un cluster Hadoop |
| 22 | [Choisir et continuer](cours/22-choisir-et-continuer.md) | arbre de décision, parcours d'apprentissage, glossaire moderne, révisions |

## Comment utiliser ce cours

- Lire la **partie 1 dans l'ordre** : elle construit les concepts sur un cas
  réel et vérifiable.
- Puis la **partie 2**, qui reprend le même jeu de données à chaque chapitre :
  la comparaison avec les TP est directe (mêmes chiffres attendus).
- Chaque chapitre commence par un rappel et se termine par « À retenir ».
- Les commandes de la partie 1 sont celles réellement utilisées dans
  l'environnement Docker du projet (Hadoop 3.5.0, MongoDB 8.0, Redis 8.8) ;
  celles de la partie 2 sont des exemples de production, exécutables hors du
  projet.
- Les schémas sont dans [`schemas/`](schemas/) ; chaque image du cours est
  cliquable vers sa version SVG.

## Environnements des TP

| Conteneur | Contenu | Commandes |
|---|---|---|
| `tp-hadoop` | HDFS, YARN, MapReduce, Python 3 | `make hadoop-up`, `make hadoop-shell` |
| `tp04-mongo` | MongoDB 8.0, `mongosh`, `mongoimport` | `make tp04-up`, `make tp04-shell` |
| `tp05-redis` | Redis 8.8, `redis-cli` | `make tp05-up`, `make tp05-cli` |

Interfaces : NameNode <http://localhost:9870>, ResourceManager
<http://localhost:8088>, MongoDB sur `mongodb://127.0.0.1:27017`, Redis sur
`redis://127.0.0.1:6379`.

## Source

Cours rédigé à partir des énoncés TP01–TP05 (Pr AISSA Mohamed Khalil, ISMAGI,
2026–2027), des scripts du projet et des réponses des TP04 et TP05. La partie 2
compare ces acquis aux outils utilisés en production aujourd'hui.
