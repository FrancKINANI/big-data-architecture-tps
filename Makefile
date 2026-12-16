SHELL := /bin/bash
LOCAL_UID := $(shell id -u)
LOCAL_GID := $(shell id -g)
export LOCAL_UID
export LOCAL_GID

HADOOP_COMPOSE := docker compose -f environnements/hadoop/docker-compose.yml
TP04_COMPOSE   := docker compose -f environnements/tp04-mongodb/docker-compose.yml
TP05_COMPOSE   := docker compose -f environnements/tp05-redis/docker-compose.yml

.DEFAULT_GOAL := help
.PHONY: help \
        hadoop-up hadoop-shell hadoop-status hadoop-logs hadoop-down hadoop-reset \
        tp04-up tp04-shell tp04-ping tp04-status tp04-logs tp04-down tp04-reset tp04-rendu \
        tp05-up tp05-shell tp05-cli tp05-status tp05-logs tp05-down tp05-reset tp05-rendu

help:
	@echo "Commandes du dépôt :"
	@echo
	@echo "  Hadoop (TP01–TP03)"
	@echo "    make hadoop-up       démarre HDFS + YARN (http://localhost:9870, :8088)"
	@echo "    make hadoop-shell    shell dans le conteneur (~ = racine du dépôt)"
	@echo "    make hadoop-status   état du conteneur + jps"
	@echo "    make hadoop-logs     journaux du conteneur"
	@echo "    make hadoop-down     arrête HDFS/YARN et le conteneur"
	@echo "    make hadoop-reset    supprime aussi les données HDFS (.data/hadoop)"
	@echo
	@echo "  MongoDB (TP04)"
	@echo "    make tp04-up         démarre MongoDB sur 127.0.0.1:27017"
	@echo "    make tp04-shell      shell dans le conteneur (~ = racine du dépôt)"
	@echo "    make tp04-ping       test de connexion (ok: 1)"
	@echo "    make tp04-status     état du conteneur"
	@echo "    make tp04-logs       journaux MongoDB"
	@echo "    make tp04-down       arrête le conteneur"
	@echo "    make tp04-reset      supprime aussi les données (.data/mongo)"
	@echo "    make tp04-rendu      crée rendu_tp04.zip"
	@echo
	@echo "  Redis (TP05)"
	@echo "    make tp05-up         démarre Redis sur 127.0.0.1:6379"
	@echo "    make tp05-cli        client redis-cli interactif"
	@echo "    make tp05-shell      shell bash dans le conteneur"
	@echo "    make tp05-status     état du conteneur + PING"
	@echo "    make tp05-logs       journaux Redis"
	@echo "    make tp05-down       arrête le conteneur"
	@echo "    make tp05-reset      supprime aussi les données (.data/redis)"
	@echo "    make tp05-rendu      crée rendu_tp05.zip"
	@echo
	@echo "  Navigation : voir README.md et tps/README.md"

# ---------------------------------------------------------------------------
# Hadoop (TP01 à TP03)
# ---------------------------------------------------------------------------

## Démarre Hadoop (HDFS + YARN) dans le conteneur
hadoop-up:
	mkdir -p .data/hadoop
	$(HADOOP_COMPOSE) up -d --build --wait
	@echo
	@echo "HDFS  : http://localhost:9870"
	@echo "YARN  : http://localhost:8088"
	@echo "Shell : make hadoop-shell"

## Ouvre un shell dans le conteneur Hadoop (~ = racine du dépôt)
hadoop-shell:
	$(HADOOP_COMPOSE) exec hadoop bash

## État du conteneur et des démons Hadoop
hadoop-status:
	$(HADOOP_COMPOSE) ps
	@$(HADOOP_COMPOSE) exec -T hadoop jps || true

## Journaux du conteneur Hadoop
hadoop-logs:
	$(HADOOP_COMPOSE) logs -f hadoop

## Arrête proprement HDFS/YARN puis le conteneur (données conservées)
hadoop-down:
	-$(HADOOP_COMPOSE) exec -T hadoop bash -lc 'stop-yarn.sh; stop-dfs.sh'
	$(HADOOP_COMPOSE) down

## Supprime le conteneur ET les données HDFS/Hadoop (irréversible)
hadoop-reset:
	-$(HADOOP_COMPOSE) exec -T hadoop bash -lc 'stop-yarn.sh; stop-dfs.sh'
	$(HADOOP_COMPOSE) down
	rm -rf .data/hadoop
	@echo "Données Hadoop supprimées."

# ---------------------------------------------------------------------------
# MongoDB (TP04)
# ---------------------------------------------------------------------------

## Démarre MongoDB (construit l'image au premier lancement)
tp04-up:
	mkdir -p .data/mongo
	$(TP04_COMPOSE) up -d --build --wait
	@echo
	@echo "MongoDB écoute sur mongodb://127.0.0.1:27017"
	@echo "Entrer dans le conteneur : make tp04-shell"

## Ouvre un shell dans le conteneur MongoDB (~ = racine du dépôt)
tp04-shell:
	$(TP04_COMPOSE) exec mongo bash

## Test de connexion MongoDB (doit afficher ok: 1)
tp04-ping:
	$(TP04_COMPOSE) exec -T mongo mongosh --quiet --eval 'db.runCommand({ ping: 1 })'

## État du conteneur MongoDB
tp04-status:
	$(TP04_COMPOSE) ps

## Journaux MongoDB
tp04-logs:
	$(TP04_COMPOSE) logs -f mongo

## Arrête MongoDB (les données restent dans .data/mongo)
tp04-down:
	$(TP04_COMPOSE) down

## Arrête et supprime les données MongoDB (irréversible)
tp04-reset:
	$(TP04_COMPOSE) down
	rm -rf .data/mongo
	@echo "Données MongoDB supprimées."

## Crée rendu_tp04.zip avec le script et les réponses (à déposer sur Classroom)
tp04-rendu:
	@test -s tps/tp04-mongodb/reponses_tp04.txt || (echo "reponses_tp04.txt manquant"; exit 1)
	rm -f rendu_tp04.zip
	python3 -m zipfile -c rendu_tp04.zip \
		tps/tp04-mongodb/tsv_vers_json.py \
		tps/tp04-mongodb/reponses_tp04.txt
	@echo "Archive prête : rendu_tp04.zip"

# ---------------------------------------------------------------------------
# Redis (TP05)
# ---------------------------------------------------------------------------

## Démarre Redis sur 127.0.0.1:6379 (données dans .data/redis)
tp05-up:
	mkdir -p .data/redis
	$(TP05_COMPOSE) up -d --wait
	@echo
	@echo "Redis écoute sur 127.0.0.1:6379"
	@echo "Client : make tp05-cli"
	@echo "Shell  : make tp05-shell"

## Ouvre redis-cli sur le serveur (127.0.0.1:6379)
tp05-cli:
	$(TP05_COMPOSE) exec redis redis-cli

## Ouvre un shell bash dans le conteneur Redis
tp05-shell:
	$(TP05_COMPOSE) exec redis bash

## État du conteneur Redis et test PING
tp05-status:
	$(TP05_COMPOSE) ps
	@$(TP05_COMPOSE) exec -T redis redis-cli PING || true

## Journaux Redis
tp05-logs:
	$(TP05_COMPOSE) logs -f redis

## Arrête Redis (les données restent dans .data/redis)
tp05-down:
	$(TP05_COMPOSE) down

## Arrête et supprime les données Redis (irréversible)
tp05-reset:
	$(TP05_COMPOSE) down
	rm -rf .data/redis
	@echo "Données Redis supprimées."

## Crée rendu_tp05.zip avec les réponses et le script
tp05-rendu:
	@test -s tps/tp05-redis/reponses_tp05.txt || (echo "reponses_tp05.txt manquant"; exit 1)
	rm -f rendu_tp05.zip
	python3 -m zipfile -c rendu_tp05.zip \
		tps/tp05-redis/executer_tp05.sh \
		tps/tp05-redis/reponses_tp05.txt
	@echo "Archive prête : rendu_tp05.zip"
