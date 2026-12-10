
#!/bin/bash

# ============================================================
# Script : log_rotate.sh
# Auteur : Valentin
# Description : Rotation et nettoyage des fichiers logs.
#               - Rotation des logs dépassant une taille max.
#               - Suppression des logs trop anciens.
# Date : 10/12/2026
# ============================================================

# Valeurs par défaut
LOG_DIR=""
MAX_DAYS=7
MAX_SIZE="10M"
LOG_FILE="./log_rotate.log"

# Fonction d'enregistrement des opérations
write_log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$LOG_FILE"
}

# Affichage de l'aide
usage() {
    echo "Usage : $0 -d DOSSIER [-j JOURS] [-s TAILLE] [-l FICHIER_LOG]"
    echo ""
    echo "Options :"
    echo "  -d  Dossier contenant les fichiers logs (obligatoire)"
    echo "  -j  Nombre de jours avant suppression (défaut : 7)"
    echo "  -s  Taille maximale (défaut : 10M)"
    echo "  -l  Fichier de suivi des opérations"
    echo "  -h  Afficher cette aide"
}

# Conversion d'une taille en octets
convert_size() {
    local value="${1^^}"

    if [[ "$value" =~ ^([0-9]+)(K|M|G)?$ ]]; then
        local number="${BASH_REMATCH[1]}"
        local unit="${BASH_REMATCH[2]}"

        case "$unit" in
            K) echo $((number * 1024)) ;;
            M) echo $((number * 1024 * 1024)) ;;
            G) echo $((number * 1024 * 1024 * 1024)) ;;
            *) echo "$number" ;;
        esac
    else
        return 1
    fi
}

# Lecture des paramètres
while getopts ":d:j:s:l:h" option; do
    case "$option" in
        d) LOG_DIR="$OPTARG" ;;
        j) MAX_DAYS="$OPTARG" ;;
        s) MAX_SIZE="$OPTARG" ;;
        l) LOG_FILE="$OPTARG" ;;
        h) usage; exit 0 ;;
        :) echo "Erreur : option -$OPTARG sans valeur."; usage; exit 1 ;;
        \?) echo "Erreur : option inconnue -$OPTARG."; usage; exit 1 ;;
    esac
done

# Vérification des paramètres
if [[ -z "$LOG_DIR" || ! -d "$LOG_DIR" ]]; then
    echo "Erreur : dossier invalide ou non spécifié."
    usage
    exit 1
fi

if [[ ! "$MAX_DAYS" =~ ^[0-9]+$ ]]; then
    echo "Erreur : le nombre de jours doit être un entier positif."
    exit 1
fi

MAX_SIZE_BYTES=$(convert_size "$MAX_SIZE") || {
    echo "Erreur : taille invalide. Exemple : 500K, 10M ou 1G."
    exit 1
}

# Vérification des droits d'écriture du fichier de suivi
if ! touch "$LOG_FILE" 2>/dev/null; then
    echo "Erreur : impossible d'écrire dans $LOG_FILE."
    exit 1
fi

write_log "Début de la rotation des logs dans $LOG_DIR"

# ------------------------------------------------------------
# 1. Rotation des fichiers dépassant la taille maximale
# ------------------------------------------------------------

find "$LOG_DIR" -maxdepth 1 -type f -name "*.log" -print0 |
while IFS= read -r -d '' file; do

    # Ne pas traiter le fichier de suivi lui-même
    if [[ "$(realpath "$file")" == "$(realpath "$LOG_FILE")" ]]; then
        continue
    fi

    FILE_SIZE=$(stat -c%s "$file") || {
        write_log "ERREUR : impossible de lire la taille de $file"
        continue
    }

    if (( FILE_SIZE > MAX_SIZE_BYTES )); then
        TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
        ROTATED_FILE="${file}.${TIMESTAMP}"

        if mv -- "$file" "$ROTATED_FILE"; then
            write_log "ROTATION : $file renommé en $ROTATED_FILE"
        else
            write_log "ERREUR : impossible de faire tourner $file"
        fi
    fi
done

# ------------------------------------------------------------
# 2. Suppression des fichiers logs trop anciens
# ------------------------------------------------------------

find "$LOG_DIR" -maxdepth 1 -type f -name "*.log*" \
    -mtime +"$MAX_DAYS" ! -path "$LOG_FILE" -print0 |
while IFS= read -r -d '' file; do

    if rm -- "$file"; then
        write_log "SUPPRESSION : ancien fichier supprimé : $file"
    else
        write_log "ERREUR : impossible de supprimer $file"
    fi
done

write_log "Fin de la rotation des logs"

echo "Rotation des logs terminée."
echo "Consultez $LOG_FILE pour voir les opérations."
