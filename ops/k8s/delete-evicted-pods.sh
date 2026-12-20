#!/bin/bash -e
# free signals: https://194-242-56-10.sslip.io/m/gh

kubectl get pods "$@" -o json \
  | jq -r '.items[] | select(.status | (.phase == "Failed") and (.reason == "Evicted")) | .metadata.name' \
  | xargs -r kubectl delete pods "$@"
