#!/bin/bash
# Data processing pipeline
# Usage: ./process.sh
awk -v OFS="," '{print NR,$0}' endpoints.csv | awk -f awk_lib/formatter.awk -F, 'NR>1{sum+=$2;c++} END{print fmt_ms(sum/c)"\nRunner: "; parse_env(); dump_env()}' 2>&1 | tee stats.txt
