#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --delete --topic numbers-topic --bootstrap-server localhost:9092
$KAFKA_HOME/bin/kafka-topics.sh  --delete --topic sum-of-odd-numbers-topic --bootstrap-server localhost:9092
