#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --delete --topic streams-plaintext-input --bootstrap-server localhost:9092
$KAFKA_HOME/bin/kafka-topics.sh  --delete --topic streams-wordcount-output --bootstrap-server localhost:9092
