#!/bin/sh

scripts="/cloud/scripts/*-deploy.sh"

count=0
total=$(echo $scripts | wc -w)

for script in $scripts; do
  sh "$script"
  count=$((count + 1))

  # Only echo if it's not the last script
  if [ $count -lt $total ]; then
    echo
  fi
done