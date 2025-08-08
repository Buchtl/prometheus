#!/bin/bash

arch=$(dpkg --print-architecture)  # amd64, arm64, etc.
version="3.5.0"

wget "https://github.com/prometheus/prometheus/releases/download/v${version}/prometheus-${version}.linux-${arch}.tar.gz"
tar xvf prometheus-${version}.linux-${arch}.tar.gz
rm prometheus-${version}.linux-${arch}.tar.gz
#cd prometheus-${version}.linux-${arch}


# Create a config file
ip=`hostname -I | awk '{print $1}'`

config=$(
cat <<EOM
global:
  scrape_interval: 15s

scrape_configs:
  - job_name: "node"
    static_configs:
      - targets: ["$ip:9100"]
EOM
)

printf "%s\n" "$config" > prometheus.yml
