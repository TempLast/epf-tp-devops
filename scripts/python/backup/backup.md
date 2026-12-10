## Script PYTHON - Backup 
> **backup.py** permet de sauvegarder un dossier spécifié vers un répertoire de sauvegarde, gestion des erreurs, et envoi d'un email.

### Exemple d'éxécution

**1. En ligne de commande (Bash) :**

```bash
chmod +x backup.py
python3 backup.py /chemin/vers/source /chemin/vers/destination --email admin@example.com
```

**2. Depuis VS Code (terminal intégré ou lanceur) :**

```text
python3 backup.py ./dossier_source ./dossier_sauvegarde --email admin@example.com
```

## Exemple de sortie attendu 

```text
[SUCCES] Sauvegarde créée : /chemin/vers/destination/dossier_source_2026-11-26_09-50-00

--- Notification email ---
Destinataire : admin@example.com
Objet : Sauvegarde terminée avec succès
Message : La sauvegarde a été créée ici : /chemin/vers/destination/dossier_source_2026-11-26_09-50-00
--------------------------
```
## Vérification des logs et de la sauvegarde
```bash
ls -la /chemin/vers/destination/
cat ../logs/backup.log
```
