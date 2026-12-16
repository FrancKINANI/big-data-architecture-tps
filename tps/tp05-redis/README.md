# TP05 — Redis et choix d'un modèle NoSQL

Environnement prêt pour le TP05 : image officielle **Redis 8.8**
(`redis:8.8`), qui contient le serveur `redis-server` et le client
`redis-cli`. Aucune installation sur la machine hôte.

## Démarrage

Depuis la racine du dépôt :

```bash
make tp05-up       # démarre Redis sur 127.0.0.1:6379
make tp05-status   # état du conteneur + PING (doit afficher PONG)
make tp05-cli      # client redis-cli interactif
make tp05-shell    # shell bash dans le conteneur
```

## Différences avec les commandes du PDF

| PDF | Ici |
|---|---|
| `redis-cli --version` | identique depuis `make tp05-cli` |
| `redis-cli -h 127.0.0.1 -p 6379 PING` | identique, le port est publié par Docker |
| `sudo apt install redis-server redis-tools` | inutile, tout est dans l'image |
| `sudo systemctl start redis-server` | inutile, Redis démarre avec le conteneur |
| `redis-cli SET ...` dans le terminal | `make tp05-cli`, puis les commandes au prompt |

Le serveur écoute sur `127.0.0.1:6379` et ses données sont conservées dans
`.data/redis` entre les démarrages (AOF activé).

## Déroulé du TP

Tout le TP se fait dans `make tp05-cli` (ou dans un shell avec
`make tp05-shell`). Les exercices 1 à 6 et 9 sont rejoués automatiquement par :

```bash
bash tps/tp05-redis/executer_tp05.sh
```

Les sorties obtenues sont reportées dans `tps/tp05-redis/reponses_tp05.txt`,
avec les réponses aux exercices 7 (choix des modèles) et 8 (CAP).

## Contenu du dossier

| Fichier | Rôle |
|---|---|
| `reponses_tp05.txt` | réponses du TP05 (livrable) |
| `executer_tp05.sh` | rejoue les exercices 1–6 et 9 et affiche les sorties |

## Commandes utiles

```bash
make tp05-status   # état du conteneur et PING
make tp05-logs     # journaux Redis
make tp05-down     # arrête (les données restent dans .data/redis)
make tp05-reset    # supprime le conteneur ET les données Redis
make tp05-rendu    # crée rendu_tp05.zip à la racine
```

## Remarque sur les sorties

`redis-cli` lancé en mode interactif affiche `(nil)` pour une clé absente. En
mode non interactif (dans un script), la même réponse s'affiche comme une
ligne vide ; c'est la même information, pas une valeur zéro.
