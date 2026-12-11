# Exercice Chapitre 02 (`raw_logs.txt`)

Produire un fichier `alerts.txt` contenant les lignes où `status != 200` **ou** `duration > 300` :
- Format attendu : `USER | ENDPOINT | DURATIONms`
- Trié par durée décroissante
- Affiché dans le terminal en même temps qu'il est écrit dans `alerts.txt`

**Bonus :** Créer un script `alerts.sh` qui prend le fichier en argument (`$1`).
