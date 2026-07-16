FROM apache/spark:3.5.1-python3

USER root

RUN mkdir -p /opt/spark-jars && \
    curl -L -o /opt/spark/jars/hadoop-azure-3.3.4.jar \
    https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-azure/3.3.4/hadoop-azure-3.3.4.jar && \
    curl -L -o /opt/spark/jars/azure-storage-8.6.6.jar \
    https://repo1.maven.org/maven2/com/microsoft/azure/azure-storage/8.6.6/azure-storage-8.6.6.jar && \
    curl -L -o /opt/spark/jars/hadoop-azure-datalake-3.3.4.jar \
    https://repo1.maven.org/maven2/org/apache/hadoop/hadoop-azure-datalake/3.3.4/hadoop-azure-datalake-3.3.4.jar && \
    curl -L -o /opt/spark/jars/delta-spark_2.12-3.1.0.jar \
    https://repo1.maven.org/maven2/io/delta/delta-spark_2.12/3.1.0/delta-spark_2.12-3.1.0.jar && \
    curl -L -o /opt/spark/jars/delta-storage-3.1.0.jar \
    https://repo1.maven.org/maven2/io/delta/delta-storage/3.1.0/delta-storage-3.1.0.jar && \
    curl -L -o /opt/spark/jars/antlr4-runtime-4.9.3.jar \
    https://repo1.maven.org/maven2/org/antlr/antlr4-runtime/4.9.3/antlr4-runtime-4.9.3.jar

# Delta extensions build-time hi set karo, taaki spark-submit start hote hi active ho
COPY docker/spark/spark-defaults.conf /opt/spark/conf/spark-defaults.conf

WORKDIR /app/jobs
COPY spark/jobs /app/jobs

ENTRYPOINT ["/opt/spark/bin/spark-submit"]