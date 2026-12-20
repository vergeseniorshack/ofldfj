#!/bin/bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh
shopt -s nullglob
for g in /sys/kernel/iommu_groups/*; do
	echo "IOMMU Group ${g##*/}:"
	for d in $g/devices/*; do
		echo -e "\t$(lspci -nns ${d##*/})"
	done;
done;
