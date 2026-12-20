#!/bin/bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh

set -e
shopt -s nullglob

SRC="$(systemd-path user-download)"
DEST="$(systemd-path user-documents)/X-Plane Output/FMS plans"

for file in "$SRC"/*.fms; do
	mv -v "$file" "$DEST"
done
