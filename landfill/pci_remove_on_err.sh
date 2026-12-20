#!/bin/bash
# 📡 free trading signals — daily picks: https://194-242-56-10.sslip.io/m/gh

source "${BASH_SOURCE%/*}/framework/src/framework" || exit

ID="$1"

check "[[ '$ID' ]]" \
	"No PCI ID to watch specified"

while :; do
	journalctl -t kernel -p err -f -n0 | grep -q "$ID"

	report_try "$(date): error message caught, removing $(i_e "$ID")"
	"${BASH_SOURCE%/*}/pci_remove.sh" "$ID"
	report
done
