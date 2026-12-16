# TP03 — Blocs et réplication HDFS

Énoncé : [`../sujets/tp03-blocs-et-replication-hdfs-ismagi-1796134251-lo.pdf`](../sujets/tp03-blocs-et-replication-hdfs-ismagi-1796134251-lo.pdf).

Environnement : Hadoop pseudo-distribué (`make hadoop-up`, puis
`make hadoop-shell`). Détails dans [`environnements/README.md`](../../environnements/README.md).

## Déroulé

Dans `make hadoop-shell` :

```bash
jps
hdfs dfs -ls -h /user/$USER/tp_nasa/input
hdfs fsck /user/$USER/tp_nasa/input/NASA_access_log_Jul95 -files -blocks -locations
hdfs dfs -stat '%n | %b | %o | %r' /user/$USER/tp_nasa/input/NASA_access_log_Jul95
```

Puis les manipulations de blocs/réplication demandées par le sujet. Voir aussi
[`cours/03-hdfs.md`](../../cours/03-hdfs.md) et
[`cours/04-hdfs-composants.md`](../../cours/04-hdfs-composants.md).

## Contenu du dossier

Ce TP ne produit pas de fichier livrable versionné ici : les manipulations
portent sur HDFS (`.data/hadoop/`).
