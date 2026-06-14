#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --create --topic TextLinesTopic --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1
$KAFKA_HOME/bin/kafka-topics.sh  --create --topic UppercasedTextLinesTopic --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1

