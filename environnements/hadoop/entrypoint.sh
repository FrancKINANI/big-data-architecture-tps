#!/usr/bin/env bash
set -euo pipefail

DATA=/home/ubuntu/.data/hadoop
mkdir -p "$DATA"/{tmp,namenode,datanode,yarn/local,yarn/log,logs,pids}

# Serveur SSH local : nécessaire aux scripts start-dfs.sh / start-yarn.sh.
sudo mkdir -p /run/sshd
sudo chmod 0755 /run/sshd
sudo /usr/sbin/sshd

# Formatage du NameNode uniquement au premier démarrage.
if [ ! -f "$DATA/namenode/current/VERSION" ]; then
    echo ">>> Premier démarrage : formatage du NameNode"
    hdfs namenode -format -nonInteractive
fi

# Démarrage automatique des démons (AUTO_START_HADOOP=0 pour le désactiver).
if [ "${AUTO_START_HADOOP:-1}" = "1" ]; then
    echo ">>> Démarrage HDFS"
    start-dfs.sh
    echo ">>> Démarrage YARN"
    start-yarn.sh
fi

exec "$@"
