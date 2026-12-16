# Environnements Docker des TP

Chaque environnement est autonome : son `docker-compose.yml`, son `Dockerfile`
et sa configuration sont dans son dossier. Tous se pilotent depuis la racine du
dépôt avec `make` (voir `make help`). Aucune installation locale n'est requise.

| Dossier | TP | Image | Conteneur | Ports |
|---|---|---|---|---|
| `hadoop/` | TP01–TP03 | `apache/hadoop:3.5.0` + SSH/Python 3 | `tp-hadoop` | 9870, 9864, 8088, 8042 |
| `tp04-mongodb/` | TP04 | `mongo:8.0` + Python 3 | `tp04-mongo` | 27017 |
| `tp05-redis/` | TP05 | `redis:8.8` | `tp05-redis` | 6379 |

Le dépôt est monté comme dossier personnel dans les conteneurs :

| Environnement | Dossier monté | `~` dans le conteneur |
|---|---|---|
| Hadoop | racine du dépôt | `/home/ubuntu` |
| MongoDB | racine du dépôt | `/travail` |
| Redis | `.data/redis` uniquement | — (serveur) |

Les données persistantes sont dans `.data/` à la racine (ignoré par Git) :
`.data/hadoop/`, `.data/mongo/`, `.data/redis/`.

---

## Hadoop — TP01 à TP03

Environnement pseudo-distribué basé sur l'image officielle
**`apache/hadoop:3.5.0`** : HDFS, YARN, MapReduce, Hadoop Streaming et Python 3,
dans un seul conteneur.

### Ouvrir le conteneur et travailler

```bash
make hadoop-shell
```

Équivalent sans Make :

```bash
docker compose -f environnements/hadoop/docker-compose.yml exec hadoop bash
```

La racine du dépôt est montée dans `/home/ubuntu`, et `~` pointe vers cette
racine : les chemins `~/tp_nasa`, `~/tps/tp02-hadoop-streaming/...`, etc.
restent sur votre disque. Les données NASA non versionnées sont dans
`~/tp_nasa/`.

### Démarrage / arrêt

```bash
make hadoop-up      # démarre le conteneur
make hadoop-status  # état + jps
make hadoop-logs    # journaux
make hadoop-down    # arrête proprement HDFS/YARN puis le conteneur
make hadoop-reset   # supprime aussi les données HDFS
```

Hadoop est démarré **automatiquement** avec le conteneur. Dans le TP, l'étape
`start-dfs.sh` / `start-yarn.sh` est donc déjà faite ; vérifiez avec :

```bash
jps
```

Attendu : `NameNode`, `DataNode`, `SecondaryNameNode`, `ResourceManager`,
`NodeManager` (et `Jps`).

Pour redémarrer les services à la main si nécessaire :

```bash
stop-yarn.sh
stop-dfs.sh
start-dfs.sh
start-yarn.sh
```

### Interfaces web

| Service | URL |
|---|---|
| NameNode HDFS | http://localhost:9870 |
| ResourceManager YARN | http://localhost:8088 |
| DataNode | http://localhost:9864 |
| NodeManager | http://localhost:8042 |

Les liens de suivi de job affichés par Hadoop contiennent le nom `hadoop`
(ex. `http://hadoop:8088/proxy/...`). Depuis votre navigateur, remplacez
`hadoop` par `localhost`.

### Différences avec les commandes du PDF

| PDF | Ici |
|---|---|
| `start-dfs.sh` / `start-yarn.sh` | déjà exécutés au démarrage du conteneur |
| `$HADOOP_HOME` | `/opt/hadoop` (variable déjà définie) |
| `~/tp_nasa` | identique (`~` = racine du dépôt) |
| `sudo systemctl ...` | sans objet (pas de systemd dans le conteneur) |

Le JAR des exemples et celui de Streaming sont déjà présents :

```bash
ls $HADOOP_HOME/share/hadoop/mapreduce/hadoop-mapreduce-examples-*.jar
ls $HADOOP_HOME/share/hadoop/tools/lib/hadoop-streaming-*.jar
```

### Données NASA

Le journal du TP01 est téléchargé dans `~/tp_nasa/` (non versionné) :

```bash
ls -lh ~/tp_nasa/NASA_access_log_Jul95.gz
ls -lh ~/tp_nasa/NASA_access_log_Jul95
wc -l ~/tp_nasa/NASA_access_log_Jul95
```

### Persistance

- Fichiers locaux (`~/tp_nasa`, scripts, résultats) : sur votre disque, dans ce
  dépôt.
- HDFS (NameNode, DataNode, blocs) : dans `.data/hadoop/`, conservé entre les
  démarrages.
- `make hadoop-reset` supprime uniquement l'état Hadoop, pas vos fichiers.

---

## MongoDB — TP04

Image officielle `mongo:8.0` + Python 3. Voir `tps/tp04-mongodb/README.md` pour
le déroulé du TP.

```bash
make tp04-up       # démarre MongoDB sur 127.0.0.1:27017
make tp04-ping     # doit afficher { ok: 1 }
make tp04-shell    # shell dans le conteneur (~ = racine du dépôt)
make tp04-down     # arrête (données conservées dans .data/mongo)
make tp04-reset    # supprime conteneur et données
```

---

## Redis — TP05

Image officielle `redis:8.8`. Voir `tps/tp05-redis/README.md` pour le déroulé du
TP.

```bash
make tp05-up       # démarre Redis sur 127.0.0.1:6379
make tp05-cli      # client redis-cli interactif
make tp05-status   # état + PING
make tp05-down     # arrête (données conservées dans .data/redis)
make tp05-reset    # supprime conteneur et données
```

Les trois environnements peuvent tourner en même temps : leurs conteneurs,
ports et dossiers de données sont séparés.
