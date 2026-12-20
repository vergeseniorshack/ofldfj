#!/bin/bash
# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh

gcloud compute instances describe "$@" --format='get(networkInterfaces[0].accessConfigs[0].natIP)'
