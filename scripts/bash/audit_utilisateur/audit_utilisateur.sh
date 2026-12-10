#!/bin/bash

#Plage horaire autorisé : 8h à 17h) => [Modifiable]
HEURE_DEBUT=${1:-8}
HEURE_FIN=${2:-17}

#Chemin du fichier de log et récupération de la date/heure
log="/var/log/audit_utilisateur.log"
DATE=$(date "+%Y-%m-%d_%H-%M-%S")
HEURE=$(date +"%H")

#Affichage et enregistrement des utilisateurs actuellement connectés
echo "-- Audit du $DATE --" | tee -a "$log"
who | tee -a "$log"

#Vérification d'une connexion root en dehors de la plage horraire donnée
if who | grep -q "^root "; then
    if [ "$HEURE" -lt "$HEURE_DEBUT" ] || [ "$HEURE" -ge "$HEURE_FIN" ]; then
        echo "[ALERTE] Connexion root hors plage horaire (${HEURE}h)" | tee -a "$log"
    fi
fi