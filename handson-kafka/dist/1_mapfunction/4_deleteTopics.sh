#!/bin/bash
$KAFKA_HOME/bin/kafka-topics.sh --delete --topic TextLinesTopic --bootstrap-server localhost:9092
$KAFKA_HOME/bin/kafka-topics.sh  --delete --topic UppercasedTextLinesTopic --bootstrap-server localhost:9092
