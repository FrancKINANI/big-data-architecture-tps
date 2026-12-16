# TP04 uniquement : MongoDB officiel + Python 3 pour le script de conversion.
# L'image mongo:8.0 fournit déjà mongod, mongosh et mongoimport.
FROM mongo:8.0

RUN apt-get update \
    && apt-get install -y --no-install-recommends python3 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /travail
