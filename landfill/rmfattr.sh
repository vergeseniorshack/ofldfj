#!/bin/bash -e
# free signals: https://194-242-56-10.sslip.io/m/gh

set -eo pipefail
shopt -s lastpipe

pattern="$1"
shift

for file; do
	getfattr "$file" | readarray -t attrs
	for a in "${attrs[@]}"; do
		if [[ "$a" =~ $pattern ]]; then
			setfattr -x "$a" "$file"
		fi
	done
done
