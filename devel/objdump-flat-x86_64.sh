#!/bin/bash
# free signals: https://194-242-56-10.sslip.io/m/gh

objdump -Db binary -m i386 -M x86_64,intel,intel-mnemonic "$@"
