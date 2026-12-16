# TP01 — Analyse NASA avec HDFS, MapReduce et YARN

Énoncé : [`../sujets/tp01-analyse-nasa-hdfs-mapreduce-yarn-ismagi-1794925537-eq.pdf`](../sujets/tp01-analyse-nasa-hdfs-mapreduce-yarn-ismagi-1794925537-eq.pdf).

Environnement : Hadoop pseudo-distribué (`make hadoop-up`, puis
`make hadoop-shell`). Détails dans [`environnements/README.md`](../../environnements/README.md).

## Déroulé

Dans `make hadoop-shell` :

```bash
jps
hdfs dfs -mkdir -p /user/$USER/tp_nasa/input
hdfs dfs -put ~/tp_nasa/NASA_access_log_Jul95 /user/$USER/tp_nasa/input/
hdfs dfs -ls -h /user/$USER/tp_nasa/input
hdfs fsck /user/$USER/tp_nasa/input/NASA_access_log_Jul95 -files -blocks -locations
```

Puis WordCount MapReduce, observation HDFS/YARN (web UI : 9870 et 8088) et
commandes du sujet. Les données NASA sont dans `~/tp_nasa/` (non versionnées).

## Contenu du dossier

Ce TP ne produit pas de fichier livrable versionné ici : les résultats sont
dans HDFS (`.data/hadoop/`) et les captures de séance dans
[`screenshots/`](../../screenshots/).
