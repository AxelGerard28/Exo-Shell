#!/usr/bin/env bash
tr '=' ' ' < raw_logs.txt \
  | awk '$8 != 200 || ($6 + 0) > 300 {printf "%d\t%s | %s | %sms\n", ($6 + 0), $2, $4, $6}' \
  | sort -nr \
  | cut -f2- \
  | tee alerts.txt
