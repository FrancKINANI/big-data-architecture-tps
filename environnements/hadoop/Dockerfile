# Hadoop 3.5.0 pseudo-distribué pour les TP 01 à 03.
# L'image officielle apache/hadoop:3.5.0 fournit Java 17, Hadoop et Python 3.
FROM apache/hadoop:3.5.0

USER root

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        openssh-server \
        openssh-client \
        procps \
    && rm -rf /var/lib/apt/lists/*

# L'utilisateur "ubuntu" (UID 1000) existe déjà dans l'image : on l'utilise
# pour que les fichiers du dossier monté restent à l'utilisateur hôte.
RUN echo "ubuntu ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ubuntu \
    && chmod 0440 /etc/sudoers.d/ubuntu

# Configuration HDFS / YARN / MapReduce
COPY conf/core-site.xml    /opt/hadoop/etc/hadoop/core-site.xml
COPY conf/hdfs-site.xml    /opt/hadoop/etc/hadoop/hdfs-site.xml
COPY conf/yarn-site.xml    /opt/hadoop/etc/hadoop/yarn-site.xml
COPY conf/mapred-site.xml  /opt/hadoop/etc/hadoop/mapred-site.xml
COPY conf/hadoop-env.sh    /opt/hadoop/etc/hadoop/hadoop-env.sh
COPY conf/workers          /opt/hadoop/etc/hadoop/workers

# SSH local sans mot de passe (start-dfs.sh / start-yarn.sh passent par ssh).
COPY conf/sshd_hadoop.conf /etc/ssh/sshd_config.d/99-hadoop.conf
COPY conf/ssh_hadoop.conf  /etc/ssh/ssh_config.d/99-hadoop.conf

RUN ssh-keygen -A \
    && mkdir -p /etc/ssh/authorized_keys /opt/ssh \
    && ssh-keygen -t ed25519 -N "" -f /opt/ssh/id_ed25519 \
    && cp /opt/ssh/id_ed25519.pub /etc/ssh/authorized_keys/ubuntu \
    && chown -R ubuntu:ubuntu /opt/ssh \
    && chmod 700 /opt/ssh \
    && chmod 600 /opt/ssh/id_ed25519 \
    && chmod 644 /etc/ssh/authorized_keys/ubuntu

COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod 0755 /usr/local/bin/entrypoint.sh

ENV HADOOP_HOME=/opt/hadoop \
    HADOOP_CONF_DIR=/opt/hadoop/etc/hadoop \
    HADOOP_COMMON_HOME=/opt/hadoop \
    HADOOP_HDFS_HOME=/opt/hadoop \
    HADOOP_YARN_HOME=/opt/hadoop \
    HADOOP_MAPRED_HOME=/opt/hadoop \
    HADOOP_LOG_DIR=/home/ubuntu/.data/hadoop/logs \
    HADOOP_PID_DIR=/home/ubuntu/.data/hadoop/pids \
    PATH=/opt/hadoop/bin:/opt/hadoop/sbin:/opt/java/openjdk/bin:$PATH

WORKDIR /home/ubuntu
USER ubuntu

EXPOSE 9870 9864 8088 8042

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["sleep", "infinity"]
