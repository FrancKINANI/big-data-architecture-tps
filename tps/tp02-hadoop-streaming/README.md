# TP02 — Analyse des journaux NASA avec Hadoop Streaming

Énoncé : [`../sujets/tp02-analyse-journaux-nasa-ismagi-1795528825-hn.pdf`](../sujets/tp02-analyse-journaux-nasa-ismagi-1795528825-hn.pdf).

Environnement : Hadoop pseudo-distribué (`make hadoop-up`, puis
`make hadoop-shell`). Détails dans [`environnements/README.md`](../../environnements/README.md).

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `mapper_jour.py` | mapper Python : extrait la date `JJ/Mois/AAAA` de chaque ligne et émet `date\t1` |
| `reducer_somme.py` | reducer Python : somme les `1` par date et émet `date\ttotal` |

## Utilisation

Dans `make hadoop-shell`, les scripts sont dans
`~/tps/tp02-hadoop-streaming/` :

```bash
hdfs dfs -mkdir -p /user/$USER/tp_nasa/input
hdfs dfs -put ~/tp_nasa/NASA_access_log_Jul95 /user/$USER/tp_nasa/input/
hdfs dfs -rm -r -f /user/$USER/tp_nasa/tp02/par_jour

hadoop jar $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar \
  -files ~/tps/tp02-hadoop-streaming/mapper_jour.py,~/tps/tp02-hadoop-streaming/reducer_somme.py \
  -mapper "python3 mapper_jour.py" \
  -reducer "python3 reducer_somme.py" \
  -input /user/$USER/tp_nasa/input/NASA_access_log_Jul95 \
  -output /user/$USER/tp_nasa/tp02/par_jour

hdfs dfs -cat /user/$USER/tp_nasa/tp02/par_jour/part-* | head
```

La sortie `par_jour` est réutilisée par le TP04 (exercice 9, via
`hdfs dfs -getmerge`). Voir aussi le chapitre
[`cours/08-hadoop-streaming.md`](../../cours/08-hadoop-streaming.md).
