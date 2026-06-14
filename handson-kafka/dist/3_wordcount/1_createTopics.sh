#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --create --topic streams-plaintext-input --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1
$KAFKA_HOME/bin/kafka-topics.sh  --create --topic streams-wordcount-output --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1
