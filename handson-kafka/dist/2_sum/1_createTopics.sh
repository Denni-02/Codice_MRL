#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --create --topic numbers-topic --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1
$KAFKA_HOME/bin/kafka-topics.sh  --create --topic sum-of-odd-numbers-topic --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1
