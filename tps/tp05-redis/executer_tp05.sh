#!/usr/bin/env bash
# Exécute les exercices 1 à 6 et 9 du TP05 contre le Redis du conteneur.
# Usage : bash tps/tp05-redis/executer_tp05.sh
set -u

RACINE="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
cd "$RACINE"
COMPOSE="environnements/tp05-redis/docker-compose.yml"
R="docker compose -f $COMPOSE exec -T redis redis-cli"
run() { echo "\$ $*"; "$@"; echo; }

echo "=== Exercice 1 — Préparer Redis ==="
run docker compose -f environnements/tp05-redis/docker-compose.yml exec -T redis redis-cli --version
run $R -h 127.0.0.1 -p 6379 PING

echo "=== Exercice 2 — Paire clé-valeur ==="
run $R SET tp05:cache:trafic:1995-07-01 1050
run $R GET tp05:cache:trafic:1995-07-01
run $R EXISTS tp05:cache:trafic:1995-07-01
run $R TYPE tp05:cache:trafic:1995-07-01
run $R TTL tp05:cache:trafic:1995-07-01
run $R GET tp05:cache:trafic:1995-07-02
run $R SET tp05:cache:trafic:1995-07-02 750
run $R SET tp05:cache:trafic:1995-07-02 760
run $R GET tp05:cache:trafic:1995-07-02
run $R DEL tp05:cache:trafic:1995-07-02
run $R GET tp05:cache:trafic:1995-07-02

echo "=== Exercice 3 — Expiration ==="
run $R SET tp05:ttl:demo 1050 EX 5
run $R GET tp05:ttl:demo
run $R TTL tp05:ttl:demo
sleep 6
run $R GET tp05:ttl:demo
run $R TTL tp05:ttl:demo

echo "=== Exercice 4 — EX et NX ==="
run $R SET tp05:ttl:reecriture 1050 EX 60
run $R TTL tp05:ttl:reecriture
run $R SET tp05:ttl:reecriture 1100
run $R GET tp05:ttl:reecriture
run $R TTL tp05:ttl:reecriture
run $R DEL tp05:ttl:condition
run $R SET tp05:ttl:condition 1050 NX EX 60
run $R SET tp05:ttl:condition 9999 NX EX 60
run $R GET tp05:ttl:condition

echo "=== Exercice 5 — Compteur ==="
run $R DEL tp05:visites:tableau
run $R INCR tp05:visites:tableau
run $R INCR tp05:visites:tableau
run $R INCRBY tp05:visites:tableau 3
run $R GET tp05:visites:tableau
run $R INCR tp05:visites:tableau
run $R INCR tp05:visites:tableau

echo "=== Exercice 6 — Hash ==="
run $R DEL tp05:fiche:1995-07-01
run $R HSET tp05:fiche:1995-07-01 requetes 1050 source nasa
run $R TYPE tp05:fiche:1995-07-01
run $R HGET tp05:fiche:1995-07-01 requetes
run $R HINCRBY tp05:fiche:1995-07-01 requetes 10
run $R HGETALL tp05:fiche:1995-07-01

echo "=== Exercice 9 — Cache du tableau de bord ==="
run $R DEL tp05:demo:trafic:1995-07-01
run $R GET tp05:demo:trafic:1995-07-01
run $R SET tp05:demo:trafic:1995-07-01 1050 EX 30
run $R GET tp05:demo:trafic:1995-07-01
run $R TTL tp05:demo:trafic:1995-07-01
