#!/bin/bash
dir=$(ls -d */ | grep prometheus)
dir="${dir%/}"
./$dir/prometheus --config.file=prometheus.yml
