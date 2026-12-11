#!/usr/bin/env bash
# 1. Nombre de 500
grep -c ",500," events.csv

# 2. Utilisateurs distincts
tail -n +2 events.csv | cut -d',' -f2 | sort -u

# 3. User et action pour checkout
grep ",checkout," events.csv | cut -d',' -f2,3

# 4. Classement des actions
tail -n +2 events.csv | cut -d',' -f3 | sort | uniq -c | sort -nr

# Bonus
grep -E ",(401|404|500)," events.csv | cut -d',' -f2 | sort | uniq -c | sort -nr | head -n 3 > top_errors.txt
